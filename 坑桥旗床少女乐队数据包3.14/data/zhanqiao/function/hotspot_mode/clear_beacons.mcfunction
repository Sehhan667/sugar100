function zhanqiao:hotspot_mode/off with storage zhanqiao:maps remaining[0]
data remove storage zhanqiao:maps remaining[0]
execute if data storage zhanqiao:maps remaining[0] run return run function zhanqiao:hotspot_mode/clear_beacons
data remove storage zhanqiao:maps remaining
