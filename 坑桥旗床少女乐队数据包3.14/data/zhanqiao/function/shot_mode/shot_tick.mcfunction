# 枪械模式下玩家免疫击退（含枪械、近战与爆炸等伤害造成的击退）。
execute as @a run attribute @s knockback_resistance base set 1
function zhanqiao:shot_mode/bullet_control
execute as @a at @s if items entity @s weapon.mainhand bow[custom_data={type:"sonicbow"}] run tag @e[type=arrow,distance=..2,limit=1] add sonic_bullet
execute as @e[tag=sonic_bullet] at @s run damage @p[gamemode=!spectator,distance=..6] 9
execute as @e[tag=sonic_bullet] at @s run particle sonic_boom ~ ~ ~
execute as @e[tag=sonic_bullet] at @s run playsound entity.warden.sonic_charge player @a
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.mainhand paper[custom_data~{zq_fire:1,slide:1}] if predicate {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{sneak:true}}}} if score @s slidecd matches ..0 run function zhanqiao:shot_mode/slide
clear @a bow[damage=3,custom_data={type:"sonicbow"}]
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.mainhand paper[custom_data~{zq_fire:1,slide:1}] if score @s slidecd matches 0 run tellraw @s {text:"滑铲充能完成！",color:"green"}
execute as @a[gamemode=!spectator] at @s if items entity @s weapon.mainhand paper[custom_data~{zq_fire:1,slide:1}] if score @s slidecd matches 0 run playsound block.shelf.place_item player @s
function zhanqiao:shot_mode/prop/proptick
execute if data storage zhanqiao:maps active.shot run function zhanqiao:map/shot_bounds with storage zhanqiao:maps active.shot
