summon marker ~ ~ ~ {Tags:["zq_axis"]}
execute positioned ^ ^ ^1 run summon marker ~ ~ ~ {Tags:["zq_tip"]}

execute store result score #x ec run data get entity @e[type=marker,tag=zq_tip,limit=1] Pos[0] 1000
execute store result score #base ec run data get entity @e[type=marker,tag=zq_axis,limit=1] Pos[0] 1000
scoreboard players operation #x ec -= #base ec

execute store result score #y ec run data get entity @e[type=marker,tag=zq_tip,limit=1] Pos[1] 1000
execute store result score #base ec run data get entity @e[type=marker,tag=zq_axis,limit=1] Pos[1] 1000
scoreboard players operation #y ec -= #base ec

execute store result score #z ec run data get entity @e[type=marker,tag=zq_tip,limit=1] Pos[2] 1000
execute store result score #base ec run data get entity @e[type=marker,tag=zq_axis,limit=1] Pos[2] 1000
scoreboard players operation #z ec -= #base ec

kill @e[tag=zq_axis]
kill @e[tag=zq_tip]
