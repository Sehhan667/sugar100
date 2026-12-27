scoreboard players operation @s zq_epoch = #current zq_epoch
scoreboard players operation #y ec += #lift ec
$execute store result entity @s Motion[0] double $(speed) run scoreboard players get #x ec
$execute store result entity @s Motion[1] double $(speed) run scoreboard players get #y ec
$execute store result entity @s Motion[2] double $(speed) run scoreboard players get #z ec
