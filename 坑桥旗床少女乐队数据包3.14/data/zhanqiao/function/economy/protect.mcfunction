execute if score #headshot zq_gun matches 1 unless score @s ec_vest matches 2 run return 0
scoreboard players set #percent ec 75
execute if score #headshot zq_gun matches 1 run scoreboard players set #percent ec 80
scoreboard players operation #pellet zq_gun *= #percent ec
scoreboard players operation #pellet zq_gun /= #100 ec
