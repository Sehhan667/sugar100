# 操作只在装备、开火和换弹时查询一次，使用本次发装锁定的武器编号。
execute store result storage zhanqiao:guns job.id int 1 run scoreboard players get @s zq_weapon
function zhanqiao:shot_mode/gun/dispatch with storage zhanqiao:guns job
