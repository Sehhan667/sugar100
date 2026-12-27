# 入账按余额上限截断，收入只统计实际到账金额。
scoreboard players operation #room ec = #cap ec
scoreboard players operation #room ec -= @s ec_cash
scoreboard players operation #room ec < #pay ec
scoreboard players operation @s ec_cash += #room ec
scoreboard players operation @s ec_income += #room ec
