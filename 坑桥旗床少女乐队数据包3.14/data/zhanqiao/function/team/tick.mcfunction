# leave_game 覆盖同 tick 重连，心跳覆盖首次登录、离线跨局与重启。
execute as @a[scores={zq_leave=1..}] run scoreboard players reset @s zq_seen
execute as @a at @s unless score @s zq_seen = #clock zq_state run function zhanqiao:team/join
scoreboard players add #clock zq_state 1
scoreboard players operation @a zq_seen = #clock zq_state
execute as @a[team=!spectator,scores={zq_watch=1..}] at @s run function zhanqiao:team/watch
execute as @a[team=spectator,scores={zq_play=1..}] at @s run function zhanqiao:team/play
scoreboard players enable @a zq_watch
scoreboard players enable @a zq_play
scoreboard players set @a[scores={zq_watch=1..}] zq_watch 0
scoreboard players set @a[scores={zq_play=1..}] zq_play 0

execute if score #phase zq_state matches 0 run return 0
# 兼容管理员和大厅命令方块直接使用 team join。
execute as @a[team=spectator,tag=!zq_view] at @s run function zhanqiao:team/join
execute as @a[team=!spectator,tag=zq_view] at @s run function zhanqiao:team/join
gamemode spectator @a[team=spectator,gamemode=!spectator]
execute if score #phase zq_state matches 3 if entity @a[team=red] if entity @a[team=blue] run return run function zhanqiao:csgo_mode/next
execute if score #phase zq_state matches 3 run scoreboard players add #empty zq_state 1
execute unless score #phase zq_state matches 3 unless entity @a[team=!spectator] run scoreboard players add #empty zq_state 1
execute unless score #phase zq_state matches 3 if entity @a[team=!spectator] run scoreboard players set #empty zq_state 0
execute if score #empty zq_state matches 1200.. run tellraw @a "等待玩家超时，本局结束。"
execute if score #empty zq_state matches 1200.. run return run function zhanqiao:gunmu_gg
execute if score #phase zq_state matches 2 if score *InFlagGame InFlagGame matches 1 run function zhanqiao:flag_mode/recover
