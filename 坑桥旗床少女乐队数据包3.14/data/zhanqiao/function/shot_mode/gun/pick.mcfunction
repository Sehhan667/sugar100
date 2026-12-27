$scoreboard players remove @s zq_pick_$(key) 1
$data modify storage zhanqiao:guns pref set value {target:"$(target)",side:$(side)}
$execute store result storage zhanqiao:guns pref.id int 1 run scoreboard players get @s zq_pick_$(key)
$scoreboard players reset @s zq_pick_$(key)
function zhanqiao:shot_mode/gun/choose with storage zhanqiao:guns pref
