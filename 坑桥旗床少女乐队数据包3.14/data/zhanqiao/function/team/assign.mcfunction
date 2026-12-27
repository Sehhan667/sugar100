# 每分配一个人重新计数，避免一批同时登录的玩家全去同一队。
function zhanqiao:team/count
execute if score #red zq_state < #blue zq_state run return run team join red @s
execute if score #blue zq_state < #red zq_state run return run team join blue @s
execute store result score #coin zq_state run random value 0..1
execute if score #coin zq_state matches 0 run return run team join red @s
team join blue @s
