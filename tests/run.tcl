# Runs a module in ztk and then a check script:
#
#   ztk --headless tests/run.tcl MODULE.wasm CHECK.tcl LABEL SHOT.png
#
# `w ID` gives the path of the widget that the app named with the option
# ID, and `item CANVAS ID` gives a canvas item. The check script drives
# the app with events of ztk::inject and reads the widgets.
proc w {id} { ztk::wasm::widget $id }
proc item {canvas id} { ztk::wasm::item $canvas $id }
if {[llength $argv] < 4} {
    puts stderr "usage: ztk --headless tests/run.tcl MODULE.wasm CHECK.tcl LABEL SHOT.png"
    exit 2
}
ztk::wasm::run [lindex $argv 0]
source [lindex $argv 1]
