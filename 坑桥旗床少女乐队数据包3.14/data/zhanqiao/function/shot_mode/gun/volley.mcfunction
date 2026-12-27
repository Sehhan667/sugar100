# 每一颗弹丸都从同一眼位与原始朝向出发，旋转只影响本条命令。
$function zhanqiao:shot_mode/gun/pattern/$(pattern) with storage zhanqiao:guns active
scoreboard players remove #left zq_gun 1
execute if score #left zq_gun matches 1.. run function zhanqiao:shot_mode/gun/volley with storage zhanqiao:guns active
