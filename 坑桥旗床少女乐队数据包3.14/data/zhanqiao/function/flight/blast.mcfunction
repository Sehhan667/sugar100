particle explosion ~ ~0.15 ~ 0 0 0 0 1
playsound entity.generic.explode block @a[distance=..48] ~ ~ ~ 1 1.15
data modify storage zhanqiao:guns frag set from entity @s Item.components."minecraft:custom_data"
function zhanqiao:flight/owner with storage zhanqiao:guns frag
execute positioned ~ ~0.2 ~ as @a[gamemode=!spectator,tag=!zq_pending,distance=..6] facing entity @s eyes run function zhanqiao:flight/shrapnel
tag @a remove zq_thrower
kill @s
