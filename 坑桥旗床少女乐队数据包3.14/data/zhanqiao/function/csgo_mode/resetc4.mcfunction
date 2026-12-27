function zhanqiao:flight/clear
execute if score *debug debug matches 1 run tellraw @a "resetc4.mcfunction executed"
tag @a remove carrying_c4
tag @a remove installing
scoreboard players set @a c4install 0
scoreboard players set *c4time c4time -1
scoreboard players reset *c4position c4position
scoreboard players set #bomb zq_state 0
bossbar set time players @a
bossbar set lefttime players @a
kill @e[type=arrow]
kill @e[type=area_effect_cloud]
kill @e[type=lingering_potion]
kill @e[tag=c4site_display]
tag @a remove lingzhu
tag @a remove mowan
execute as @a at @s run scoreboard players set @s deathCount 0
execute unless score #eco zq_state matches 1 store result score *c4team c4team run random value 0..1
execute if score #eco zq_state matches 1 run function zhanqiao:economy/side
execute if score *c4team c4team matches 1 run function zhanqiao:csgo_mode/roles {attack:"red",defend:"blue"}
execute if score *c4team c4team matches 0 run function zhanqiao:csgo_mode/roles {attack:"blue",defend:"red"}
function zhanqiao:csgo_mode/setup with storage zhanqiao:maps active.csgo
gamerule immediate_respawn true
bossbar set minecraft:time visible false
execute store result score *lefttime lefttime run scoreboard players get *maxlefttime maxlefttime
clear @a[tag=!carrying_c4] stick
