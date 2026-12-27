scoreboard players add #match zq_state 1
scoreboard players set #phase zq_state 1
scoreboard players set #empty zq_state 0
scoreboard players set *anygame anygame 1
execute as @a[team=spectator] run function zhanqiao:team/mark_view
gamemode spectator @a[team=spectator]
tag @a[team=!spectator] add zq_match
tag @a remove zq_pending
