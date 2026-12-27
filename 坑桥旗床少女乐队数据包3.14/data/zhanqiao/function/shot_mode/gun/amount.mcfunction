$scoreboard players set #pellet zq_gun $(body)
$execute if score #headshot zq_gun matches 1 run scoreboard players set #pellet zq_gun $(head)
execute if score #eco zq_state matches 1 if score @s ec_vest matches 1.. run function zhanqiao:economy/protect
scoreboard players operation @s zq_damage += #pellet zq_gun
