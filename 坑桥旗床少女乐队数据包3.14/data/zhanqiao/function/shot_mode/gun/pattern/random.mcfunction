# 水平、垂直独立采样，单位 0.01 度。
$execute store result storage zhanqiao:guns offset.yaw double 0.01 run random value -$(spread)..$(spread)
$execute store result storage zhanqiao:guns offset.pitch double 0.01 run random value -$(spread)..$(spread)
function zhanqiao:shot_mode/gun/offset with storage zhanqiao:guns offset
