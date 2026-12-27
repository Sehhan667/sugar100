# 保存当前槽，切断旧枪的换弹和连发状态。
$execute if score @s zq_weapon = @s ec_$(slot) if score @s zq_weapon matches 0.. run function zhanqiao:economy/stow {side:$(side)}
$clear @s paper[custom_data~{zq_fire:1,side:$(side)}]
$clear @s crossbow[custom_data~{zq_load:1,side:$(side)}]
$scoreboard players set @s ec_$(slot) -1
$scoreboard players set @s zq_$(slot) -1
