# 大厅不切模式，实际进入旁观时才记录原模式。重连不能覆盖首次记录。
execute if entity @s[tag=zq_view] run return 0
tag @s add zq_view
scoreboard players set @s zq_mode 0
execute if entity @s[gamemode=creative] run scoreboard players set @s zq_mode 1
execute if entity @s[gamemode=survival] run scoreboard players set @s zq_mode 2
