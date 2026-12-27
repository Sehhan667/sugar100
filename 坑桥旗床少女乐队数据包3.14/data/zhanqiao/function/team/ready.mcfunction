execute if score #phase zq_state matches 1 if score *InShotGame InShotGame matches 1 run tellraw @a[team=!spectator] {text:"主枪右键射击，自动武器可长按，空仓后继续按住右键拉弦。按 F 可提前换弹，狙击枪潜行开镜。",color:"yellow"}
scoreboard players set #phase zq_state 2
scoreboard players set *anygame anygame 1
tag @a remove zq_pending
execute as @a[team=spectator] at @s run function zhanqiao:team/view
