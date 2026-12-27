scoreboard players set #redFlag zq_state 0
scoreboard players set #blueFlag zq_state 0
execute if score *debug debug matches 1 run tellraw @a "resetflag.mcfunction executed"
kill @e[tag=redflag_display]
kill @e[tag=blueflag_display]
function zhanqiao:map/go/teams with storage zhanqiao:maps active.flag
tag @a remove carrying_red_flag
tag @a remove carrying_blue_flag
function zhanqiao:flag_mode/place_flags with storage zhanqiao:maps active.flag
data modify storage zhanqiao:maps active.ready set value 1

item replace entity @e[type=zombie,tag=redflag] weapon.mainhand with air
item replace entity @e[type=zombie,tag=blueflag] weapon.mainhand with air
item replace entity @e[type=zombie,tag=redflag] armor.head with air
item replace entity @e[type=zombie,tag=blueflag] armor.head with air
effect give @e[type=zombie,tag=redflag] resistance infinite 255 true
effect give @e[type=zombie,tag=redflag] invisibility infinite 255 true
effect give @e[type=zombie,tag=redflag] fire_resistance infinite 255 true
effect give @e[type=zombie,tag=blueflag] resistance infinite 255 true
effect give @e[type=zombie,tag=blueflag] invisibility infinite 255 true
effect give @e[type=zombie,tag=blueflag] fire_resistance infinite 255 true
execute as @e[type=zombie,tag=redflag] run data remove entity @s CustomName
execute as @e[type=zombie,tag=blueflag] run data remove entity @s CustomName
execute as @e[type=zombie,tag=redflag] run function zhanqiao:flag_mode/red_flag_display
execute as @e[type=zombie,tag=blueflag] run function zhanqiao:flag_mode/blue_flag_display
execute if score *InFlagGame InFlagGame matches 1 run item replace entity @a armor.head with minecraft:air
