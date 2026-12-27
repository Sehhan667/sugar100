tag @s add zq_thrown
execute unless entity @s[nbt={Item:{components:{"minecraft:custom_data":{type:"smoke"}}}}] unless entity @s[nbt={Item:{components:{"minecraft:custom_data":{type:"fla5hbang"}}}}] unless entity @s[nbt={Item:{components:{"minecraft:custom_data":{type:"gernade"}}}}] unless entity @s[nbt={Item:{components:{"minecraft:custom_data":{type:"fire"}}}}] run return 0
execute store result entity @s Motion[0] double 0.00128 run data get entity @s Motion[0] 1000
execute store result entity @s Motion[1] double 0.00115 run data get entity @s Motion[1] 1000
execute store result entity @s Motion[2] double 0.00128 run data get entity @s Motion[2] 1000
