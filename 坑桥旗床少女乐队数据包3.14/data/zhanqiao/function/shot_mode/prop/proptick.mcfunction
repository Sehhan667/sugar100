# 只在出手时调整本包药水初速度，后续重力、碰撞仍由游戏处理。
execute as @e[type=lingering_potion,tag=!zq_thrown] run function zhanqiao:flight/potion
# 每颗烟雾弹只生成一次。200 tick 后自动消散。
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:114}}] at @s run function zhanqiao:shot_mode/prop/smoke_spawn
scoreboard players add @e[type=block_display,tag=smoke_cloud] smokeage 1
kill @e[type=block_display,tag=smoke_cloud,scores={smokeage=200..}]

#fla5hbang
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:514}}] at @s run effect give @a[gamemode=!spectator,distance=..6] blindness 3 1 true
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:514}}] at @s run kill @s

#摔炮
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:1}}] at @s run execute as @a[gamemode=!spectator,distance=..4] at @s run function zhanqiao:shot_mode/prop/gernade
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:1}}] at @s run particle explosion ~ ~ ~ 1 1 1 0.1 3 normal
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:1}}] at @s run playsound entity.generic.explode block @a

execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:1}}] at @s run kill @s

#摔炮
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}}] at @s run execute as @a[gamemode=!spectator,distance=..2.5] at @s run function zhanqiao:shot_mode/prop/fire
#execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}}] at @s run particle soul_fire_flame ~ ~ ~ ~ ~ ~ 1 40 force
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}},tag=!fired] at @s run data merge entity @s {RadiusPerTick:0,RadiusOnUse:0,Duration:120}
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}}] at @s run tag @s add fired
execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}}] at @s run execute as @s at @s run particle trial_spawner_detection ~ ~ ~ 2 0 2 0 20 force



#execute as @e[type=area_effect_cloud,nbt={potion_contents:{custom_color:16361777}}] at @s as @a[gamemode=!spectator,distance=..4] run function zhanqiao:shot_mode/prop/fire

#data modify entity @a[limit=1] Fire set value true
