$execute store success score #success zq_gun run damage @s $(amount) zhanqiao:bullet by @a[tag=zq_origin,limit=1]
execute if score #success zq_gun matches 1 run scoreboard players set #confirm zq_gun 1
execute if score #success zq_gun matches 1 if score #flame zq_gun matches 1 run particle flame ~ ~1 ~ 0.2 0.3 0.2 0.02 6 normal

execute if score #eco zq_state matches 1 if score #success zq_gun matches 1 run function zhanqiao:economy/hit
