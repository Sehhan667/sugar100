# 只统计在线队员，包含下一回合候场者，不含假玩家和主动旁观。
execute store result score #red zq_state if entity @a[team=red]
execute store result score #blue zq_state if entity @a[team=blue]
