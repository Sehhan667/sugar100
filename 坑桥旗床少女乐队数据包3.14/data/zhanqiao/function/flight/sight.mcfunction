execute unless block ~ ~ ~ #zhanqiao:bullet_pass run return 0
execute if entity @e[type=marker,tag=zq_eye,distance=..0.38] run return run function zhanqiao:flight/hurt
scoreboard players remove #steps ec 1
execute if score #steps ec matches 1.. positioned ^ ^ ^0.35 run function zhanqiao:flight/sight
