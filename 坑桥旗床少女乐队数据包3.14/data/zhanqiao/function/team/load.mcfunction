# #phase  0 大厅 / 1 预加载 / 2 对局 / 3 爆破等待补人
scoreboard objectives add zq_state dummy
scoreboard objectives add zq_seen dummy
scoreboard objectives add zq_mode dummy
scoreboard objectives add zq_infected dummy
scoreboard objectives add zq_leave minecraft.custom:minecraft.leave_game
scoreboard objectives add zq_watch trigger
scoreboard objectives add zq_play trigger
team add spectator "旁观"
team modify spectator color gray
scoreboard players add #clock zq_state 1
