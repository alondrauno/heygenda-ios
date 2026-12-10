#!/bin/sh
# Prints the UDID of an available iPhone simulator for CI: the named one (default "iPhone 16 Pro") if the runner image
# has it, else the first available iPhone, else a new one created on the newest iOS runtime. Some macos-15 images do
# not list "iPhone 16 Pro", and xcodebuild then fails with "Unable to find a device matching the provided destination".
set -eu
NAME="${1:-iPhone 16 Pro}"
xcrun simctl list devices available -j | python3 -c '
import json, sys
name = sys.argv[1]
devices = [d for rt, ds in json.load(sys.stdin)["devices"].items() if ".iOS-" in rt for d in ds]
pick = next((d for d in devices if d["name"] == name), None) or next((d for d in devices if d["name"].startswith("iPhone")), None)
print(pick["udid"] if pick else "")
' "$NAME" > /tmp/ci-sim-udid
UDID="$(cat /tmp/ci-sim-udid)"
if [ -z "$UDID" ]; then
  RUNTIME="$(xcrun simctl list runtimes available -j | python3 -c 'import json,sys; r=[x for x in json.load(sys.stdin)["runtimes"] if x["platform"]=="iOS"]; print(r[-1]["identifier"])')"
  TYPE="$(xcrun simctl list devicetypes -j | python3 -c 'import json,sys; t=[x for x in json.load(sys.stdin)["devicetypes"] if x["name"].startswith("iPhone")]; print(t[-1]["identifier"])')"
  UDID="$(xcrun simctl create "CI iPhone" "$TYPE" "$RUNTIME")"
fi
echo "$UDID"
