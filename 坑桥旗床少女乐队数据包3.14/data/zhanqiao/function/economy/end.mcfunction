function zhanqiao:flight/clear
execute if score #planted ec matches 1 if data storage zhanqiao:maps active.csgo run function zhanqiao:economy/clear_site with storage zhanqiao:maps active.csgo
tag @a remove ec_head
scoreboard players set #buy ec 0
scoreboard players reset @a zq_buy
dialog clear @a[tag=ec_play]
tellraw @a {text:"经济爆破  ·  最终战报    击杀 / 助攻 / 死亡    回合均伤",color:"gold"}
execute as @a if score @s ec_game = #match zq_state run function zhanqiao:economy/summary
tellraw @a {text:"输入 /trigger zq_stats 查询个人统计。",color:"yellow"}
tag @a remove ec_play
tag @a remove ec_cutting
