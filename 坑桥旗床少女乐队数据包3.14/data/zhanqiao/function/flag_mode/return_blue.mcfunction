$summon zombie $(blue_flag) {Tags:["blueflag","flag_core"],NoAI:1b,Silent:1b,PersistenceRequired:true}
scoreboard players set #blueFlag zq_state 0
kill @e[tag=blueflag_display]
execute as @e[type=zombie,tag=blueflag] at @s run function zhanqiao:flag_mode/blue_flag_display
