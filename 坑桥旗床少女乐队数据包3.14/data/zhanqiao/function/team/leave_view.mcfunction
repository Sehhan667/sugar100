# 仅恢复本数据包切换过的旁观者，默认大厅为冒险模式。
execute if entity @s[gamemode=spectator] run spectate
gamemode adventure @s
execute if score @s zq_mode matches 1 run gamemode creative @s
execute if score @s zq_mode matches 2 run gamemode survival @s
tag @s remove zq_view
scoreboard players reset @s zq_mode
