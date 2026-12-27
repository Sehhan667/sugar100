tellraw @s {text:"最近一场 · 在线参赛者    击杀 / 助攻 / 死亡    回合均伤",color:"gold"}
tag @s add ec_reader
execute as @a if score @s ec_game = #recent ec run function zhanqiao:economy/row
tag @s remove ec_reader
