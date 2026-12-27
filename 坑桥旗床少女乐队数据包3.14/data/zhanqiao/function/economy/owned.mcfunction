$execute if score @s ec_main matches 0.. run tellraw @s [{text:"主枪  "},{nbt:"weapons.w$(main).name",storage:"zhanqiao:guns",color:"aqua"}]
$execute if score @s ec_pistol matches 0.. run tellraw @s [{text:"手枪  "},{nbt:"weapons.w$(pistol).name",storage:"zhanqiao:guns",color:"aqua"}]
