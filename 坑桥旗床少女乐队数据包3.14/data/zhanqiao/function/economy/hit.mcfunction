execute store result score #now ec run data get entity @s Health 100
scoreboard players operation @s ec_hp -= #now ec
execute unless score @s ec_hp matches 1.. run return 0
scoreboard players operation @a[tag=zq_origin,limit=1] ec_dmg += @s ec_hp
execute unless score @s ec_last = @a[tag=zq_origin,limit=1] ec_id run scoreboard players operation @s ec_prev = @s ec_last
scoreboard players operation @s ec_last = @a[tag=zq_origin,limit=1] ec_id
execute unless score #now ec matches 0 run return 0
scoreboard players operation #assist ec = @s ec_prev
execute as @a[tag=ec_play] if score @s ec_id = #assist ec run scoreboard players add @s ec_assists 1
execute if entity @s[tag=ec_head] run scoreboard players add @a[tag=zq_origin] ec_hs 1
scoreboard players operation #pay ec = #reward ec
execute as @a[tag=zq_origin] run function zhanqiao:economy/frag
