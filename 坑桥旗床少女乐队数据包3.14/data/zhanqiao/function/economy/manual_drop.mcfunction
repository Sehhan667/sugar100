$execute as @a[nbt={UUID:$(owner)},tag=ec_play,tag=!zq_pending,gamemode=!spectator,scores={ec_main=$(id)}] at @s run function zhanqiao:economy/toss {slot:"main",side:0}
$execute as @a[nbt={UUID:$(owner)},tag=ec_play,tag=!zq_pending,gamemode=!spectator,scores={ec_pistol=$(id)}] at @s run function zhanqiao:economy/toss {slot:"pistol",side:1}
