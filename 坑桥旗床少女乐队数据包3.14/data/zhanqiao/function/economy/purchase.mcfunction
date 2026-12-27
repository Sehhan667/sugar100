$execute unless score @s ec_cash matches $(price).. run return run tellraw @s {text:"余额不足，$(name) 需 ＄$(price)。",color:"red"}
execute if score #side ec matches 0 run function zhanqiao:economy/toss {slot:"main",side:0}
execute if score #side ec matches 1 run function zhanqiao:economy/toss {slot:"pistol",side:1}
$function zhanqiao:economy/pay {field:"$(field)",value:$(value),price:$(price),name:"$(name)"}
$execute if score #side ec matches 0 run function zhanqiao:economy/deliver {slot:"main",side:0,id:$(value)}
$execute if score #side ec matches 1 run function zhanqiao:economy/deliver {slot:"pistol",side:1,id:$(value)}
function zhanqiao:economy/select
