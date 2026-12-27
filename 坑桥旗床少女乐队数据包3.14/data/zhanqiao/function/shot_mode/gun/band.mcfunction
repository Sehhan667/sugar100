# end 和 #d 都以 0.1 格为单位。达到第一段覆盖当前命中距离的伤害区间即停止。
$execute if score #d zq_gun matches ..$(end) run return run function zhanqiao:shot_mode/gun/amount {body:$(body),head:$(head)}
data remove storage zhanqiao:guns bands[0]
execute if data storage zhanqiao:guns bands[0] run function zhanqiao:shot_mode/gun/band with storage zhanqiao:guns bands[0]
