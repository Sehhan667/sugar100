# 下标从 0 开始，池中存的是真实编号，支持 -1 和编号间隔。
$execute store result score #poolSize map run data get storage zhanqiao:maps pools.$(mode)
$execute unless score #poolSize map matches 1.. run return run tellraw @a {text:"$(label)没有可用地图，已取消开局。",color:"red"}
scoreboard players remove #poolSize map 1
execute store result storage zhanqiao:maps request.last int 1 run scoreboard players get #poolSize map
function zhanqiao:map/roll with storage zhanqiao:maps request
function zhanqiao:map/from_pool with storage zhanqiao:maps request
