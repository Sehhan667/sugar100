function zhanqiao:team/cancel_wait
scoreboard players set #phase zq_state 3
scoreboard players set #empty zq_state 0
scoreboard players set *c4time c4time -1
bossbar set time visible false
bossbar set lefttime visible false
gamemode spectator @a
tellraw @a {text:"红蓝两队到齐后继续爆破。等待 60 秒后仍缺人将返回大厅。",color:"yellow"}
