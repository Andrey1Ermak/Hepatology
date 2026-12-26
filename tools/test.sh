#!/bin/bash
# Build and run all HepReference tests on the first available iPhone simulator.
# Works the same on the author's Mac and on the GitHub Actions macOS runner.
#   tools/test.sh            # print/ keys + xcodegen + tests, prints a short summary
set -uo pipefail
cd "$(dirname "$0")/../ios/HepReference"

# Print reference of the decision keys (print/, F-2026-12-06-2). In the CI
# workflow a stale or missing PDF fails the run; everywhere else (daily run,
# author's Mac) any PDF whose key or card changed is rebuilt, so it ships in
# the same commit. Rebuilding needs Google Chrome; without it, warn.
if [ "${GITHUB_WORKFLOW:-}" = "CI" ]; then
  python3 ../../tools/print_keys.py --check || exit 1
else
  python3 ../../tools/print_keys.py || echo "warning: print/ not rebuilt — run python3 tools/print_keys.py"
fi

# Word decision trees (print/trees), D-2026-12-10-3: same rule —
# CI fails on a stale file, every other run rebuilds what changed. Standard library only.
if [ "${GITHUB_WORKFLOW:-}" = "CI" ]; then
  python3 ../../tools/print_trees.py --check || exit 1
else
  python3 ../../tools/print_trees.py || exit 1
fi

# Word review tables of every card (print/tables), D-2026-12-17-3: same rule. A warning
# "not placed" means a new card text needs a line in tools/print_tables_map.json.
if [ "${GITHUB_WORKFLOW:-}" = "CI" ]; then
  python3 ../../tools/print_tables.py --check || exit 1
else
  python3 ../../tools/print_tables.py || exit 1
fi

# Epic SmartPhrases for parents (epic/), D-2026-12-26-2: same rule. A changed text
# needs a note: python3 epic/build.py --note "what changed" [--safety].
if [ "${GITHUB_WORKFLOW:-}" = "CI" ]; then
  python3 ../../epic/build.py --check || exit 1
else
  python3 ../../epic/build.py || exit 1
fi

xcodegen generate --quiet

SIM="${HEP_SIM:-$(xcrun simctl list devices available | grep -oE 'iPhone [0-9]+( Pro)?( Max)? \(' | head -1 | sed 's/ ($//')}"
echo "Simulator: $SIM"

xcodebuild -project HepReference.xcodeproj -scheme HepReference \
  -destination "platform=iOS Simulator,name=$SIM" test 2>&1 \
  | tee /tmp/hep-test.log \
  | grep -E "error:|failed|warning: freshness|Executed .* tests|TEST (SUCCEEDED|FAILED)"
exit "${PIPESTATUS[0]}"
