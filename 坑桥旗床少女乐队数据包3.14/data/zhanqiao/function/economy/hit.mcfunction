execute store result score #now ec run data get entity @s Health 100
scoreboard players operation @s ec_hp -= #now ec
execute unless score @s ec_hp matches 1.. run return 0
execute if score @s ec_wear matches 1.. run function zhanqiao:economy/armor/impact
execute if score @s ec_hwear matches 1.. run function zhanqiao:economy/armor/impact
function zhanqiao:economy/record_hit
