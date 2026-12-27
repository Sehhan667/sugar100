tag @a remove ec_cutting
$execute if score *c4position c4position matches 0 positioned $(a) run function zhanqiao:economy/cut
$execute if score *c4position c4position matches 1 positioned $(b) run function zhanqiao:economy/cut
scoreboard players set @a[tag=!ec_cutting,scores={ec_cut=1..}] ec_cut 0
execute if entity @a[tag=ec_cutting,scores={ec_cut=160..}] run return run function zhanqiao:economy/defuse
execute if entity @a[tag=ec_cutting,scores={ec_cut=80..,ec_kit=1}] run return run function zhanqiao:economy/defuse
scoreboard players remove *c4time c4time 1
