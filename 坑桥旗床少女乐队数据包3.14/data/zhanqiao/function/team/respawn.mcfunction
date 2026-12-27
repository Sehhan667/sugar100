scoreboard players reset @s zq_life
gamemode survival @s
execute if score *InBoxGame InBoxGame matches 1 run bossbar set wooltime players @a
execute if score *InHotSpotGame InHotSpotGame matches 1 unless score *buildinspot buildinspot matches 1 run gamemode adventure @s
execute if score *InHotSpotGame InHotSpotGame matches 1 run function zhanqiao:team/enter with storage zhanqiao:maps active.hotspot.current
execute if score *InFlagGame InFlagGame matches 1 run function zhanqiao:team/enter with storage zhanqiao:maps active.flag
execute if score *InGame InGame matches 1 run function zhanqiao:team/bridge
execute if score *InMLGGame InMLGGame matches 1 run function zhanqiao:team/bridge
execute if score *InBedGame InBedGame matches 1 run function zhanqiao:team/enter {red:"35 105 -24",blue:"34 105 48"}
execute if score *InShotGameWin InShotGameWin matches 1 run function zhanqiao:team/enter {red:"43 100 -32",blue:"25 100 56"}
execute if score *InBoxGame InBoxGame matches 1 run function zhanqiao:team/enter {red:"638 143 83",blue:"551 146 170"}
execute if score *InMowanGame InMowanGame matches 1 run function zhanqiao:mowan_mode/rejoin with storage zhanqiao:maps active.mowan
execute if score *InBoxGame InBoxGame matches 1 run function zhanqiao:battlebox/boxdeath
execute unless score *InBoxGame InBoxGame matches 1 unless entity @s[team=mowan] at @s run function zhanqiao:death
effect give @s instant_health 1 10 true
effect give @s resistance 3 255 true
effect give @s glowing 3 0 true
execute if score #locked zq_state matches 1 run attribute @s movement_speed base set 0
execute if score #locked zq_state matches 1 run attribute @s jump_strength base set 0
