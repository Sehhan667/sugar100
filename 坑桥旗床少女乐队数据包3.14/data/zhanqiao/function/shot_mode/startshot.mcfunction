execute store result score #allow zq_state run function zhanqiao:team/check {strict:0}
execute unless score #allow zq_state matches 1 run return fail

function zhanqiao:team/begin
#debug
execute if score *debug debug matches 1 run tellraw @a "startshot.mcfunction executed"
scoreboard players set *InFlagGame InFlagGame 0
scoreboard players set *InShotGame InShotGame 1
scoreboard players set *InShotGameWin InShotGameWin 1
gamerule immediate_respawn true


clear @a[team=blue]
clear @a[team=red]
#execute as @a[team=blue] run function zhanqiao:give/blue
#execute as @a[team=red] run function zhanqiao:give/red
tellraw @a {"text":"","color":"yellow"}
title @a subtitle {"text":"哪队先口死30个就赢！","color":"yellow"}
title @a title {"text":"跑跑跑射射射！","color":"blue"}
scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0
gamemode survival @a[team=!spectator]
function zhanqiao:reset
