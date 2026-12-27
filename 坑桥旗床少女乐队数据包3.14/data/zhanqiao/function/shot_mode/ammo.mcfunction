scoreboard players add @s mainweapon 0
scoreboard players add @s offweapon 0
scoreboard players set @s zq_main -1
scoreboard players set @s zq_pistol -1
scoreboard players set @s ec_cd0 0
scoreboard players set @s ec_cd1 0
scoreboard players operation @s zq_weapon = @s mainweapon
scoreboard players set @s cooldown 0
scoreboard players set @s zq_burst 0
tag @s remove zq_pressed
tag @s remove zq_hold
scoreboard players set @s zq_pull 0
tag @s remove zq_pulling
execute if entity @s[tag=zq_zoom] run function zhanqiao:shot_mode/gun/unzoom
scoreboard players set @s ammo 0
scoreboard players set @s mag 0
scoreboard players set @s fullmag 0
execute if score @s mainweapon matches 4 run return run scoreboard players set @s zq_weapon -1
execute store result storage zhanqiao:guns job.id int 1 run scoreboard players get @s zq_weapon
function zhanqiao:shot_mode/gun/validate with storage zhanqiao:guns job
data modify storage zhanqiao:guns job.action set value "equip"
function zhanqiao:shot_mode/gun/run
