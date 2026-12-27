execute unless data storage zhanqiao:maps active.ready run return 0
execute if score *蓝队 score matches 5.. run function zhanqiao:blue_gg
execute if score *红队 score matches 5.. run function zhanqiao:red_gg
execute unless score *InFlagGame InFlagGame matches 1 run return 0
execute if data storage zhanqiao:maps active.flag.tick run function zhanqiao:flag_mode/map_tick with storage zhanqiao:maps active.flag

execute as @a[tag=carrying_red_flag] run effect give @s glowing 1 0 true
execute as @a[tag=carrying_blue_flag] run effect give @s glowing 1 0 true
execute as @a[tag=carrying_red_flag] run effect give @s slowness 1 0 true
execute as @a[tag=carrying_blue_flag] run effect give @s slowness 1 0 true
execute as @a[tag=carrying_red_flag] run effect give @s slow_falling 1 0 true
execute as @a[tag=carrying_blue_flag] run effect give @s slow_falling 1 0 true
title @a[tag=carrying_red_flag] actionbar {"text":"你正在携带红队旗帜！","color":"red"}
title @a[tag=carrying_blue_flag] actionbar {"text":"你正在携带蓝队旗帜！","color":"blue"}
function zhanqiao:map/spawn with storage zhanqiao:maps active.flag
execute as @a[tag=carrying_red_flag,scores={deathCount=1..}] run function zhanqiao:flag_mode/drop_red_flag
execute as @a[tag=carrying_blue_flag,scores={deathCount=1..}] run function zhanqiao:flag_mode/drop_blue_flag
function zhanqiao:flag_mode/check_bases with storage zhanqiao:maps active.flag

item replace entity @e[tag=redflag,type=zombie] weapon.mainhand with air
item replace entity @e[tag=blueflag,type=zombie] weapon.mainhand with air
item replace entity @e[tag=redflag,type=zombie] armor.head with air
item replace entity @e[tag=blueflag,type=zombie] armor.head with air
effect give @e[tag=redflag,type=zombie] resistance infinite 255 true
effect give @e[tag=redflag,type=zombie] invisibility infinite 255 true
effect give @e[tag=redflag,type=zombie] fire_resistance infinite 255 true
effect give @e[tag=blueflag,type=zombie] resistance infinite 255 true
effect give @e[tag=blueflag,type=zombie] invisibility infinite 255 true
effect give @e[tag=blueflag,type=zombie] fire_resistance infinite 255 true
execute as @e[tag=redflag,type=zombie] run data remove entity @s CustomName
execute as @e[tag=blueflag,type=zombie] run data remove entity @s CustomName
execute as @e[type=zombie,tag=redflag] run data merge entity @s {Fire:-20}
execute as @e[type=zombie,tag=blueflag] run data merge entity @s {Fire:-20}
execute as @e[type=zombie] at @s run teleport @s ~ ~ ~ 1 1
