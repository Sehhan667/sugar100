clear @s paper[custom_data~{zq_fire:1}]
clear @s crossbow[custom_data~{zq_load:1}]
function zhanqiao:shot_mode/ammo
execute as @s unless score @s mainweapon matches 4 run clear @s mace[custom_data={type:"mace"}]
execute as @s unless score @s mainweapon matches 4 run clear @s wind_charge[custom_data={type:"mace"}]
execute if score @s mainweapon matches 4 run give @s[nbt=!{Inventory:[{id:"minecraft:mace",components:{"minecraft:custom_data":{type:"mace"}}}]}] minecraft:mace[unbreakable={},custom_data={type:"mace"},minecraft:enchantments={wind_burst:1,density:9,breach:4 },custom_name=[{"text":"der服糖包包带带带","color":"aqua"}],lore=[{text:"秒切大学是我的世界最好的大学！"}]]
clear @s wind_charge
execute if score @s mainweapon matches 4 run give @s minecraft:wind_charge 12
