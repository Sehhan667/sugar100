advancement revoke @s only minecraft:ammo_reload
execute unless score *InShotGame InShotGame matches 1 run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless items entity @s weapon.mainhand crossbow[custom_data~{zq_load:1}] run return 0
tag @s add zq_pulling
scoreboard players add @s zq_pull 1
