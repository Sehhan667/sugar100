# 旧调用入口。暂时取消按手持物修改基础速度，保留购买和倒计时的移动锁。
execute if score *InShotGame InShotGame matches 1 unless score #locked zq_state matches 1 run attribute @s movement_speed base reset
