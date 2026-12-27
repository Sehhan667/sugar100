# 在清背包、切模式、预加载和改分数之前执行。
execute unless score #phase zq_state matches 0 run tellraw @a {text:"已有游戏进行中，请先结束当前对局。",color:"yellow"}
execute unless score #phase zq_state matches 0 run return fail
execute as @a[team=!red,team=!blue,team=!spectator] run function zhanqiao:team/ensure
$scoreboard players set #strict zq_state $(strict)
function zhanqiao:team/count
function zhanqiao:team/report
execute if score #red zq_state matches 1.. if score #blue zq_state matches 1.. run return 1
execute unless entity @a[team=!spectator] run tellraw @a {text:"没有参赛玩家。输入 /trigger zq_play 加入。",color:"yellow"}
execute unless entity @a[team=!spectator] run return fail
execute if score #strict zq_state matches 1 run tellraw @a {text:"爆破需要红蓝两队各至少一人。可用 /function zhanqiao:team/random 重新分队。",color:"red"}
execute if score #strict zq_state matches 1 run return fail
tellraw @a {text:"有一队暂时无人，本局仍将开始。",color:"yellow"}
return 1
