#!/bin/sh
# Generate the Xcode project and install pods on a fresh checkout.
# project.yml points each target at Pods xcconfig files that only `pod install`
# creates, while `pod install` needs the generated project first. Empty
# placeholders break that loop; `pod install` then fills them in.
# Needs: brew install xcodegen cocoapods
# Simulator only: SKIP_MLKIT=1 scripts/bootstrap.sh
#   (that drops ML Kit from Podfile.lock: don't commit the lockfile it leaves)
set -e
cd "$(dirname "$0")/.."
grep -o 'Pods/Target Support Files/[^"]*\.xcconfig' project.yml | sort -u |
while IFS= read -r f; do
  [ -f "$f" ] || { mkdir -p "$(dirname "$f")"; : > "$f"; }
done
xcodegen generate
pod install
