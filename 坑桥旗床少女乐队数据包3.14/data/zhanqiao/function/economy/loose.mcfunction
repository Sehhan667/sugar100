# 只接管玩家主动丢弃的真枪，按投掷者 UUID 匹配。
execute unless data entity @s Thrower run return 0
data modify storage zhanqiao:guns loose.owner set from entity @s Thrower
data modify storage zhanqiao:guns loose.id set from entity @s Item.components."minecraft:custom_data".zq_gun
function zhanqiao:economy/manual_drop with storage zhanqiao:guns loose
kill @s
