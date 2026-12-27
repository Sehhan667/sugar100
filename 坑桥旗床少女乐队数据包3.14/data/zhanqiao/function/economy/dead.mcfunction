execute if score @s ec_main matches 0.. rotated ~-24 -12 run function zhanqiao:economy/toss {slot:"main",side:0}
execute if score @s ec_pistol matches 0.. rotated ~24 -12 run function zhanqiao:economy/toss {slot:"pistol",side:1}
scoreboard players add @s ec_deaths 1
function zhanqiao:economy/strip
