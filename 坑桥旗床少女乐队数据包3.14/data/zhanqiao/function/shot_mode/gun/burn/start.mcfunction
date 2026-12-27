# 记录当前生命、攻击者、命中弹丸量和当时的击杀奖励。后续换枪不影响灼烧。
execute unless score @s zq_life matches 1.. run scoreboard players add #serial zq_life 1
execute unless score @s zq_life matches 1.. run scoreboard players operation @s zq_life = #serial zq_life
execute unless score @a[tag=zq_origin,limit=1] zq_source matches 1.. run scoreboard players add #serial zq_source 1
execute unless score @a[tag=zq_origin,limit=1] zq_source matches 1.. run scoreboard players operation @a[tag=zq_origin,limit=1] zq_source = #serial zq_source
scoreboard players operation #victim zq_life = @s zq_life
scoreboard players operation #count zq_pellets = @s zq_pellets
execute at @s summon marker run function zhanqiao:shot_mode/gun/burn/init
