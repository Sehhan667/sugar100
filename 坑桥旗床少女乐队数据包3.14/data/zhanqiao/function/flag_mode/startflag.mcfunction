execute store result score #selected map run function zhanqiao:map/select {mode:"flag",label:"夺旗",strict:0}
execute unless score #selected map matches 1 run return fail
execute if score *debug debug matches 1 run tellraw @a "startflag.mcfunction executed"
function zhanqiao:team/begin

scoreboard players set *InFlagGame InFlagGame 1
execute if score *shot shot matches 1 run scoreboard players set *InShotGame InShotGame 1
gamerule immediate_respawn false
function zhanqiao:map/preload
clear @a[team=blue]
clear @a[team=red]
scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0
