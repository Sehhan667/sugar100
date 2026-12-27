$scoreboard players set @s zq_pistol $(id)
$function zhanqiao:economy/slot with storage zhanqiao:guns weapons.w$(id)
execute unless score @s zq_main matches 0.. run function zhanqiao:economy/switch {side:1,slot:"pistol"}
function zhanqiao:economy/select
