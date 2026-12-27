scoreboard players reset @s zq_life
execute if score #eco zq_state matches 1 if entity @s[tag=ec_play] run function zhanqiao:economy/strip
tag @s remove ec_play
scoreboard players reset @s zq_buy
scoreboard players reset @s zq_stats
execute if entity @s[tag=zq_zoom] run function zhanqiao:shot_mode/gun/unzoom
# 只清理当前玩家的对局状态，保留选枪偏好。
scoreboard players set @s zq_leave 0
scoreboard players set @s zq_watch 0
scoreboard players set @s zq_play 0
scoreboard players set @s death 0
scoreboard players set @s deathCount 0
scoreboard players set @s killed 0
scoreboard players reset @s timer
scoreboard players set @s slidetime 0
scoreboard players set @s slidecd 20
scoreboard players set @s c4install 0
scoreboard players set @s cooldown 1
scoreboard players reset @s ammo
scoreboard players reset @s mag
scoreboard players reset @s fullmag
scoreboard players reset @s zq_weapon
scoreboard players reset @s zq_main
scoreboard players reset @s zq_pistol
scoreboard players reset @s zq_pull
scoreboard players reset @s zq_charge
scoreboard players reset @s zq_damage
tag @s remove zq_pulling
tag @s remove zq_pressed
tag @s remove zq_hold
scoreboard players reset @s zq_burst
tag @s remove zq_origin
tag @s remove zq_target
scoreboard players add @s mainweapon 0
scoreboard players add @s offweapon 0
scoreboard players add @s prop 0
tag @s remove zq_pending
tag @s remove death
tag @s remove carrying_c4
tag @s remove carrying_red_flag
tag @s remove carrying_blue_flag
tag @s remove installing
tag @s remove lingzhu
tag @s remove mowan
execute if entity @s[gamemode=spectator] run spectate
execute if entity @s[tag=zq_match] run clear @s
tag @s remove zq_match
effect clear @s
attribute @s movement_speed base reset
attribute @s jump_strength base reset
attribute @s movement_efficiency base reset
attribute @s movement_efficiency modifier remove move
attribute @s movement_speed modifier remove move
attribute @s armor base reset
attribute @s armor_toughness base reset
attribute @s knockback_resistance base reset
attribute @s attack_speed base reset
attribute @s attack_knockback base reset
execute if score *ifoldpvp ifoldpvp matches 1 run attribute @s attack_speed base set 250
execute if score *ifoldpvp ifoldpvp matches 1 run attribute @s attack_knockback base set 0.3
