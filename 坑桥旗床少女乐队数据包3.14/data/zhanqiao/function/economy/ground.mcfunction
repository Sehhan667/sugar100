# 原版掉落物负责重力和碰撞。永久拾取延迟，交互实体随枪移动。
function zhanqiao:flight/aim
$summon item ~ ~1.2 ~ {Tags:["NoClear","zq_field","zq_ground","zq_new"],Age:-32768s,PickupDelay:32767s,Invulnerable:1b,CustomNameVisible:1b,CustomName:{text:"$(name) · 右键拾取",color:"$(color)"},Item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:$(model)","minecraft:charged_projectiles":[{id:"minecraft:arrow",count:1}],"minecraft:custom_data":{zq_ground:$(id)}}},Passengers:[{id:"minecraft:interaction",Tags:["zq_field","zq_grab"],width:0.8f,height:0.48f,response:1b}]}
scoreboard players set #lift ec 380
execute as @e[tag=zq_new,type=item,limit=1] run function zhanqiao:flight/launch {speed:0.00036}
$scoreboard players set @e[tag=zq_new] zq_weapon $(id)
$scoreboard players operation @e[tag=zq_new] mag = @s ec_mag$(side)
$scoreboard players operation @e[tag=zq_new] ammo = @s ec_ammo$(side)
$scoreboard players operation @e[tag=zq_new] cooldown = @s ec_cd$(side)
execute as @e[tag=zq_new] on passengers run scoreboard players operation @s zq_epoch = #current zq_epoch
tag @e[tag=zq_new] remove zq_new
