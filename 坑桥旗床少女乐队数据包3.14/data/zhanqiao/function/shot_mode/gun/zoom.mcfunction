tag @s add zq_aiming
execute unless entity @s[tag=zq_zoom] run attribute @s movement_speed modifier add zhanqiao:scope 0.26 add_value
execute unless entity @s[tag=zq_zoom] run attribute @s sneaking_speed modifier add zhanqiao:scope 0.7 add_value
tag @s add zq_zoom
effect give @s slowness 1 5 true
