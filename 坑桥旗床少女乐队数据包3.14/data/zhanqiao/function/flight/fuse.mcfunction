scoreboard players remove @s zq_fuse 1
execute if score @s zq_fuse matches ..0 run return run function zhanqiao:flight/blast
particle smoke ~ ~0.18 ~ 0 0 0 0 1
execute if score @s zq_fuse matches 10 run playsound block.note_block.hat player @a[distance=..16] ~ ~ ~ 1 1.8
# 记录上一刻入射速度。原版物品负责碰撞，撞墙后水平分量归零才反向。
execute if entity @s[nbt={OnGround:1b}] if score @s zq_vy matches ..-95 run function zhanqiao:flight/bounce

execute store result score #v ec run data get entity @s Motion[0] 1000
execute if score #v ec matches 0 unless score @s zq_vx matches -85..85 if score @s zq_vx matches -2000..2000 store result entity @s Motion[0] double -0.00052 run scoreboard players get @s zq_vx

execute store result score @s zq_vx run data get entity @s Motion[0] 1000

execute store result score @s zq_vy run data get entity @s Motion[1] 1000

execute store result score #v ec run data get entity @s Motion[2] 1000
execute if score #v ec matches 0 unless score @s zq_vz matches -85..85 if score @s zq_vz matches -2000..2000 store result entity @s Motion[2] double -0.00052 run scoreboard players get @s zq_vz

execute store result score @s zq_vz run data get entity @s Motion[2] 1000
