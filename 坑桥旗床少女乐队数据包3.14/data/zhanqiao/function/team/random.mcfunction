execute unless score #phase zq_state matches 0 run tellraw @a {text:"请在大厅重新分队。",color:"yellow"}
execute unless score #phase zq_state matches 0 run return fail
team leave @a[team=!spectator]
execute as @a[team=!spectator,sort=random] run function zhanqiao:team/assign
function zhanqiao:team/count
function zhanqiao:team/report
execute as @a[team=!spectator] run function zhanqiao:team/notice
