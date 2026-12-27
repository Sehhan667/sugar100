tellraw @s [{text:"现金 ＄",color:"gold"},{score:{name:"@s",objective:"ec_cash"}},{text:"   防弹衣 ",color:"aqua"},{score:{name:"@s",objective:"ec_armor"}},{text:"%  头盔 ",color:"aqua"},{score:{name:"@s",objective:"ec_helmet"}},{text:"%"},{text:"   拆弹器 "},{score:{name:"@s",objective:"ec_kit"}}]
execute store result storage zhanqiao:guns order.main int 1 run scoreboard players get @s ec_main
execute store result storage zhanqiao:guns order.pistol int 1 run scoreboard players get @s ec_pistol
function zhanqiao:economy/owned with storage zhanqiao:guns order

execute if score @s ec_plate matches 1.. run function zhanqiao:economy/armor/quote {pool:"ec_plate",display:"ec_armor",max:"plateMax",cost:"vestCost",name:"防弹衣"}
execute if score @s ec_plate matches 1.. if score #repair ec matches 1.. run tellraw @s [{text:"补满防弹衣需要 ＄",color:"aqua"},{score:{name:"#repair",objective:"ec"}}]

execute if score @s ec_helm matches 1.. run function zhanqiao:economy/armor/quote {pool:"ec_helm",display:"ec_helmet",max:"helmMax",cost:"helmCost",name:"头盔"}
execute if score @s ec_helm matches 1.. if score #repair ec matches 1.. run tellraw @s [{text:"补满头盔需要 ＄",color:"aqua"},{score:{name:"#repair",objective:"ec"}}]
