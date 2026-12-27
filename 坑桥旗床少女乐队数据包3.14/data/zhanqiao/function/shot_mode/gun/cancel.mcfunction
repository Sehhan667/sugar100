# 拉弦时再次交换副手，保留原来剩下的子弹。空仓时只能重新拉弦。
item replace entity @s weapon.offhand with air
item replace entity @s weapon.offhand from entity @s weapon.mainhand
scoreboard players set @s zq_pull 0
tag @s remove zq_pulling
execute if score @s mag matches 0 run return run function zhanqiao:shot_mode/gun/start_load
execute store result storage zhanqiao:guns job.id int 1 run scoreboard players get @s zq_weapon
function zhanqiao:shot_mode/gun/restore with storage zhanqiao:guns job
