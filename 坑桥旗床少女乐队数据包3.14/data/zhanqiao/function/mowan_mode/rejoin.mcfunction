gamemode adventure @s
$spawnpoint @s $(spawn)
$tp @s $(spawn)
execute if score @s zq_infected = #match zq_state run return run function zhanqiao:mowan_mode/join_mowan
execute if entity @a[team=mowan] run function zhanqiao:mowan_mode/join_survivors
