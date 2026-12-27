scoreboard players reset @s zq_life
gamemode spectator @s
spectate
# 优先从存活的队友处开始旁观，没有队友时飞到其他参赛者处。
execute if entity @s[team=red] if entity @a[team=red,gamemode=!spectator] run return run tp @s @r[team=red,gamemode=!spectator]
execute if entity @s[team=blue] if entity @a[team=blue,gamemode=!spectator] run return run tp @s @r[team=blue,gamemode=!spectator]
execute if entity @a[team=!spectator,gamemode=!spectator] run tp @s @r[team=!spectator,gamemode=!spectator]
