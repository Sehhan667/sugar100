execute unless score #eco zq_state matches 1 if score *蓝队 score matches 5.. run return run function zhanqiao:blue_gg
execute if score #eco zq_state matches 1 if score *蓝队 score matches 7.. run return run function zhanqiao:blue_gg
execute unless score #eco zq_state matches 1 if score *红队 score matches 5.. run return run function zhanqiao:red_gg
execute if score #eco zq_state matches 1 if score *红队 score matches 7.. run return run function zhanqiao:red_gg
execute unless entity @a[team=red] run return run function zhanqiao:csgo_mode/wait_players
execute unless entity @a[team=blue] run return run function zhanqiao:csgo_mode/wait_players
function zhanqiao:team/cancel_wait
function zhanqiao:reset
schedule function zhanqiao:wait/wait 1t replace
