#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

(cd packages/foxy_i18n && dart run tool/generate_i18n.dart --check)
(cd packages/foxy_i18n && dart run tool/check_unused_i18n.dart)
dart run sort_members --check
dart format --output=none --set-exit-if-changed packages
analyze_status=0
analyze_output="$(dart analyze 2>&1)" || analyze_status=$?
printf '%s\n' "$analyze_output"
if [ "$analyze_status" -ne 0 ]; then
  exit "$analyze_status"
fi
if grep -q "An error occurred while executing an analyzer plugin" <<< "$analyze_output"; then
  echo "Error: analyzer plugin failed to load." >&2
  exit 1
fi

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

for package in foxy foxy_ui; do
  test_package "$package" flutter test "${flutter_args[@]}"
done

for package in foxy_agent foxy_core foxy_game foxy_i18n; do
  test_package "$package" dart test
done

# Serial execution avoids Windows file-lock races in the build_resolvers SDK cache.
for package in foxy_generator foxy_lint; do
  test_package "$package" dart test -j 1
done
