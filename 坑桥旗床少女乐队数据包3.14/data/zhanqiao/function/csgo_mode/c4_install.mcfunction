#C4安装进度+1，并按进度播放音调越来越高的harp音色（硬编码，80tick完成）
scoreboard players add @s c4install 1
function zhanqiao:csgo_mode/c4_bar
execute if score @s c4install matches 4 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.5
execute if score @s c4install matches 8 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.58
execute if score @s c4install matches 12 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.66
execute if score @s c4install matches 16 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.74
execute if score @s c4install matches 20 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.82
execute if score @s c4install matches 24 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.89
execute if score @s c4install matches 28 run playsound block.note_block.harp player @s ~ ~ ~ 1 0.97
execute if score @s c4install matches 32 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.05
execute if score @s c4install matches 36 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.13
execute if score @s c4install matches 40 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.21
execute if score @s c4install matches 44 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.29
execute if score @s c4install matches 48 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.37
execute if score @s c4install matches 52 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.45
execute if score @s c4install matches 56 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.53
execute if score @s c4install matches 60 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.61
execute if score @s c4install matches 64 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.68
execute if score @s c4install matches 68 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.76
execute if score @s c4install matches 72 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.84
execute if score @s c4install matches 76 run playsound block.note_block.harp player @s ~ ~ ~ 1 1.92
execute if score @s c4install matches 80 run playsound block.note_block.harp player @s ~ ~ ~ 1 2.0
