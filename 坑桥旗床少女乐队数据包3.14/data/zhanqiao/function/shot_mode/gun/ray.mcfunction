# 距离单位为 0.1 格
scoreboard players set #d zq_gun 0
scoreboard players operation #marks zq_gun = #quota zq_gun
scoreboard players operation #next zq_gun = #gap zq_gun
execute if score #gap zq_gun matches 45 run scoreboard players set #next zq_gun 27
function zhanqiao:shot_mode/gun/step
