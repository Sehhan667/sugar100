team leave @s
execute if score #phase zq_state matches 0 run function zhanqiao:team/ensure
execute if score #phase zq_state matches 0 run return run function zhanqiao:team/notice
function zhanqiao:team/join
