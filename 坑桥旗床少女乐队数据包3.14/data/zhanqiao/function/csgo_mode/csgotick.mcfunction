function zhanqiao:csgo_mode/c4_maintain
execute if score #eco zq_state matches 1 run scoreboard players set #pay ec 300
execute if score #eco zq_state matches 1 as @a[tag=ec_play,scores={killed=1..}] run function zhanqiao:economy/frag
execute if score #eco zq_state matches 1 if score #buy ec matches 1.. run return run function zhanqiao:economy/buy_tick
execute unless score #eco zq_state matches 1 if score *蓝队 score matches 5.. run return run function zhanqiao:blue_gg
execute if score #eco zq_state matches 1 if score *蓝队 score matches 7.. run return run function zhanqiao:blue_gg
execute unless score #eco zq_state matches 1 if score *红队 score matches 5.. run return run function zhanqiao:red_gg
execute if score #eco zq_state matches 1 if score *红队 score matches 7.. run return run function zhanqiao:red_gg
execute as @a[team=!spectator,tag=!zq_pending,scores={deathCount=1..}] at @s run function zhanqiao:csgo_mode/out
execute if score *c4team c4team matches 1 run execute if score *c4time c4time matches 0 run return run function zhanqiao:redwin
execute if score *c4team c4team matches 0 run execute if score *c4time c4time matches 0 run return run function zhanqiao:bluewin
execute if score *c4team c4team matches 0 run execute if score *lefttime lefttime matches ..0 run return run function zhanqiao:redwin
execute if score *c4team c4team matches 1 run execute if score *lefttime lefttime matches ..0 run return run function zhanqiao:bluewin

gamemode spectator @a[tag=zq_pending,gamemode=!spectator]
execute if score #bomb zq_state matches 1 unless entity @a[tag=carrying_c4] unless entity @e[tag=c4] unless entity @e[tag=c] run function zhanqiao:csgo_mode/recover with storage zhanqiao:maps active.csgo
execute as @a[tag=carrying_c4] at @s unless items entity @s hotbar.* stick run give @s stick[item_model=tnt,can_place_on={blocks:"bedrock"},custom_name={text:"c4"}]

execute store result bossbar minecraft:time value run scoreboard players get *c4time c4time
execute as @a run execute if score *lefttime lefttime matches 1.. run bossbar set minecraft:lefttime visible true
execute as @a run execute if score *lefttime lefttime matches ..0 run bossbar set minecraft:lefttime visible false
execute store result bossbar minecraft:lefttime value run scoreboard players get *lefttime lefttime
execute if score *c4time c4time matches ..0 if score *lefttime lefttime matches 1.. run scoreboard players remove *lefttime lefttime 1
execute if score *c4time c4time matches 1.. run scoreboard players reset *lefttime lefttime
execute as @a[tag=carrying_c4] at @s if items entity @s weapon.mainhand stick run title @s actionbar "在基岩上下蹲以安置c4！"
# C4 僵尸维护已移到 c4_maintain，并在本函数最开头调用（购买阶段提前返回前）。

function zhanqiao:csgo_mode/sites with storage zhanqiao:maps active.csgo
