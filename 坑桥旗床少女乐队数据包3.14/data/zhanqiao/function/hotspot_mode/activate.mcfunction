# 缓存当前点，后续 tick 不查表。
$data modify storage zhanqiao:maps point set from storage zhanqiao:maps active.hotspot.points[$(index)]
scoreboard players set *hotspotteamblue hotspotteamblue 0
scoreboard players set *hotspotteamred hotspotteamred 0
scoreboard players set *hotspotaddblue hotspotaddblue 0
scoreboard players set *hotspotaddred hotspotaddred 0
scoreboard players set *hotspotswitchtime hotspotswitchtime 0
kill @e[tag=spot_display]
function zhanqiao:hotspot_mode/display with storage zhanqiao:maps point
