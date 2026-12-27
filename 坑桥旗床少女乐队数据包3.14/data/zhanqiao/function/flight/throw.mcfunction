advancement revoke @s only zhanqiao:throw_frag
execute unless score *InShotGame InShotGame matches 1 run return 0
execute unless score #phase zq_state matches 2 run return 0
execute if score #locked zq_state matches 1 run return 0
execute if entity @s[gamemode=spectator] run return 0
execute at @s run function zhanqiao:flight/prime
