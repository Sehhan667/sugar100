# 阵营由 roles 分配，出生点跟随攻守双方。
$spawnpoint @a[tag=mowan] $(attack)
$spawnpoint @a[tag=lingzhu] $(defend)
$tp @a[tag=mowan] $(attack)
$tp @a[tag=lingzhu] $(defend)
$summon zombie $(bomb) {Tags:["c"],NoAI:1b,Silent:1b,PersistenceRequired:true,CustomName:'C4'}
function zhanqiao:csgo_mode/c4_maintain

# 从包点方块的整数坐标推导展示位置，保持原有偏移。
$setblock $(a) air
$setblock $(b) air
$execute positioned $(a) align xyz run summon block_display ~-1.25 ~-0.5 ~-1.25 {Tags:["c4site_display","$(a_glow)"],block_state:{Name:"minecraft:$(a_color)_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3f,1f,3f]},teleport_duration:1}
$execute positioned $(b) align xyz run summon block_display ~-1.25 ~-0.5 ~-1.25 {Tags:["c4site_display","$(b_glow)"],block_state:{Name:"minecraft:$(b_color)_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3f,1f,3f]},teleport_duration:1}
