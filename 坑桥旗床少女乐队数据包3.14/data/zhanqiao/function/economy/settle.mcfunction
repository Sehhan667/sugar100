$scoreboard players set #$(win)loss ec 0
$scoreboard players add #$(lose)loss ec 1
$execute if score #$(lose)loss ec matches 6.. run scoreboard players set #$(lose)loss ec 5
scoreboard players set #pay ec 3250
$scoreboard players add @a[tag=ec_play,team=$(win)] ec_wins 1
$execute as @a[tag=ec_play,team=$(win)] run function zhanqiao:economy/credit
scoreboard players set #pay ec 500
$scoreboard players operation #pay ec *= #$(lose)loss ec
scoreboard players add #pay ec 900
$execute if score #planted ec matches 1 if entity @a[tag=mowan,team=$(lose)] run scoreboard players add #pay ec 800
$execute as @a[tag=ec_play,team=$(lose)] run function zhanqiao:economy/credit
tellraw @a [{text:"胜方 ＋3250   败方 ＋",color:"gold"},{score:{name:"#pay",objective:"ec"}}]
execute as @a[tag=ec_play] run function zhanqiao:economy/personal

execute if score *红队 score matches 7.. run function zhanqiao:economy/final_score
execute if score *蓝队 score matches 7.. run function zhanqiao:economy/final_score
