# 两个相对的单位选择框同时接触同一个玩家，容差 0.04 格。遇到掩体或第一个目标即停。
execute unless block ~ ~ ~ #zhanqiao:bullet_pass run return 0
execute if score #d zq_gun >= #next zq_gun run function zhanqiao:shot_mode/gun/tracer
execute if score #targets zq_gun matches 1 positioned ~-0.96 ~-0.96 ~-0.96 as @a[tag=zq_target,dx=0,dy=0,dz=0] positioned ~0.92 ~0.92 ~0.92 if entity @s[dx=0,dy=0,dz=0] run return run function zhanqiao:shot_mode/gun/hit
scoreboard players add #d zq_gun 3
execute if score #d zq_gun <= #range zq_gun positioned ^ ^ ^0.3 run return run function zhanqiao:shot_mode/gun/step
