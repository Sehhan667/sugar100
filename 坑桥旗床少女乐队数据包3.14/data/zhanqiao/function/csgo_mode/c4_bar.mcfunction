# 按 c4install(0..80) 渲染 16 格安装进度条：[|||||||||||||###]
execute if score @s c4install matches 0..4 run function zhanqiao:csgo_mode/c4_bar_set {bar:"################"}
execute if score @s c4install matches 5..9 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|###############"}
execute if score @s c4install matches 10..14 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||##############"}
execute if score @s c4install matches 15..19 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||#############"}
execute if score @s c4install matches 20..24 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||############"}
execute if score @s c4install matches 25..29 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||###########"}
execute if score @s c4install matches 30..34 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||##########"}
execute if score @s c4install matches 35..39 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||||#########"}
execute if score @s c4install matches 40..44 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||||########"}
execute if score @s c4install matches 45..49 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||||||#######"}
execute if score @s c4install matches 50..54 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||||||######"}
execute if score @s c4install matches 55..59 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||||||||#####"}
execute if score @s c4install matches 60..64 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||||||||####"}
execute if score @s c4install matches 65..69 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||||||||||###"}
execute if score @s c4install matches 70..74 run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||||||||||##"}
execute if score @s c4install matches 75..79 run function zhanqiao:csgo_mode/c4_bar_set {bar:"|||||||||||||||#"}
execute if score @s c4install matches 80.. run function zhanqiao:csgo_mode/c4_bar_set {bar:"||||||||||||||||"}
