# 保持当前信标点亮，地图还原后也能恢复。
$fill $(beacon) minecraft:iron_block

$execute if score *hotspotteamblue hotspotteamblue matches ..199 positioned $(pos) unless entity @a[gamemode=!spectator,team=red,dx=$(dx),dy=$(dy),dz=$(dz)] as @a[gamemode=!spectator,team=blue,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players add *hotspotteamblue hotspotteamblue 1
$execute if score *hotspotteamred hotspotteamred matches 1.. positioned $(pos) unless entity @a[gamemode=!spectator,team=red,dx=$(dx),dy=$(dy),dz=$(dz)] as @a[gamemode=!spectator,team=blue,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players remove *hotspotteamred hotspotteamred 1
$execute if score *hotspotteamred hotspotteamred matches ..199 positioned $(pos) unless entity @a[gamemode=!spectator,team=blue,dx=$(dx),dy=$(dy),dz=$(dz)] as @a[gamemode=!spectator,team=red,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players add *hotspotteamred hotspotteamred 1
$execute if score *hotspotteamblue hotspotteamblue matches 1.. positioned $(pos) unless entity @a[gamemode=!spectator,team=blue,dx=$(dx),dy=$(dy),dz=$(dz)] as @a[gamemode=!spectator,team=red,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players remove *hotspotteamblue hotspotteamblue 1

execute if score *hotspotteamred hotspotteamred matches 199.. if score *hotspotteamblue hotspotteamblue matches 0 run scoreboard players add *hotspotaddred hotspotaddred 1
execute if score *hotspotteamblue hotspotteamblue matches 199.. if score *hotspotteamred hotspotteamred matches 0 run scoreboard players add *hotspotaddblue hotspotaddblue 1
$execute if score *hotspotaddblue hotspotaddblue matches 20.. positioned $(pos) unless entity @a[gamemode=!spectator,team=red,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players add *蓝队 score 1
execute if score *hotspotaddblue hotspotaddblue matches 20.. run scoreboard players set *hotspotaddblue hotspotaddblue 0
$execute if score *hotspotaddred hotspotaddred matches 20.. positioned $(pos) unless entity @a[gamemode=!spectator,team=blue,dx=$(dx),dy=$(dy),dz=$(dz)] run scoreboard players add *红队 score 1
execute if score *hotspotaddred hotspotaddred matches 20.. run scoreboard players set *hotspotaddred hotspotaddred 0
