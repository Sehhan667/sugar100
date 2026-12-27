# F 已将枪换到副手，先把另一件物品放回副手，再让主手进入拉弦状态。
item replace entity @s weapon.offhand with air
item replace entity @s weapon.offhand from entity @s weapon.mainhand
execute if score @s ammo matches 1.. if score @s mag < @s fullmag run return run function zhanqiao:shot_mode/gun/start_load
execute store result storage zhanqiao:guns job.id int 1 run scoreboard players get @s zq_weapon
function zhanqiao:shot_mode/gun/restore with storage zhanqiao:guns job
