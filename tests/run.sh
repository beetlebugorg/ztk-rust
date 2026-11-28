#!/bin/sh
# Runs each example of dist/ headless in ztk with its check script.
# Prints one line for each check: ok or FAIL. Saves an image of each app
# in shots/. The exit status is 1 when a check fails.
#
#   tests/run.sh            each example
#   tests/run.sh hello      only these examples
#
# ZTK names the ztk program (default: ztk). It needs a ztk with
# `ztk::wasm::run`.
cd "$(dirname "$0")/.." || exit 2
ZTK=${ZTK:-ztk}
apps=${*:-hello sheet vector escape gallery}
status=0
mkdir -p shots
for app in $apps; do
    module=dist/$app.wasm
    if [ ! -f "$module" ]; then
        echo "FAIL $app: no $module (run make)"
        status=1
        continue
    fi
    out=$("$ZTK" --headless tests/run.tcl "$module" "tests/$app.tcl" "$app" "shots/$app.png" 2>&1)
    code=$?
    echo "$out" | grep -E '^(ok|FAIL) '
    echo "$out" | grep -vE '^(ok|FAIL) |^ztk: slow frame|^frames: |^$' | sed "s/^/     $app: /"
    if [ $code -ne 0 ] || ! echo "$out" | grep -q '^ok '; then
        echo "FAIL $app exit status $code"
        status=1
    fi
done
exit $status
