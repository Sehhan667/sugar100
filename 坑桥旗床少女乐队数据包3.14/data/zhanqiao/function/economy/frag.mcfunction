scoreboard players add @s ec_kills 1
execute if score @s killed matches 1.. run scoreboard players remove @s killed 1
function zhanqiao:economy/credit
tellraw @s [{text:"击杀  ＋＄",color:"gold"},{score:{name:"#room",objective:"ec"}}]
