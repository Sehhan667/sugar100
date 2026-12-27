advancement revoke @s only minecraft:ammo_reduce
execute unless items entity @s weapon.mainhand paper[custom_data~{zq_fire:1}] run return 0
tag @s add zq_hold
execute if entity @s[tag=zq_pressed] unless items entity @s weapon.mainhand paper[custom_data~{mode:"auto"}] run return 0
tag @s add zq_pressed
execute if score @s zq_burst matches 1.. run return 0
function zhanqiao:shot_mode/gun/try_fire
