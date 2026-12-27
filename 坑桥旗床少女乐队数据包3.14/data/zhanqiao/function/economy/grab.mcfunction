# 用骑乘关系精确关联，叠放时也只取点击的那把。
execute on vehicle if entity @s[tag=zq_ground] run tag @s add zq_taken
execute if entity @e[tag=zq_taken,limit=1] on target if entity @s[type=player,tag=ec_play,tag=!zq_pending,gamemode=!spectator,distance=..4] unless score @s deathCount matches 1.. at @s run function zhanqiao:economy/pickup
tag @e[tag=zq_taken] remove zq_taken
data remove entity @s interaction
