execute if score #locked zq_state matches 1 run return 0
#debug
execute if score *debug debug matches 1 run tellraw @a "slide.mcfunction executed"

scoreboard players set @s slidetime 6
scoreboard players set @s slidecd 35
