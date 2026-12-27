function zhanqiao:hotspot_mode/off with storage zhanqiao:maps point
scoreboard players add *hotspotposition hotspotposition 1
scoreboard players operation *hotspotposition hotspotposition %= #points map
execute store result storage zhanqiao:maps active.hotspot.index int 1 run scoreboard players get *hotspotposition hotspotposition
function zhanqiao:hotspot_mode/activate with storage zhanqiao:maps active.hotspot
title @a title "热点位置已移动！"

# 先抽取，再应用到两队。未设置轮换出生点时保留初始出生点。
execute if score #spawns map matches 0.. run function zhanqiao:hotspot_mode/roll with storage zhanqiao:maps active.hotspot
execute if score *buildinspot buildinspot matches 1 if data storage zhanqiao:maps active.restore run function zhanqiao:map/restore with storage zhanqiao:maps active
