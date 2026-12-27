scoreboard players set #planted ec 1
scoreboard players set *c4time c4time 800
scoreboard players add @s ec_plants 1
scoreboard players set #pay ec 300
function zhanqiao:economy/credit
tellraw @s {text:"安包奖励 ＋300",color:"gold"}
