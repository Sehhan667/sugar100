# 先决定整发偏向，再处理单颗弹丸的原有散布。开镜不影响基础散布。
$scoreboard players set #hip zq_gun $(hip)
execute if score #hip zq_gun matches 1.. unless entity @s[tag=zq_zoom] run return run function zhanqiao:shot_mode/gun/hip with storage zhanqiao:guns active
function zhanqiao:shot_mode/gun/volley with storage zhanqiao:guns active
