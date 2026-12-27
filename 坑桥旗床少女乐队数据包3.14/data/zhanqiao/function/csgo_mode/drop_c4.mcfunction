execute unless entity @s[tag=carrying_c4] run return 0
summon zombie ~ ~ ~ {Tags:["c"],PersistenceRequired:true,NoAI:1b,Silent:1b,CustomName:"C4"}
function zhanqiao:csgo_mode/c4_maintain
tag @s remove carrying_c4
scoreboard players set #bomb zq_state 0
