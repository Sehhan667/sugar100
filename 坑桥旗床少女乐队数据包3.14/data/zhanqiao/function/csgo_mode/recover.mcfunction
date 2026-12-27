$summon zombie $(bomb) {Tags:["c"],PersistenceRequired:true,NoAI:1b,Silent:1b,CustomName:"C4"}
function zhanqiao:csgo_mode/c4_maintain
scoreboard players set #bomb zq_state 0
tellraw @a {text:"携包者已离场，C4 已返回初始位置。",color:"yellow"}
