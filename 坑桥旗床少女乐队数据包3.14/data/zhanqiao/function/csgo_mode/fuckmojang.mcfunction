# 预加载期间有人离开时也不能启动空队回合。
execute unless score #phase zq_state matches 1 run return 0
execute unless data storage zhanqiao:maps active{mode:"csgo"} run return 0
scoreboard players set *InCSGOGame InCSGOGame 1
execute unless entity @a[team=red] run return run function zhanqiao:csgo_mode/wait_players
execute unless entity @a[team=blue] run return run function zhanqiao:csgo_mode/wait_players
function zhanqiao:reset
