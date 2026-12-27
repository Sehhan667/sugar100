$execute unless score @s ec_cash matches $(price).. run return run tellraw @s {text:"余额不足，$(name) 需 ＄$(price)。",color:"red"}
$scoreboard players remove @s ec_cash $(price)
$scoreboard players add @s ec_spent $(price)
$scoreboard players set @s ec_$(field) $(value)
$tellraw @s [{text:"已购入 $(name)  ·  剩余 ＄",color:"green"},{score:{name:"@s",objective:"ec_cash"}},{text:"   [继续购买]",color:"yellow",click_event:{action:"run_command",command:"/trigger zq_buy"}}]
