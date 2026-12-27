$execute as @e[tag=blueflag,$(blue_base)] run execute as @a[team=blue,tag=carrying_red_flag,$(blue_base)] run function zhanqiao:bluewin
$execute as @e[tag=redflag,$(red_base)] run execute as @a[team=red,tag=carrying_blue_flag,$(red_base)] run function zhanqiao:redwin
$execute as @a[team=blue,tag=carrying_blue_flag,$(blue_base)] run function zhanqiao:flag_mode/drop_blue_flag
$execute as @a[team=red,tag=carrying_red_flag,$(red_base)] run function zhanqiao:flag_mode/drop_red_flag
