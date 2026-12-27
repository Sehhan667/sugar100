$scoreboard players set #choice zq_gun $(id)
$scoreboard players set #side zq_gun $(side)
execute if score #side zq_gun matches 0 if score #choice zq_gun matches 4 run return run scoreboard players set @s mainweapon 4
execute if score #side zq_gun matches 1 if score #choice zq_gun matches 0..6 run return run scoreboard players operation @s offweapon = #choice zq_gun
$execute unless data storage zhanqiao:guns weapons.w$(id){side:$(side)} run return run tellraw @s {text:"武器不存在或槽位不匹配。",color:"red"}
$scoreboard players set @s $(target) $(id)
$tellraw @s [{text:"已选择 ",color:"green"},{nbt:"weapons.w$(id).name",storage:"zhanqiao:guns"},{text:"，下次常规发装生效。",color:"gray"}]
