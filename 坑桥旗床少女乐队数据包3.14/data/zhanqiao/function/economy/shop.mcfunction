execute if score @s zq_buy matches 1 run function zhanqiao:economy/balance
execute if score @s zq_buy matches 1 run return run dialog show @s zhanqiao:shop
execute if score @s zq_buy matches 2 if score @s ec_vest matches 0 run return run function zhanqiao:economy/pay {field:"vest",value:1,price:650,name:"防弹衣"}
execute if score @s zq_buy matches 3 if score @s ec_vest matches 1 run return run function zhanqiao:economy/pay {field:"vest",value:2,price:350,name:"头盔"}
execute if score @s zq_buy matches 4 if entity @s[tag=lingzhu] if score @s ec_kit matches 0 run return run function zhanqiao:economy/pay {field:"kit",value:1,price:400,name:"拆弹器"}
execute if score @s zq_buy matches 5 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:1,price:300,name:"烟雾弹"}
execute if score @s zq_buy matches 6 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:2,price:200,name:"闪光弹"}
execute if score @s zq_buy matches 7 if score @s ec_util matches 0 run return run function zhanqiao:economy/pay {field:"util",value:3,price:300,name:"手雷"}
execute if score @s zq_buy matches 100.. run return run function zhanqiao:economy/order
tellraw @s {text:"已拥有或购买条件不符。头盔需要防弹衣，拆弹器仅防守方可买，每回合限一枚投掷物。",color:"red"}
