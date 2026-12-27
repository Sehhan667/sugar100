execute if entity @s[team=spectator] run return 0
# 生化阵营与红蓝队共用原版队伍，优先还原原队伍。没有历史记录则补位。
execute if entity @s[team=!red,team=!blue,tag=zq_red] run team join red @s
execute if entity @s[team=!red,team=!blue,tag=zq_blue] run team join blue @s
tag @s remove zq_red
tag @s remove zq_blue
execute if entity @s[team=!red,team=!blue] run function zhanqiao:team/assign
