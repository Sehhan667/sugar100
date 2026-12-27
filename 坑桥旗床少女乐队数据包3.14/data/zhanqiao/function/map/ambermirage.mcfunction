scoreboard players set *map map 7
tellraw @a {text:"已手选 #7 琥珀城 AmberMirage，支持普通爆破和经济爆破。",color:"gold"}
execute if score #random map matches 1 run tellraw @a {text:"随机地图仍开启。要固定使用琥珀城，请关闭随机地图。",color:"yellow"}
