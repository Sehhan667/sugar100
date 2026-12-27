execute if score #eco zq_state matches 1 store result score @s ec_hp run data get entity @s Health 100
execute store result storage zhanqiao:guns hit.amount float 0.01 run scoreboard players get @s zq_damage
function zhanqiao:shot_mode/gun/damage with storage zhanqiao:guns hit
