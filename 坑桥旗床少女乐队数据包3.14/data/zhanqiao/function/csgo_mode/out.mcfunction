execute if score #eco zq_state matches 1 if entity @s[tag=ec_play] run function zhanqiao:economy/dead
execute if entity @s[tag=carrying_c4] run function zhanqiao:csgo_mode/drop_c4
scoreboard players set @s deathCount 0
scoreboard players set @s c4install 0
tag @s remove installing
tag @s add zq_pending
clear @s
function zhanqiao:team/view
