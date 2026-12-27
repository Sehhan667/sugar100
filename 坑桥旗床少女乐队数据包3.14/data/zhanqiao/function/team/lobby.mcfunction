execute if entity @s[tag=zq_view] run function zhanqiao:team/leave_view
execute unless entity @s[team=spectator] run gamemode adventure @s
execute in minecraft:overworld run spawnpoint @s 14 104 14
execute in minecraft:overworld run tp @s 14 104 14
effect give @s instant_health 1 10 true
