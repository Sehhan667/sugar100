effect clear @s
attribute @s movement_speed base reset
attribute @s jump_strength base reset
scoreboard players add @s ec_rounds 1
item replace entity @s hotbar.2 with stone_sword[unbreakable={},custom_name={text:"短刀"}]
execute if entity @s[tag=lingzhu] run item replace entity @s hotbar.4 with shears[unbreakable={},custom_name={text:"潜行拆弹"}]
item replace entity @s inventory.0 with arrow 64
execute if score @s ec_util matches 1.. run function zhanqiao:economy/grenade
function zhanqiao:economy/select
