scoreboard players set *allowchangeweapon allowchangeweapon 0
execute if score *shot shot matches 1 run scoreboard players set *InShotGame InShotGame 1
gamerule immediate_respawn false
execute unless score #eco zq_state matches 1 as @a at @s if score @s offweapon matches 2 run scoreboard players set @s offweapon 0
clear @a[team=blue]
clear @a[team=red]
scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0
bossbar add time "爆炸时间"
execute store result bossbar minecraft:time max run scoreboard players get *maxc4time maxc4time
bossbar add lefttime "剩余安置时间"
execute store result bossbar minecraft:lefttime max run scoreboard players get *maxlefttime maxlefttime
bossbar set minecraft:lefttime players @a
bossbar set minecraft:time players @a
team modify blue nametagVisibility hideForOtherTeams
team modify red nametagVisibility hideForOtherTeams
function zhanqiao:map/preload
