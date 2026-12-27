$function zhanqiao:economy/save {side:$(side)}
scoreboard players set @s zq_weapon -1
scoreboard players set @s zq_burst 0
scoreboard players set @s zq_pull 0
tag @s remove zq_pulling
tag @s remove zq_pressed
execute if entity @s[tag=zq_zoom] run function zhanqiao:shot_mode/gun/unzoom
