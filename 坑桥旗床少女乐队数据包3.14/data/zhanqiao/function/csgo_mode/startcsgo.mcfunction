execute store result score #selected map run function zhanqiao:map/select {mode:"csgo",label:"爆破",strict:1}
execute unless score #selected map matches 1 run return fail
execute if score *debug debug matches 1 run tellraw @a "startcsgo.mcfunction executed"
scoreboard players set #eco zq_state 0
function zhanqiao:team/begin
function zhanqiao:csgo_mode/open
