function zhanqiao:map/close
data modify storage zhanqiao:maps active set value {mode:"battlebox",chunks:"545 176 644 77"}
function zhanqiao:map/prepare
schedule function zhanqiao:battlebox/boxreset 3s
schedule function zhanqiao:battlebox/boxgo 6s
