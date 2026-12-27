scoreboard players operation #prop ec = @s prop
scoreboard players operation @s prop = @s ec_util
scoreboard players remove @s prop 1
function zhanqiao:shot_mode/prop
scoreboard players operation @s prop = #prop ec
