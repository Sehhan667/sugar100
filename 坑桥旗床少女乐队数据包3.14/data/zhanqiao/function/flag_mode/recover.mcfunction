execute if score #redFlag zq_state matches 1 unless entity @a[tag=carrying_red_flag] unless entity @e[tag=redflag] run function zhanqiao:flag_mode/return_red with storage zhanqiao:maps active.flag
execute if score #blueFlag zq_state matches 1 unless entity @a[tag=carrying_blue_flag] unless entity @e[tag=blueflag] run function zhanqiao:flag_mode/return_blue with storage zhanqiao:maps active.flag
