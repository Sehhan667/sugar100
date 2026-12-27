scoreboard players operation #round ec = *红队 score
scoreboard players operation #round ec += *蓝队 score
scoreboard players add #round ec 1
scoreboard players set #half ec 1
scoreboard players set *c4team c4team 1
execute if score #round ec matches 7.. run scoreboard players set #half ec 2
execute if score #round ec matches 7.. run scoreboard players set *c4team c4team 0
execute if score #round ec matches 7 run tellraw @a {text:"换边  ·  清空装备与连败奖励，双方重新以 ＄800 开局。",color:"aqua"}
execute if score #round ec matches 7 run scoreboard players set #redloss ec 0
execute if score #round ec matches 7 run scoreboard players set #blueloss ec 0
