$scoreboard players set @s zq_main $(id)
scoreboard players set @s zq_weapon -1
$function zhanqiao:economy/slot with storage zhanqiao:guns weapons.w$(id)
function zhanqiao:economy/switch {side:0,slot:"main"}
