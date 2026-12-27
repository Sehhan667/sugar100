# 一颗中心弹丸，八颗环形弹丸。每颗独立检查掩体、射程和头部。
function zhanqiao:shot_mode/gun/ray
execute rotated ~3.2 ~0 run function zhanqiao:shot_mode/gun/ray
execute rotated ~-3.2 ~0 run function zhanqiao:shot_mode/gun/ray
execute rotated ~0 ~3.2 run function zhanqiao:shot_mode/gun/ray
execute rotated ~0 ~-3.2 run function zhanqiao:shot_mode/gun/ray
execute rotated ~2.3 ~2.3 run function zhanqiao:shot_mode/gun/ray
execute rotated ~-2.3 ~2.3 run function zhanqiao:shot_mode/gun/ray
execute rotated ~2.3 ~-2.3 run function zhanqiao:shot_mode/gun/ray
execute rotated ~-2.3 ~-2.3 run function zhanqiao:shot_mode/gun/ray
