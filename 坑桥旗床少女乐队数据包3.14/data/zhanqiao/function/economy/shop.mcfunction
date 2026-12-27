execute if score @s zq_buy matches 8 run return run function zhanqiao:economy/sell {slot:"main",side:0}
execute if score @s zq_buy matches 9 run return run function zhanqiao:economy/sell {slot:"pistol",side:1}
execute if score @s zq_buy matches 10 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:5,price:350,name:"手榴弹"}
execute if score @s zq_buy matches 1 run function zhanqiao:economy/balance
execute if score @s zq_buy matches 1 run return run dialog show @s zhanqiao:shop
execute if score @s zq_buy matches 2 run return run function zhanqiao:economy/armor/buy {pool:"ec_plate",display:"ec_armor",max:"plateMax",cost:"vestCost",name:"防弹衣"}
execute if score @s zq_buy matches 3 unless score @s ec_plate matches 1.. unless score @s ec_helm matches 1.. run return run tellraw @s "购买新头盔需要先购买防弹衣。"
execute if score @s zq_buy matches 3 run return run function zhanqiao:economy/armor/buy {pool:"ec_helm",display:"ec_helmet",max:"helmMax",cost:"helmCost",name:"头盔"}
execute if score @s zq_buy matches 4 if entity @s[tag=lingzhu] if score @s ec_kit matches 0 run return run function zhanqiao:economy/pay {field:"kit",value:1,price:400,name:"拆弹器"}
execute if score @s zq_buy matches 5 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:1,price:300,name:"烟雾弹"}
execute if score @s zq_buy matches 6 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:2,price:200,name:"闪光弹"}
execute if score @s zq_buy matches 7 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:3,price:300,name:"小摔炮"}
execute if score @s zq_buy matches 100.. run return run function zhanqiao:economy/order
tellraw @s {text:"已拥有或购买条件不符。头盔需要防弹衣，拆弹器仅防守方可买，每回合限一枚投掷物。",color:"red"}
