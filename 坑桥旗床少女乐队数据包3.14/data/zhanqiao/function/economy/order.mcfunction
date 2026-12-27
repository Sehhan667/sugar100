scoreboard players operation #order ec = @s zq_buy
scoreboard players remove #order ec 100
execute store result storage zhanqiao:guns order.id int 1 run scoreboard players get #order ec
function zhanqiao:economy/lookup with storage zhanqiao:guns order
