execute unless block ~ ~ ~ obsidian run setblock ~ ~ ~ obsidian
execute positioned ~0.5 ~0.5 ~0.5 as @a[tag=lingzhu,tag=ec_play,gamemode=!spectator,distance=..2.4] if items entity @s weapon.mainhand shears if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{sneak:true}}}} run tag @s add ec_cutting
scoreboard players add @a[tag=ec_cutting] ec_cut 1
execute as @a[tag=ec_cutting,scores={ec_kit=0}] run title @s actionbar [{text:"拆弹 ",color:"aqua"},{score:{name:"@s",objective:"ec_cut"}},{text:" / 160"}]
execute as @a[tag=ec_cutting,scores={ec_kit=1}] run title @s actionbar [{text:"快速拆弹 ",color:"green"},{score:{name:"@s",objective:"ec_cut"}},{text:" / 80"}]
