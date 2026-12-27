# 每发锁定一次敌方名单，所有弹丸同步结算，避免逐颗伤害触发受伤无敌时间。
$execute unless items entity @s weapon.mainhand paper[custom_data~{zq_gun:$(id),zq_fire:1}] run return 0
scoreboard players remove @s mag 1
execute if score #eco zq_state matches 1 run scoreboard players add @s ec_shots 1
$scoreboard players set #reward ec $(reward)
$execute unless score @s zq_burst matches 1.. run scoreboard players set @s zq_burst $(shots)
scoreboard players remove @s zq_burst 1
execute if score @s mag matches 0 run scoreboard players set @s zq_burst 0
$scoreboard players set @s cooldown $(interval)
$execute if score @s zq_burst matches 1.. run scoreboard players set @s cooldown $(intra)
# 整发只反馈一次，散弹的每颗弹丸仍有独立轨迹。
item modify entity @s weapon.mainhand zhanqiao:unload_crossbow
$playsound minecraft:item.crossbow.shoot player @a[distance=..32] ~ ~ ~ 1 $(pitch)
$scoreboard players set #flame zq_gun $(flame)
execute anchored eyes positioned ^-0.18 ^-0.14 ^0.65 if block ~ ~ ~ #zhanqiao:bullet_pass run function zhanqiao:shot_mode/gun/spark
$execute if entity @s[team=red] run tag @a[team=blue,gamemode=!spectator,tag=!zq_pending,distance=..$(range)] add zq_target
$execute if entity @s[team=blue] run tag @a[team=red,gamemode=!spectator,tag=!zq_pending,distance=..$(range)] add zq_target
$execute if entity @s[team=survivors] run tag @a[team=mowan,gamemode=!spectator,tag=!zq_pending,distance=..$(range)] add zq_target
$execute if entity @s[team=mowan] run tag @a[team=survivors,gamemode=!spectator,tag=!zq_pending,distance=..$(range)] add zq_target
# 没有敌人时仍显示弹道，跳过逐步的玩家碰撞检测。
execute store success score #targets zq_gun if entity @a[tag=zq_target]
tag @s add zq_origin
$scoreboard players set #range zq_gun $(range)
scoreboard players operation #range zq_gun *= #ten zq_gun
$scoreboard players set #left zq_gun $(pellets)
scoreboard players set #quota zq_gun 45
scoreboard players operation #quota zq_gun /= #left zq_gun
scoreboard players set #gap zq_gun 12
execute if score #left zq_gun matches 2.. run scoreboard players set #gap zq_gun 45
$data modify storage zhanqiao:guns active set from storage zhanqiao:guns weapons.w$(id)
scoreboard players set @a[tag=zq_target] zq_damage 0
execute if score #flame zq_gun matches 1 run scoreboard players set @a[tag=zq_target] zq_pellets 0
execute if score #eco zq_state matches 1 run tag @a[tag=zq_target] remove ec_head
execute if score #eco zq_state matches 1 run scoreboard players set @a[tag=zq_target] ec_wear 0
execute if score #eco zq_state matches 1 run scoreboard players set @a[tag=zq_target] ec_hwear 0
scoreboard players set #armorSound zq_gun 0
scoreboard players set #confirm zq_gun 0
scoreboard players set #crit zq_gun 0
execute anchored eyes positioned ^ ^ ^ anchored feet run function zhanqiao:shot_mode/gun/aim with storage zhanqiao:guns active
execute as @a[tag=zq_target,scores={zq_damage=1..}] at @s run function zhanqiao:shot_mode/gun/apply
execute if score #armorSound zq_gun matches 0 if score #confirm zq_gun matches 1 if score #crit zq_gun matches 1 run playsound block.note_block.bell player @s ~ ~ ~ 0.5 1.8
execute if score #armorSound zq_gun matches 0 if score #confirm zq_gun matches 1 unless score #crit zq_gun matches 1 run playsound entity.arrow.hit_player player @s ~ ~ ~ 0.45 1
# 同一枪命中多名敌人，射手只听一次，碎甲优先。
execute if score #armorSound zq_gun matches 1 run playsound block.netherite_block.hit player @s ~ ~ ~ 0.85 0.68
execute if score #armorSound zq_gun matches 2 run playsound entity.item.break player @s ~ ~ ~ 0.85 1
execute if score #eco zq_state matches 1 if score #confirm zq_gun matches 1 run scoreboard players add @s ec_hits 1
tag @a[tag=zq_target] remove zq_target
tag @s remove zq_origin
