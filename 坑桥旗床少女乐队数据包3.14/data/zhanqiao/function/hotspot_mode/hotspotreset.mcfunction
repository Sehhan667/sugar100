gamemode adventure @a[team=blue]
gamemode adventure @a[team=red]
execute if score *buildinspot buildinspot matches 1 run gamemode survival @a[team=blue]
execute if score *buildinspot buildinspot matches 1 run gamemode survival @a[team=red]

# 初始出生点独立于切点时随机选择的重生点。
data modify storage zhanqiao:maps active.hotspot.current set value {}
data modify storage zhanqiao:maps active.hotspot.current.red set from storage zhanqiao:maps active.hotspot.red
data modify storage zhanqiao:maps active.hotspot.current.blue set from storage zhanqiao:maps active.hotspot.blue
function zhanqiao:map/go/teams with storage zhanqiao:maps active.hotspot.current
scoreboard players set *hotspotposition hotspotposition 0
scoreboard players reset *hotspotspawnposition hotspotspawnposition
execute store result score #points map run data get storage zhanqiao:maps active.hotspot.points
execute store result score #spawns map run data get storage zhanqiao:maps active.hotspot.spawns
scoreboard players remove #spawns map 1
execute store result storage zhanqiao:maps active.hotspot.last int 1 run scoreboard players get #spawns map

# 清理上局留下的信标底座，只在进场时遍历一次。
data modify storage zhanqiao:maps remaining set from storage zhanqiao:maps active.hotspot.points
function zhanqiao:hotspot_mode/clear_beacons
function zhanqiao:hotspot_mode/activate {index:0}

bossbar add hotspotblue "热点进度"
bossbar set hotspotblue max 200
bossbar set minecraft:hotspotblue visible true
bossbar set hotspotblue color blue
bossbar add hotspotred "热点进度"
bossbar set hotspotred max 200
bossbar set minecraft:hotspotred visible true
bossbar set hotspotred color red
