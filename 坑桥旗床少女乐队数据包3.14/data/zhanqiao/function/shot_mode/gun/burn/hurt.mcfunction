scoreboard players set #valid zq_gun 1
execute if score #eco zq_state matches 1 store result score @s ec_hp run data get entity @s Health 100
$execute if entity @a[tag=zq_origin] store success score #burnHit zq_gun run damage @s $(amount) zhanqiao:dragon_burn by @a[tag=zq_origin,limit=1]
$execute unless entity @a[tag=zq_origin] store success score #burnHit zq_gun run damage @s $(amount) zhanqiao:dragon_burn
execute unless score #burnHit zq_gun matches 1 run return 0
particle flame ~ ~1 ~ 0.24 0.32 0.24 0.015 5 normal
execute if entity @s[nbt={Health:0f}] run scoreboard players set #valid zq_gun 0
# 灼烧不再消耗护甲，不算新命中或爆头，只结算实际伤害、助攻和击杀。
execute unless score #eco zq_state matches 1 run return 0
execute unless entity @a[tag=zq_origin] run return 0
tag @s remove ec_head
execute store result score #now ec run data get entity @s Health 100
scoreboard players operation @s ec_hp -= #now ec
execute if score @s ec_hp matches 1.. run function zhanqiao:economy/record_hit
