execute if entity @s[tag=zq_zoom] run function zhanqiao:shot_mode/gun/unzoom
scoreboard players set @s zq_pull 0
scoreboard players set @s zq_burst 0
tag @s remove zq_pulling
execute unless items entity @s container.* #minecraft:arrows run give @s arrow 1
data modify storage zhanqiao:guns job.action set value "crossbow"
execute if score @s zq_charge matches 25 run data modify storage zhanqiao:guns job.action set value "plain"
function zhanqiao:shot_mode/gun/run
