scoreboard players operation @s ec_adr = @s ec_dmg
scoreboard players operation @s ec_adr /= #100 ec
execute if score @s ec_rounds matches 1.. run scoreboard players operation @s ec_adr /= @s ec_rounds
