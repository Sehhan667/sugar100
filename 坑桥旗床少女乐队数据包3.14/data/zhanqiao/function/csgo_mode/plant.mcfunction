tag @s add installing
function zhanqiao:csgo_mode/c4_install
execute unless score @s c4install matches 80.. run return 0
scoreboard players set @s c4install 0
setblock ~ ~ ~ obsidian
kill @e[tag=c4site_display]
$scoreboard players set *c4position c4position $(site)
tag @a remove carrying_c4
scoreboard players set #bomb zq_state 0
function zhanqiao:csgo_mode/c4time
execute if score #eco zq_state matches 1 run function zhanqiao:economy/planted
title @a title "炸弹已安放！"
title @s actionbar ""
execute as @a at @s run playsound entity.ender_dragon.hurt player @s
bossbar set minecraft:time visible true
clear @a[tag=!carrying_c4] stick
