execute unless score #phase zq_state matches 2 run scoreboard players set @s zq_burst 0
execute if score #locked zq_state matches 1 run scoreboard players set @s zq_burst 0
execute if entity @s[gamemode=spectator] run scoreboard players set @s zq_burst 0
execute if entity @s[tag=zq_pending] run scoreboard players set @s zq_burst 0
execute unless score @s mag matches 1.. run scoreboard players set @s zq_burst 0
execute unless items entity @s weapon.mainhand paper[custom_data~{zq_fire:1,mode:"burst"}] run scoreboard players set @s zq_burst 0
execute if score @s zq_burst matches 1.. if score @s cooldown matches ..0 run function zhanqiao:shot_mode/gun/try_fire
