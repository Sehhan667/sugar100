function zhanqiao:flight/clear
scoreboard players operation #recent ec = #match zq_state
tag @a remove ec_play
tag @a[team=red] add ec_play
tag @a[team=blue] add ec_play
scoreboard players set #locked zq_state 1
scoreboard players set #buy ec 360
scoreboard players set #planted ec 0
scoreboard players set *lefttime lefttime 2000
bossbar set lefttime max 2000
bossbar set time max 800
bossbar set lefttime visible false
scoreboard players reset @a zq_buy
execute as @a[tag=ec_play] run function zhanqiao:economy/prepare
tellraw @a [{text:"经济爆破  ",color:"gold"},{text:"第 "},{score:{name:"#round",objective:"ec"}},{text:" 局   红 ",color:"red"},{score:{name:"*红队",objective:"score"}},{text:"  -  "},{score:{name:"*蓝队",objective:"score"}},{text:" 蓝",color:"aqua"}]
tellraw @a[tag=ec_play] [{text:"[打开商店]",color:"green",bold:true,click_event:{action:"run_command",command:"/trigger zq_buy"}},{text:"   [本局战报]",color:"yellow",click_event:{action:"run_command",command:"/trigger zq_stats"}},{text:"   重复购买付费枪会再扣款 · Q 丢枪 · 右键捡枪 · 同槽换枪自动抛出旧枪",color:"gray"}]
scoreboard players enable @a[tag=ec_play] zq_buy
