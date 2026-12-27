function zhanqiao:shot_mode/gun/tick
execute as @e[type=arrow] at @s if entity @s[nbt={inGround:1b}] run kill @s
execute if score *InShotGameWin InShotGameWin matches 1 run kill @e[type=zombie]
execute as @e[type=item,nbt={Item:{id:"minecraft:crossbow"}}] unless items entity @s contents crossbow[custom_data~{zq_load:1}] run function zhanqiao:shot_mode/item_drop
execute as @e[type=item,nbt={Item:{id:"minecraft:bow"}}] run function zhanqiao:shot_mode/item_drop
execute if score *InShotGameWin InShotGameWin matches 1 run scoreboard players remove @a[scores={timer=1..}] timer 1
execute if score *InShotGameWin InShotGameWin matches 1 run execute as @a[scores={timer=0},team=red] run tp @s 43 100 -33
execute if score *InShotGameWin InShotGameWin matches 1 run execute as @a[scores={timer=0},team=blue] run tp @s 25 100 56
execute if score *InShotGameWin InShotGameWin matches 1 run scoreboard players set @a[scores={timer=0}] timer -1
