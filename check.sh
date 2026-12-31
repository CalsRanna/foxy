#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

is_windows=false
case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) is_windows=true ;;
esac

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

check_static() {
  (cd packages/foxy_i18n && dart run tool/generate_i18n.dart --check)
  (cd packages/foxy_i18n && dart run tool/check_unused_i18n.dart)
  dart run sort_members --check
  dart format --output=none --set-exit-if-changed packages
  local analyze_status=0
  local analyze_output
  analyze_output="$(dart analyze 2>&1)" || analyze_status=$?
  printf '%s\n' "$analyze_output"
  if [ "$analyze_status" -ne 0 ]; then
    return "$analyze_status"
  fi
  if grep -q "An error occurred while executing an analyzer plugin" <<< "$analyze_output"; then
    echo "Error: analyzer plugin failed to load." >&2
    return 1
  fi
}

test_package() (
  cd "packages/$1"
  echo "Testing $1"
  shift
  "$@"
)

flutter_args=(--dart-define=FOXY_LOG_STACK_TRACES=false)
if [[ $GITHUB_ACTIONS == true ]]; then
  # CI resolves the workspace once up front and keeps stack traces enabled.
  flutter_args=(--no-pub)
fi

run_serial() {
  check_static

  test_package foxy flutter test "${flutter_args[@]}"
  test_package foxy_ui flutter test "${flutter_args[@]}"

  for package in foxy_agent foxy_core foxy_game foxy_i18n; do
    test_package "$package" dart test
  done

  # build_test suites rebuild .dart_tool/build_resolvers/sdk.sum per test file;
  # parallel files hit a file-lock race on Windows (PathAccessException).
  test_package foxy_generator dart test -j 1
  test_package foxy_lint dart test
}

pids=()

run_logged() {
  local label="$1"
  shift
  local log="$tmp_dir/$label.log"
  set +e
  ( set -e; "$@" ) >"$log" 2>&1
  local status=$?
  if [ "$status" -ne 0 ]; then
    echo
    echo "=== $label failed ==="
    cat "$log"
  fi
  exit "$status"
}

spawn() {
  local label="$1"
  shift
  if [ "$label" = static ]; then
    echo "Checking static"
  else
    echo "Testing $label"
  fi
  run_logged "$label" "$@" &
  pids+=("$!")
}

run_parallel() {
  spawn static check_static
  spawn foxy test_package foxy flutter test "${flutter_args[@]}"
  spawn foxy_ui test_package foxy_ui flutter test "${flutter_args[@]}"
  for package in foxy_agent foxy_core foxy_game foxy_i18n foxy_generator foxy_lint; do
    spawn "$package" test_package "$package" dart test
  done

  local failed=0
  for pid in "${pids[@]}"; do
    wait "$pid" || failed=1
  done
  return "$failed"
}

if [ "$is_windows" = true ]; then
  run_serial
else
  # Static checks and package suites are independent; keep them off each other's
  # critical path. Windows keeps the serial order above to avoid lock races.
  run_parallel
fi
