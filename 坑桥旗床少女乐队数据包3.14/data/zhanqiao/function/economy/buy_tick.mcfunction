scoreboard players operation #seconds ec = #buy ec
scoreboard players add #seconds ec 19
scoreboard players operation #seconds ec /= #20 ec
execute as @a[tag=ec_play,gamemode=!spectator] run title @s actionbar [{text:"购买 ",color:"aqua"},{score:{name:"#seconds",objective:"ec"}},{text:" 秒   ＄",color:"gold"},{score:{name:"@s",objective:"ec_cash"}},{text:"    /trigger zq_buy",color:"green"}]
scoreboard players remove #buy ec 1
execute if score #buy ec matches 0 run function zhanqiao:economy/go
