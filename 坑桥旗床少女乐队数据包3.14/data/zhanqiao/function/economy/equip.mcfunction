clear @s
effect clear @s
attribute @s movement_speed base reset
attribute @s jump_strength base reset
scoreboard players set @s zq_weapon -1
scoreboard players operation @s zq_main = @s ec_main
scoreboard players operation @s zq_pistol = @s ec_pistol
scoreboard players set @s ec_cd0 0
scoreboard players set @s ec_cd1 0
scoreboard players add @s ec_rounds 1
execute store result storage zhanqiao:guns order.main int 1 run scoreboard players get @s ec_main
execute store result storage zhanqiao:guns order.pistol int 1 run scoreboard players get @s ec_pistol
function zhanqiao:economy/issue with storage zhanqiao:guns order
item replace entity @s hotbar.2 with stone_sword[unbreakable={},custom_name={text:"短刀"}]
execute if entity @s[tag=lingzhu] run item replace entity @s hotbar.4 with shears[unbreakable={},custom_name={text:"潜行拆弹"}]
item replace entity @s inventory.0 with arrow 64
execute if score @s ec_util matches 1.. run function zhanqiao:economy/grenade
function zhanqiao:economy/select
