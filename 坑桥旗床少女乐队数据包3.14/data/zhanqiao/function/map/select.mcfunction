# 先验证地图，再检查队伍。两者都通过后才替换本局配置。
data remove storage zhanqiao:maps pending
data remove storage zhanqiao:maps request
execute unless score #random map matches 1 unless score *map map = *map map run tellraw @a {text:"尚未选择地图，请先选图再开始游戏。",color:"red"}
execute unless score #random map matches 1 unless score *map map = *map map run return fail
$data modify storage zhanqiao:maps request set value {mode:"$(mode)",label:"$(label)"}
execute if score #random map matches 1 run function zhanqiao:map/random with storage zhanqiao:maps request
execute unless score #random map matches 1 store result storage zhanqiao:maps request.id int 1 run scoreboard players get *map map
execute unless data storage zhanqiao:maps request.id run data remove storage zhanqiao:maps request
execute unless data storage zhanqiao:maps request.id run return fail
function zhanqiao:map/lookup with storage zhanqiao:maps request
data remove storage zhanqiao:maps request
execute unless data storage zhanqiao:maps pending run return fail

$execute store result score #allow zq_state run function zhanqiao:team/check {strict:$(strict)}
execute unless score #allow zq_state matches 1 run data remove storage zhanqiao:maps pending
execute unless score #allow zq_state matches 1 run return fail
function zhanqiao:map/close
data modify storage zhanqiao:maps active set from storage zhanqiao:maps pending
data remove storage zhanqiao:maps pending
$execute if score #random map matches 1 run tellraw @a [{text:"$(label) · 随机地图  ",color:"gold"},{nbt:"active.name",storage:"zhanqiao:maps",color:"aqua"},{text:"  #",color:"gray"},{nbt:"active.id",storage:"zhanqiao:maps",color:"gray"}]
return 1
