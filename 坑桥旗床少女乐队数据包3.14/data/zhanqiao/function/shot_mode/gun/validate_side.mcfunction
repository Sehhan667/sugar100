$execute if data storage zhanqiao:guns weapons.w$(id){side:1} run return 1
scoreboard players set @s offweapon 0
tellraw @s {text:"所选副武器已下架或槽位不匹配，已切换到默认副武器。",color:"yellow"}
