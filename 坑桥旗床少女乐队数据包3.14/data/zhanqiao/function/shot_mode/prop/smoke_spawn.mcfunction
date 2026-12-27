# 落点共用坐标，平移交给客户端。九块略微交叠，人在内部仍能看见相邻的面。
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_concrete_powder"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3.06f,-0.45f,-3.06f],scale:[2.12f,4.45f,2.12f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.09f,-0.45f,-3.06f],scale:[2.18f,5.15f,2.12f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_concrete_powder"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.94f,-0.45f,-3.06f],scale:[2.12f,4.65f,2.12f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3.06f,-0.45f,-1.09f],scale:[2.12f,4.95f,2.18f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_concrete_powder"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.09f,-0.45f,-1.09f],scale:[2.18f,5.7f,2.18f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.94f,-0.45f,-1.09f],scale:[2.12f,5.15f,2.18f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_concrete_powder"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-3.06f,-0.45f,0.94f],scale:[2.12f,4.25f,2.12f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_wool"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.09f,-0.45f,0.94f],scale:[2.18f,4.95f,2.12f]}}
summon block_display ~ ~ ~ {Tags:["smoke_cloud"],block_state:{Name:"minecraft:gray_concrete_powder"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.94f,-0.45f,0.94f],scale:[2.12f,4.45f,2.12f]}}
playsound minecraft:block.fire.extinguish player @a[distance=..32] ~ ~ ~ 0.7 0.65
kill @s
