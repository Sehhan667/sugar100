$execute if score @s ec_main matches $(id) run return run tellraw @s "已持有该主武器。"
$execute if score @s ec_pistol matches $(id) run return run tellraw @s "已持有该手枪。"
$scoreboard players set #side ec $(side)
$execute if score #side ec matches 1 run return run function zhanqiao:economy/pay {field:"pistol",value:$(id),price:$(price),name:"$(name)"}
$function zhanqiao:economy/pay {field:"main",value:$(id),price:$(price),name:"$(name)"}
