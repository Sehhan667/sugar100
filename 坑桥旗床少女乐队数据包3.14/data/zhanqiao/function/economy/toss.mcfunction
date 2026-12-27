$execute unless score @s ec_$(slot) matches 0.. run return 0
$execute store result storage zhanqiao:guns toss.id int 1 run scoreboard players get @s ec_$(slot)
$function zhanqiao:economy/detach {slot:"$(slot)",side:$(side)}
function zhanqiao:economy/spawn with storage zhanqiao:guns toss
