tag @s add zq_field
tag @s add zq_burn
scoreboard players operation @s zq_epoch = #current zq_epoch
scoreboard players operation @s zq_life = #victim zq_life
scoreboard players operation @s zq_source = @a[tag=zq_origin,limit=1] zq_source
scoreboard players operation @s zq_pellets = #count zq_pellets
scoreboard players operation @s ec = #reward ec
scoreboard players set @s zq_pulses 4
scoreboard players operation @s zq_due = #clock zq_state
scoreboard players add @s zq_due 20
