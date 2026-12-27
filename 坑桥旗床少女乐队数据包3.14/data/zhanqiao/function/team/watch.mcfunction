function zhanqiao:team/remember
team join spectator @s
# 局中退赛回大厅时按大厅默认模式处理，不能把本局的生存模式带回大厅。
execute unless score #phase zq_state matches 0 run tag @s add zq_view
execute if score #phase zq_state matches 0 run return run function zhanqiao:team/notice
function zhanqiao:team/join
