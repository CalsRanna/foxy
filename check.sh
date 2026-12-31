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

# `dart test` and `flutter test` default to half the CPUs (2 on the 4-vCPU
# Windows CI runner). Let Windows suites use all of them.
test_jobs=()
if [ "$is_windows" = true ]; then
  test_jobs=(-j 4)
fi

generator_args=(dart test)
if [ "$is_windows" = true ]; then
  # build_test suites rebuild .dart_tool/build_resolvers/sdk.sum per test file;
  # parallel files hit a file-lock race on Windows (PathAccessException).
  generator_args+=(-j 1)
fi

pids=()

run_logged() {
  local label="$1"
  shift
  local log="$tmp_dir/$label.log"
  local started=$SECONDS
  set +e
  ( set -e; "$@" ) >"$log" 2>&1
  local status=$?
  echo "$label finished in $((SECONDS - started))s"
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

# Static checks and package suites are independent; run them concurrently.
spawn static check_static
for package in foxy foxy_ui; do
  spawn "$package" test_package "$package" flutter test "${flutter_args[@]}" "${test_jobs[@]}"
done
for package in foxy_agent foxy_core foxy_game foxy_i18n foxy_lint; do
  spawn "$package" test_package "$package" dart test "${test_jobs[@]}"
done
spawn foxy_generator test_package foxy_generator "${generator_args[@]}"

failed=0
for pid in "${pids[@]}"; do
  wait "$pid" || failed=1
done
exit "$failed"
