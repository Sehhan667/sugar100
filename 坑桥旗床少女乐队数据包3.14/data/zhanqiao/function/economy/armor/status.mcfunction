# 保留原来的装备编号，3 表示防弹衣已碎但头盔还在。
scoreboard players set @s ec_vest 0
execute if score @s ec_plate matches 1.. run scoreboard players set @s ec_vest 1
execute if score @s ec_helm matches 1.. run scoreboard players set @s ec_vest 3
execute if score @s ec_plate matches 1.. if score @s ec_helm matches 1.. run scoreboard players set @s ec_vest 2
