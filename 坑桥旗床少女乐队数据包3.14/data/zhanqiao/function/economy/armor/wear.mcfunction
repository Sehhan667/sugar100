$scoreboard players operation @s $(pool) -= @s $(wear)
$scoreboard players set @s $(wear) 0
$scoreboard players operation @s $(display) = @s $(pool)
$scoreboard players operation @s $(display) *= #100 ec
$scoreboard players operation @s $(display) += #$(max) ec
$scoreboard players remove @s $(display) 1
$scoreboard players operation @s $(display) /= #$(max) ec
$execute if score @s $(pool) matches 1.. run return 0
scoreboard players set #broken ec 1
$particle minecraft:item{item:{id:"minecraft:$(item)",count:1}} ~ ~$(height) ~ 0.25 0.18 0.25 0.16 24 force @a[distance=..48]
