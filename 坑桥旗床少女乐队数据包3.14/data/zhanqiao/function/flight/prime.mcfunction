function zhanqiao:flight/aim
execute anchored eyes positioned ^ ^ ^0 run summon item ~ ~ ~ {Tags:["NoClear","zq_field","zq_frag","zq_new"],PickupDelay:32767s,Age:-32768s,Invulnerable:1b,Item:{id:"minecraft:slime_ball",count:1,components:{"minecraft:max_stack_size":1,"minecraft:custom_data":{zq_live:1}}}}
data modify entity @e[type=item,tag=zq_new,limit=1] Item.components."minecraft:custom_data".owner set from entity @s UUID
scoreboard players set #lift ec 190
execute as @e[tag=zq_new,type=item,limit=1] run function zhanqiao:flight/launch {speed:0.00088}
scoreboard players set @e[tag=zq_new] zq_fuse 50
tag @e[tag=zq_new] remove zq_new
playsound entity.snowball.throw player @a[distance=..24] ~ ~ ~ 0.8 0.75
