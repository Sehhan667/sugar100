# 只在已通过方块检测的位置出光。前两点从枪口向准星收拢，让第一人称也能看清方向。
execute if score #d zq_gun matches 12 positioned ^-0.16 ^-0.13 ^ if block ~ ~ ~ #zhanqiao:bullet_pass run function zhanqiao:shot_mode/gun/spark
execute if score #d zq_gun matches 24 positioned ^-0.08 ^-0.065 ^ if block ~ ~ ~ #zhanqiao:bullet_pass run function zhanqiao:shot_mode/gun/spark
execute if score #d zq_gun matches 25.. run function zhanqiao:shot_mode/gun/spark
scoreboard players remove #marks zq_gun 1
execute if score #marks zq_gun matches ..0 run return run scoreboard players set #next zq_gun 3000
scoreboard players operation #next zq_gun += #gap zq_gun
execute if score #gap zq_gun matches 12 if score #d zq_gun matches 96.. run scoreboard players add #next zq_gun 12
execute if score #gap zq_gun matches 12 if score #d zq_gun matches 300.. run scoreboard players add #next zq_gun 21
