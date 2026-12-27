execute store result score #selected map run function zhanqiao:map/select {mode:"csgo",label:"经济爆破",strict:1}
execute unless score #selected map matches 1 run return fail
execute if score *debug debug matches 1 run tellraw @a "startcsgo.mcfunction executed"
scoreboard players set #eco zq_state 1
scoreboard players set #redloss ec 0
scoreboard players set #blueloss ec 0
scoreboard players set #buy ec 0
scoreboard players set #serial ec 0
scoreboard players set *InShotGame InShotGame 1
tellraw @a {text:"经济爆破  ·  先胜七局，六局后交换攻守。每半场起始 ＄800。",color:"gold"}
function zhanqiao:team/begin
function zhanqiao:csgo_mode/open
