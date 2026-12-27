execute store result score #selected map run function zhanqiao:map/select {mode:"hotspot",label:"热点",strict:0}
execute unless score #selected map matches 1 run return fail
execute if score *debug debug matches 1 run tellraw @a "starthotspot.mcfunction executed"
function zhanqiao:team/begin
execute if data storage zhanqiao:maps active.hotspot.no_build run scoreboard players set *buildinspot buildinspot 0

function zhanqiao:map/preload
scoreboard players set *InHotSpotGame InHotSpotGame 1
scoreboard players set *allowchangeweapon allowchangeweapon 0
execute if score *shot shot matches 1 run scoreboard players set *InShotGame InShotGame 1
gamerule immediate_respawn true
scoreboard players set *EnableKilledRewards EnableKilledRewards 0
bossbar set minecraft:hotspotblue visible true
bossbar set minecraft:hotspotred visible true
clear @a[team=blue]
clear @a[team=red]
scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0
