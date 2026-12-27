scoreboard players set #locked zq_state 0
scoreboard players reset @a zq_buy
dialog clear @a[tag=ec_play]
execute as @a[tag=ec_play,gamemode=!spectator] at @s run function zhanqiao:economy/equip
title @a title {text:"行动！",color:"green"}
execute as @a at @s run playsound block.amethyst_cluster.break ui @s
