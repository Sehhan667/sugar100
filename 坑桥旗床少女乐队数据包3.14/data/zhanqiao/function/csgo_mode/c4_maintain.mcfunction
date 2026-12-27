# C4 标记僵尸的常驻维护：清装备/名字、上隐身火抗抗性、补齐并跟随 TNT 展示实体。
# 必须在 csgotick 所有提前返回之前调用，保证经济爆破购买阶段（#buy ec > 0）也生效。
# 只处理带 c 标记的 C4 僵尸，避免把其他模式/野生的僵尸误当成 C4。
execute as @e[type=zombie,tag=c,tag=!c4] run data remove entity @s CustomName
tag @e[type=zombie,tag=c,tag=!c4] add c4
execute as @e[type=zombie,tag=c4] run data remove entity @s CustomName
item replace entity @e[type=zombie,tag=c4] weapon.mainhand with air
item replace entity @e[type=zombie,tag=c4] armor.head with air
effect give @e[type=zombie,tag=c4] resistance infinite 255 true
effect give @e[type=zombie,tag=c4] invisibility infinite 255 true
effect give @e[type=zombie,tag=c4] fire_resistance infinite 255 true
execute as @e[type=zombie,tag=c4] unless entity @e[type=block_display,tag=c4_display,distance=..0.5] run function zhanqiao:csgo_mode/c4_display
execute as @e[type=zombie,tag=c4] at @s run tp @e[type=block_display,tag=c4_display,limit=1,sort=nearest] ~ ~0.5 ~
