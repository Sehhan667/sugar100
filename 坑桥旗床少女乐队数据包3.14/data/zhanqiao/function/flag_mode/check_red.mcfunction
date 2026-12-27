$execute unless entity @e[tag=redflag,$(red_base)] run return run function zhanqiao:flag_mode/pickup_enemy_red_flag
playsound minecraft:block.note_block.bell player @s
tellraw @s "你不能把处于基地的我方旗帜带走！"
