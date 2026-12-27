# 从命中点向下探测脚底。站姿头部下界约 1.31 格，潜行约 1.08 格。
scoreboard players set #headshot zq_gun 0
execute positioned ~ ~-2.27 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players set #headshot zq_gun 1
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:true}}} positioned ~ ~-2.04 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players set #headshot zq_gun 1
execute if score #eco zq_state matches 1 if score #headshot zq_gun matches 1 run tag @s add ec_head
data modify storage zhanqiao:guns bands set from storage zhanqiao:guns active.bands
function zhanqiao:shot_mode/gun/band with storage zhanqiao:guns bands[0]
execute if score #headshot zq_gun matches 1 run scoreboard players set #crit zq_gun 1
return 1
