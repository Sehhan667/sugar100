$execute unless score @s ec_$(slot) matches 0.. run return run tellraw @s "该槽位没有枪械。"
$execute store result storage zhanqiao:guns sale.id int 1 run scoreboard players get @s ec_$(slot)
function zhanqiao:economy/quote with storage zhanqiao:guns sale
execute unless score #pay ec matches 1.. run return run tellraw @s "免费装备不能回收。"
scoreboard players operation #total ec = @s ec_cash
scoreboard players operation #total ec += #pay ec
execute if score #total ec > #cap ec run return run tellraw @s "回收后将超出现金上限，请先消费。"
$function zhanqiao:economy/detach {slot:"$(slot)",side:$(side)}
function zhanqiao:economy/credit
tellraw @s [{text:"已回收  ＋＄",color:"green"},{score:{name:"#room",objective:"ec"}},{text:"   [继续购买]",color:"yellow",click_event:{action:"run_command",command:"/trigger zq_buy"}}]
