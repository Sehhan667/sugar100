# 每个目标每发仅结算一次。即使两件同时破碎，也只播放一次损坏声。
scoreboard players set #broken ec 0
execute if score @s ec_wear matches 1.. run function zhanqiao:economy/armor/wear {pool:"ec_plate",wear:"ec_wear",max:"plateMax",display:"ec_armor",item:"iron_chestplate",height:1.0}
execute if score @s ec_hwear matches 1.. run function zhanqiao:economy/armor/wear {pool:"ec_helm",wear:"ec_hwear",max:"helmMax",display:"ec_helmet",item:"iron_helmet",height:1.6}
execute if score #broken ec matches 1 run return run function zhanqiao:economy/armor/break
execute if score #armorSound zq_gun matches 0 run scoreboard players set #armorSound zq_gun 1
playsound block.netherite_block.hit player @a[tag=!zq_origin,distance=..14] ~ ~1 ~ 0.95 0.68
