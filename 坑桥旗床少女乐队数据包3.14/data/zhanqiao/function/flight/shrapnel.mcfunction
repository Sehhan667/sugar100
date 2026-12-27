scoreboard players set #power ec 4
execute if entity @s[distance=..4] run scoreboard players set #power ec 9
execute if entity @s[distance=..2] run scoreboard players set #power ec 16
scoreboard players set #steps ec 19
execute at @s anchored eyes positioned ^ ^ ^0 anchored feet run summon marker ~ ~ ~ {Tags:["zq_eye"]}
execute anchored feet run function zhanqiao:flight/sight
kill @e[type=marker,tag=zq_eye]
