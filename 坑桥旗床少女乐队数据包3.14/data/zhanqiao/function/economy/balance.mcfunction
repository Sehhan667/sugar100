tellraw @s [{text:"现金 ＄",color:"gold"},{score:{name:"@s",objective:"ec_cash"}},{text:"   护甲等级 "},{score:{name:"@s",objective:"ec_vest"}},{text:"   拆弹器 "},{score:{name:"@s",objective:"ec_kit"}}]
execute store result storage zhanqiao:guns order.main int 1 run scoreboard players get @s ec_main
execute store result storage zhanqiao:guns order.pistol int 1 run scoreboard players get @s ec_pistol
function zhanqiao:economy/owned with storage zhanqiao:guns order
