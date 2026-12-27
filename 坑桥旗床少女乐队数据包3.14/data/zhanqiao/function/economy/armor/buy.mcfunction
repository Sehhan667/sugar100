$function zhanqiao:economy/armor/quote {pool:"$(pool)",max:"$(max)",cost:"$(cost)"}
$execute unless score #repair ec matches 1.. run return run tellraw @s "$(name)耐久已满。"
$execute if score @s ec_cash < #repair ec run return run tellraw @s [{text:"余额不足，购买或补满$(name)需要 ＄",color:"red"},{score:{name:"#repair",objective:"ec"}}]
scoreboard players operation @s ec_cash -= #repair ec
scoreboard players operation @s ec_spent += #repair ec
$scoreboard players operation @s $(pool) = #$(max) ec
$scoreboard players set @s $(display) 100
function zhanqiao:economy/armor/status
$tellraw @s [{text:"$(name)已补满  −＄",color:"green"},{score:{name:"#repair",objective:"ec"}},{text:"   剩余 ＄"},{score:{name:"@s",objective:"ec_cash"}},{text:"   [继续购买]",color:"yellow",click_event:{action:"run_command",command:"/trigger zq_buy"}}]
