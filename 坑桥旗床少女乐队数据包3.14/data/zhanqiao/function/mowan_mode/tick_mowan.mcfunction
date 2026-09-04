execute if score *mowanwait mowanwait matches 1.. run scoreboard players remove *mowanwait mowanwait 1

execute as @a[team=survivors,scores={deathCount=1..}] run function zhanqiao:mowan_mode/join_mowan
scoreboard players set @a[team=mowan,scores={deathCount=1..}] deathCount 0





#----------内置cd回复----------#
execute if score *mowaningamecd mowaningamecd matches 0 run give @a[team=survivors] wind_charge 1

execute as @a at @s run scoreboard players add @s healthcd 1
execute as @a if score @s mowan_damage_taken matches 1.. run scoreboard players set @s healthcd 0
execute as @a if score @s mowan_damage_taken matches 1.. run scoreboard players set @s mowan_damage_taken 0
execute as @a at @s if score @s healthcd matches 100.. run effect give @s regeneration 1 1 true






scoreboard players remove *mowaningamecd mowaningamecd 1
execute if score *mowaningamecd mowaningamecd matches ..0 run scoreboard players set *mowaningamecd mowaningamecd 400
