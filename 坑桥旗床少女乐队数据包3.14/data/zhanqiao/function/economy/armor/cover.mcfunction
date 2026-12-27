$execute unless score @s $(pool) > @s $(wear) run return 0
$scoreboard players operation #covered ec = @s $(pool)
$scoreboard players operation #covered ec -= @s $(wear)
scoreboard players operation #cost ec = #pellet zq_gun
scoreboard players operation #cost ec *= #wearRate ec
scoreboard players operation #covered ec < #cost ec
$scoreboard players operation @s $(wear) += #covered ec
scoreboard players operation #covered ec /= #wearRate ec
scoreboard players operation #pellet zq_gun -= #covered ec
$scoreboard players set #percent ec $(percent)
scoreboard players operation #covered ec *= #percent ec
scoreboard players operation #covered ec /= #100 ec
scoreboard players operation #pellet zq_gun += #covered ec
