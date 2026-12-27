# ============================================================
# random_mowan.mcfunction
# 作用:从所有在线玩家中随机抽取【恰好一名】玩家,
#       并让它(以 @s 身份)执行指定函数。
# 说明:sort=random + limit=1 每次只挑一个,保证仅一人被标记。
# ============================================================

# 1) 先清掉上一轮的标记,避免旧幸运儿残留
tag @a remove mowan_lucky

# 2) 随机挑一名玩家打上标记(想排除旁观者可用 @a[gamemode=!spectator,...])
execute as @a[team=!spectator,sort=random,limit=1] run tag @s add mowan_lucky

# 3) 让被选中的这名玩家执行特定函数(把路径改成你要执行的那个)
execute as @a[tag=mowan_lucky] run function zhanqiao:mowan_mode/join_mowan

execute as @a[team=!spectator,tag=!mowan_lucky] run function zhanqiao:mowan_mode/join_survivors

execute if score *InShotGame InShotGame matches 1 as @a[team=survivors] at @s run function zhanqiao:death
