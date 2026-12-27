execute as @e[type=item,tag=!NoClear] if data entity @s Item.components."minecraft:custom_data".zq_gun run function zhanqiao:economy/loose
execute as @e[type=interaction,tag=zq_grab] at @s if data entity @s interaction run function zhanqiao:economy/grab
scoreboard players remove @e[type=item,tag=zq_ground,scores={cooldown=1..}] cooldown 1
