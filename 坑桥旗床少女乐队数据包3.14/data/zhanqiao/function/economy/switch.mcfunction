$execute unless score @s zq_$(slot) matches 0.. run return 0
$execute if score @s zq_weapon = @s zq_$(slot) run return 0
execute if score @s zq_weapon matches 0.. if score @s zq_weapon = @s zq_main run function zhanqiao:economy/save {side:0}
execute if score @s zq_weapon matches 0.. if score @s zq_weapon = @s zq_pistol run function zhanqiao:economy/save {side:1}
$scoreboard players operation @s zq_weapon = @s zq_$(slot)
$scoreboard players operation @s mag = @s ec_mag$(side)
$scoreboard players operation @s fullmag = @s ec_cap$(side)
$scoreboard players operation @s ammo = @s ec_ammo$(side)
$scoreboard players operation @s cooldown = @s ec_cd$(side)
$scoreboard players operation @s zq_charge = @s ec_pull$(side)
scoreboard players set @s zq_pull 0
scoreboard players set @s zq_burst 0
tag @s remove zq_pulling
tag @s remove zq_pressed
