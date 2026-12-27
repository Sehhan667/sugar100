# 预加载完成后才开始判定和计时。
execute unless data storage zhanqiao:maps point run return 0
execute if score *InHotSpotGame InHotSpotGame matches 1 run execute if score *蓝队 score matches 150.. run function zhanqiao:blue_gg
execute if score *InHotSpotGame InHotSpotGame matches 1 run execute if score *红队 score matches 150.. run function zhanqiao:red_gg
execute unless score *InHotSpotGame InHotSpotGame matches 1 run return 0
execute store result bossbar minecraft:hotspotblue value run scoreboard players get *hotspotteamblue hotspotteamblue
bossbar set hotspotblue players @a
execute store result bossbar minecraft:hotspotred value run scoreboard players get *hotspotteamred hotspotteamred
bossbar set hotspotred players @a
scoreboard players add *hotspotswitchtime hotspotswitchtime 1
execute if score *hotspotswitchtime hotspotswitchtime matches 2200.. run function zhanqiao:hotspot_mode/spotswitch
function zhanqiao:hotspot_mode/capture with storage zhanqiao:maps point
function zhanqiao:hotspot_mode/spotdisplay_state
execute if score *debug debug matches 1 run title @a actionbar ["",{"text":"[蓝队进度: ","color":"blue"},{"score":{"name":"*hotspotteamblue","objective":"hotspotteamblue"},"color":"aqua"},{"text":" | CD: ","color":"gray"},{"score":{"name":"*hotspotaddblue","objective":"hotspotaddblue"},"color":"white"},{"text":"]  ","color":"gray"},{"text":"[红队进度: ","color":"red"},{"score":{"name":"*hotspotteamred","objective":"hotspotteamred"},"color":"gold"},{"text":" | CD: ","color":"gray"},{"score":{"name":"*hotspotaddred","objective":"hotspotaddred"},"color":"white"},{"text":"]","color":"gray"}]
