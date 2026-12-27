# 不追补区块卸载期间的过期伤害。zq_field 由回合清理统一销毁。
execute unless score @s zq_due = #clock zq_state run return run kill @s
execute unless score #phase zq_state matches 2 run return run kill @s
execute unless score *InShotGame InShotGame matches 1 run return run kill @s
execute if score #locked zq_state matches 1 run return run kill @s
scoreboard players operation #victim zq_life = @s zq_life
scoreboard players operation #owner zq_source = @s zq_source
scoreboard players operation #reward ec = @s ec
execute store result storage zhanqiao:guns burn.amount float 0.5 run scoreboard players get @s zq_pellets
execute as @a if score @s zq_source = #owner zq_source run tag @s add zq_origin
scoreboard players set #valid zq_gun 0
execute as @a[gamemode=!spectator,tag=!zq_pending,team=!spectator] if score @s zq_life = #victim zq_life unless score @s death matches 1.. unless entity @s[nbt={Health:0f}] at @s run function zhanqiao:shot_mode/gun/burn/hurt with storage zhanqiao:guns burn
tag @a[tag=zq_origin] remove zq_origin
execute unless score #valid zq_gun matches 1 run return run kill @s
scoreboard players remove @s zq_pulses 1
execute if score @s zq_pulses matches ..0 run return run kill @s
scoreboard players add @s zq_due 20
