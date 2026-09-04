#debug
execute if score *debug debug matches 1 run tellraw @a "startflag.mcfunction executed"

scoreboard players set *InMowanGame InMowanGame 1
execute if score *shot shot matches 1 run scoreboard players set *InShotGame InShotGame 1
gamerule immediate_respawn false

execute if score *map map matches 1 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 1 run scoreboard players set *map map 5

execute if score *map map matches 2 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 2 run scoreboard players set *map map 5


execute if score *map map matches 3 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 3 run scoreboard players set *map map 5


execute if score *map map matches 4 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 4 run scoreboard players set *map map 5


execute if score *map map matches 5 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 5 run scoreboard players set *map map 5


execute if score *map map matches 6 run tellraw @a "当前选择的地图不支持该模式，已自动更改！"
execute if score *map map matches 6 run scoreboard players set *map map 5


function zhanqiao:csgo_mode/preload

clear @a[team=blue]
clear @a[team=red]


scoreboard players set *红队 score 0
scoreboard players set *蓝队 score 0



