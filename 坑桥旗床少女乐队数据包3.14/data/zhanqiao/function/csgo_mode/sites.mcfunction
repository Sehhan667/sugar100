# 在包点坐标执行安装，保持原有 1.5 格半径和潜行判定。
$execute positioned $(a) as @a[tag=carrying_c4,distance=..1.5] if predicate {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{sneak:true}}}} run function zhanqiao:csgo_mode/plant {site:0}
$execute positioned $(b) as @a[tag=carrying_c4,distance=..1.5] if predicate {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{sneak:true}}}} run function zhanqiao:csgo_mode/plant {site:1}
execute as @a[tag=carrying_c4,tag=!installing] run scoreboard players set @s c4install 0
tag @a remove installing

execute if score #eco zq_state matches 1 if score *c4time c4time matches 1.. run function zhanqiao:economy/site with storage zhanqiao:maps active.csgo
execute if score #eco zq_state matches 1 if score #buy ec matches 1.. run return 0
execute unless score #phase zq_state matches 2 run return 0
execute unless score *InCSGOGame InCSGOGame matches 1 run return 0
$execute unless score #eco zq_state matches 1 if block $(a) obsidian run scoreboard players remove *c4time c4time 1
$execute unless score #eco zq_state matches 1 if block $(b) obsidian run scoreboard players remove *c4time c4time 1
$execute unless score #eco zq_state matches 1 if score *c4time c4time matches 0.. if score *c4position c4position matches 0 if block $(a) air run return run function zhanqiao:csgo_mode/defused
$execute unless score #eco zq_state matches 1 if score *c4time c4time matches 0.. if score *c4position c4position matches 1 if block $(b) air run return run function zhanqiao:csgo_mode/defused

# 只判定当前回合的存活者。已安包时即使进攻方全灭，防守方仍需拆包。
execute if entity @a[team=red,gamemode=!spectator,tag=!zq_pending] if entity @a[team=blue,gamemode=!spectator,tag=!zq_pending] run return 0
execute if score *c4time c4time matches 0.. if score *c4team c4team matches 1 unless entity @a[team=blue,gamemode=!spectator,tag=!zq_pending] run return run function zhanqiao:redwin
execute if score *c4time c4time matches 0.. if score *c4team c4team matches 0 unless entity @a[team=red,gamemode=!spectator,tag=!zq_pending] run return run function zhanqiao:bluewin
execute if score *c4time c4time matches 0.. run return 0
execute if entity @a[team=red,gamemode=!spectator,tag=!zq_pending] run return run function zhanqiao:redwin
execute if entity @a[team=blue,gamemode=!spectator,tag=!zq_pending] run return run function zhanqiao:bluewin
# 同时离场或同归于尽，不送分。
function zhanqiao:csgo_mode/next
