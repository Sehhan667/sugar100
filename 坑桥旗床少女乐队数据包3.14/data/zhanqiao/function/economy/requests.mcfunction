execute as @a[scores={zq_stats=1}] run function zhanqiao:economy/report
execute as @a[scores={zq_stats=2..}] run function zhanqiao:economy/board
scoreboard players reset @a[scores={zq_stats=..-1}] zq_stats
scoreboard players reset @a[scores={zq_stats=1..}] zq_stats
scoreboard players enable @a zq_stats
execute unless score #eco zq_state matches 1 run return 0
execute unless score #phase zq_state matches 2 run return 0
execute unless score #buy ec matches 1.. run return 0
execute as @a[tag=ec_play,tag=!zq_pending,gamemode=!spectator,scores={zq_buy=1..}] at @s run function zhanqiao:economy/shop
scoreboard players reset @a[scores={zq_buy=1..}] zq_buy
scoreboard players reset @a[scores={zq_buy=..-1}] zq_buy
scoreboard players enable @a[tag=ec_play,gamemode=!spectator] zq_buy
