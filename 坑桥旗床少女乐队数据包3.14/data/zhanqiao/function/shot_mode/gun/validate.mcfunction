$execute if data storage zhanqiao:guns weapons.w$(id){side:0} run return 1
# 兼容曾把手枪选成主武器的旧存档，已设置的非默认副武器优先。
$execute if data storage zhanqiao:guns weapons.w$(id){side:1} if score @s offweapon matches 0 run scoreboard players set @s offweapon $(id)
scoreboard players set @s zq_weapon 0
scoreboard players set @s mainweapon 0
tellraw @s {text:"原主武器已下架或移入副武器，主武器切换到 GKS。",color:"yellow"}
