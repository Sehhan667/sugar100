execute unless score @s ec_game = @s ec_game run return run tellraw @s "暂无经济爆破记录。"
function zhanqiao:economy/personal
tellraw @s [{text:"获胜 / 参战  ",color:"yellow"},{score:{name:"@s",objective:"ec_wins"}},{text:" / "},{score:{name:"@s",objective:"ec_rounds"}},{text:"   安包 / 拆弹  "},{score:{name:"@s",objective:"ec_plants"}},{text:" / "},{score:{name:"@s",objective:"ec_defuses"}},{text:"   命中 / 开枪  "},{score:{name:"@s",objective:"ec_hits"}},{text:" / "},{score:{name:"@s",objective:"ec_shots"}}]
tellraw @s [{text:"入账 ＄",color:"gold"},{score:{name:"@s",objective:"ec_income"}},{text:"   消费 ＄"},{score:{name:"@s",objective:"ec_spent"}},{text:"   余额 ＄"},{score:{name:"@s",objective:"ec_cash"}}]

tellraw @s {text:"[查看在线参赛者战绩]",color:"green",click_event:{action:"run_command",command:"/trigger zq_stats set 2"}}
