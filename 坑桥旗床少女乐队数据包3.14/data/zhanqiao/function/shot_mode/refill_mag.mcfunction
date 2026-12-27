# 只结算当前弹匣缺口，备弹不足时装入余量。
scoreboard players operation #take zq_gun = @s fullmag
scoreboard players operation #take zq_gun -= @s mag
scoreboard players operation #take zq_gun < @s ammo
scoreboard players operation @s mag += #take zq_gun
scoreboard players operation @s ammo -= #take zq_gun
scoreboard players set @s zq_pull 0
tag @s remove zq_pulling
execute store result storage zhanqiao:guns job.id int 1 run scoreboard players get @s zq_weapon
function zhanqiao:shot_mode/gun/restore with storage zhanqiao:guns job
playsound minecraft:item.crossbow.loading_end player @a[distance=..12] ~ ~ ~ 0.6 1.1
