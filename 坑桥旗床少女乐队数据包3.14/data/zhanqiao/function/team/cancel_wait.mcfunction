schedule clear zhanqiao:wait/wait
schedule clear zhanqiao:wait/2s
schedule clear zhanqiao:wait/3s
schedule clear zhanqiao:wait/4s
schedule clear zhanqiao:wait/5s
scoreboard players set #locked zq_state 0
execute as @a run attribute @s movement_speed base reset
execute as @a run attribute @s jump_strength base reset
