execute if score #eco zq_state matches 1 run function zhanqiao:economy/end
scoreboard players set #eco zq_state 0
function zhanqiao:team/cancel_wait
execute as @a[tag=zq_view] run function zhanqiao:team/leave_view
scoreboard players set #phase zq_state 0
scoreboard players set *anygame anygame 0
execute as @a[team=mowan] run function zhanqiao:team/ensure
execute as @a[team=survivors] run function zhanqiao:team/ensure
clear @a[tag=zq_match]
tag @a remove zq_match
tag @a remove zq_pending
tag @a remove mowan
tag @a remove lingzhu
tag @a remove installing
tag @a remove carrying_c4
tag @a remove mowan_lucky
tag @a remove death
scoreboard players set @a c4install 0
scoreboard players reset @a timer
effect clear @a
bossbar set time visible false
execute as @a[gamemode=spectator] run spectate
