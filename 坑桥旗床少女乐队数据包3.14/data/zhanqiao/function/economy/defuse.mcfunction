tag @a[tag=ec_cutting,scores={ec_cut=..159,ec_kit=0}] remove ec_cutting
tag @a[tag=ec_cutting,scores={ec_cut=..79}] remove ec_cutting
scoreboard players set #pay ec 300
execute as @a[tag=ec_cutting,limit=1] run function zhanqiao:economy/award_cut
tag @a remove ec_cutting
function zhanqiao:csgo_mode/defused
