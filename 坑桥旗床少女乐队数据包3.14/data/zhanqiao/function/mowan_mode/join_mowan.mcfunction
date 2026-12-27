execute if entity @s[team=spectator] run return 0
function zhanqiao:team/remember
scoreboard players operation @s zq_infected = #match zq_state
team join mowan
clear @s
give @s[nbt=!{Inventory:[{id:"minecraft:mace",components:{"minecraft:custom_data":{type:"mace"}}}]}] minecraft:mace[unbreakable={},custom_data={type:"mace"},minecraft:enchantments={density:9,breach:4 },custom_name=[{"text":"没死","color":"aqua"}],lore=[{text:"什么？？重锤返厂了？！"}]]
