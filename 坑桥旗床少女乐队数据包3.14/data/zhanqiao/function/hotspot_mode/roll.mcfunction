scoreboard players set *hotspotspawnposition hotspotspawnposition 0
$execute if score #spawns map matches 1.. store result score *hotspotspawnposition hotspotspawnposition run random value 0..$(last)
execute store result storage zhanqiao:maps active.hotspot.spawn int 1 run scoreboard players get *hotspotspawnposition hotspotspawnposition
function zhanqiao:hotspot_mode/respawn with storage zhanqiao:maps active.hotspot
