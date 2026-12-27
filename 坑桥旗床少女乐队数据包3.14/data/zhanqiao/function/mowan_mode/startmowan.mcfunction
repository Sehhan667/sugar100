execute store result score #selected map run function zhanqiao:map/select {mode:"mowan",label:"生化",strict:0}
execute unless score #selected map matches 1 run return fail
execute if score *debug debug matches 1 run tellraw @a "startmowan.mcfunction executed"
function zhanqiao:team/begin

scoreboard players set *InMowanGame InMowanGame 1
execute if score *shot shot matches 1 run scoreboard players set *InShotGame InShotGame 1
gamerule immediate_respawn false
function zhanqiao:map/preload
clear @a[team=blue]
clear @a[team=red]
scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0
