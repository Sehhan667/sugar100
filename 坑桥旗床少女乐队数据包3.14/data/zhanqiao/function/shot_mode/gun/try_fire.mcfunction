# 玩家输入与连发组内的后续子弹共用同一套开火限制。
execute unless score *InShotGame InShotGame matches 1 run return 0
execute unless score #phase zq_state matches 2 run return 0
execute if score #locked zq_state matches 1 run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if entity @s[tag=zq_pending] run return 0
execute unless score @s mag matches 1.. run return 0
execute if score @s cooldown matches 1.. run return 0
execute unless items entity @s weapon.mainhand paper[custom_data~{zq_fire:1}] run return 0
data modify storage zhanqiao:guns job.action set value "fire"
execute at @s run function zhanqiao:shot_mode/gun/run
