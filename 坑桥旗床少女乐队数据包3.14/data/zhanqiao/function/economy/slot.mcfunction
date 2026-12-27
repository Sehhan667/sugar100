$scoreboard players set @s ec_mag$(side) $(mag)
$scoreboard players set @s ec_cap$(side) $(mag)
$scoreboard players set @s ec_ammo$(side) $(reserve)
$scoreboard players set #q ec $(quick)
scoreboard players operation #q ec *= #five zq_gun
$scoreboard players set @s ec_pull$(side) 25
$scoreboard players operation @s ec_pull$(side) -= #q ec
$data modify storage zhanqiao:guns item set from storage zhanqiao:guns weapons.w$(id)
# 经济模式预留快捷栏 1、2，普通模式让出已有道具占用的位置。
data modify storage zhanqiao:guns item.command set value "give @s"
$execute if score #eco zq_state matches 1 unless items entity @s hotbar.$(side) * run data modify storage zhanqiao:guns item.command set value "item replace entity @s hotbar.$(side) with"
function zhanqiao:shot_mode/gun/item with storage zhanqiao:guns item
