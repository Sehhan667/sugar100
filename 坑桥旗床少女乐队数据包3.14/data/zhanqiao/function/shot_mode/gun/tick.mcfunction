execute if score #eco zq_state matches 1 if score #phase zq_state matches 2 as @a[tag=ec_play,gamemode=!spectator,tag=!zq_pending,scores={zq_pistol=-1}] run function zhanqiao:economy/select
# 主副枪使用同一套切换逻辑，只有装配手枪时需要查手持槽。
execute if score #phase zq_state matches 2 as @a[gamemode=!spectator,tag=!zq_pending,scores={zq_pistol=0..}] run function zhanqiao:economy/select
scoreboard players remove @a[scores={ec_cd0=1..}] ec_cd0 1
scoreboard players remove @a[scores={ec_cd1=1..}] ec_cd1 1
scoreboard players remove @a[scores={cooldown=1..}] cooldown 1
# 上一刻没有 using_item 即视为松手。连发剩余子弹独立于按键。
tag @a[tag=zq_pressed,tag=!zq_hold] remove zq_pressed
tag @a[tag=zq_hold] remove zq_hold
# 在下一发连发子弹之前复位展示。空仓交给 held，不触碰真弩。
execute as @a[gamemode=!spectator,scores={mag=1..}] if items entity @s weapon.mainhand paper[custom_data~{zq_fire:1},charged_projectiles=[]] run item modify entity @s weapon.mainhand zhanqiao:gun_ready
execute as @a[scores={zq_burst=1..}] at @s run function zhanqiao:shot_mode/gun/burst
scoreboard players set @a[tag=!zq_pulling,scores={zq_pull=1..}] zq_pull 0
tag @a remove zq_pulling
tag @a remove zq_aiming
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.offhand crossbow[custom_data~{zq_load:1}] run function zhanqiao:shot_mode/gun/cancel
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.offhand paper[custom_data~{zq_fire:1}] run function zhanqiao:shot_mode/gun/manual
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.mainhand crossbow[custom_data~{zq_load:1}] run function zhanqiao:shot_mode/gun/loading
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.mainhand paper[custom_data~{zq_fire:1}] run function zhanqiao:shot_mode/gun/held
execute as @a[tag=zq_zoom,tag=!zq_aiming] run function zhanqiao:shot_mode/gun/unzoom
