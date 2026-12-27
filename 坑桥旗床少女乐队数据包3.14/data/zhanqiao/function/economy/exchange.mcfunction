$execute unless score @s ec_$(slot) matches 0.. store result score #used ec run data get entity @s Inventory
$execute unless score @s ec_$(slot) matches 0.. if score #used ec matches 36.. run return run tellraw @s "背包已满。"
$function zhanqiao:economy/toss {slot:"$(slot)",side:$(side)}
$scoreboard players set @s ec_$(slot) $(id)
$function zhanqiao:economy/deliver {slot:"$(slot)",side:$(side),id:$(id)}
$scoreboard players operation @s ec_mag$(side) = @e[tag=zq_taken,limit=1] mag
$scoreboard players operation @s ec_ammo$(side) = @e[tag=zq_taken,limit=1] ammo
$scoreboard players operation @s ec_cd$(side) = @e[tag=zq_taken,limit=1] cooldown
execute as @e[tag=zq_taken] on passengers run kill @s
kill @e[tag=zq_taken]
function zhanqiao:economy/select
playsound entity.item.pickup player @s
