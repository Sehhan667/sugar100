function zhanqiao:team/clean
function zhanqiao:team/ensure
function zhanqiao:team/notice
execute if score #phase zq_state matches 0 run return run function zhanqiao:team/lobby
execute if entity @s[team=spectator] run function zhanqiao:team/mark_view
execute if entity @s[team=spectator] run return run function zhanqiao:team/view
tag @s remove zq_view
scoreboard players reset @s zq_mode
tag @s add zq_match
clear @s
# 预加载期间尚未开第一回合，统一由地图初始化带入。
execute if score #phase zq_state matches 1 run return run gamemode spectator @s
execute if score *InCSGOGame InCSGOGame matches 1 run return run function zhanqiao:team/pending
function zhanqiao:team/respawn
