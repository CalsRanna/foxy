#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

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

for package in foxy foxy_ui; do
  (cd "packages/$package" && flutter test --dart-define=FOXY_LOG_STACK_TRACES=false)
done

for package in foxy_agent foxy_core foxy_game; do
  (cd "packages/$package" && dart test)
done

# The generator and lint suites share an SDK cache and run serially in CI.
for package in foxy_generator foxy_lint; do
  (cd "packages/$package" && dart test -j 1)
done
