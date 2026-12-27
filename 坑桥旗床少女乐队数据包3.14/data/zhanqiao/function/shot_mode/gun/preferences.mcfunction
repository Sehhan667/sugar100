# 选枪只更新偏好。已发的两件武器和经济爆破的购买记录都不受影响。
execute as @a[scores={zq_pick_main=1..}] run function zhanqiao:shot_mode/gun/pick {key:"main",target:"mainweapon",side:0}
execute as @a[scores={zq_pick_side=1..}] run function zhanqiao:shot_mode/gun/pick {key:"side",target:"offweapon",side:1}
scoreboard players reset @a[scores={zq_pick_main=..-1}] zq_pick_main
scoreboard players reset @a[scores={zq_pick_side=..-1}] zq_pick_side
scoreboard players enable @a zq_pick_main
scoreboard players enable @a zq_pick_side
