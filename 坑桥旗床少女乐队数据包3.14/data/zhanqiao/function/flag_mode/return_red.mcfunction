$summon zombie $(red_flag) {Tags:["redflag","flag_core"],NoAI:1b,Silent:1b,PersistenceRequired:true}
scoreboard players set #redFlag zq_state 0
kill @e[tag=redflag_display]
execute as @e[type=zombie,tag=redflag] at @s run function zhanqiao:flag_mode/red_flag_display
