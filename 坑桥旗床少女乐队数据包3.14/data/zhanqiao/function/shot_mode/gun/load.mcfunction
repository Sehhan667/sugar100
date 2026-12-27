function zhanqiao:shot_mode/gun/profiles
scoreboard objectives add zq_gun dummy
scoreboard objectives add zq_weapon dummy
scoreboard objectives add zq_pull dummy
scoreboard objectives add zq_charge dummy
scoreboard objectives add zq_damage dummy
scoreboard players set #ten zq_gun 10
scoreboard objectives add zq_burst dummy
scoreboard players set #five zq_gun 5

scoreboard objectives add zq_main dummy
scoreboard objectives add zq_pistol dummy
scoreboard objectives add zq_pick_main trigger
scoreboard objectives add zq_pick_side trigger

# 龙息按每发、每名目标合并弹丸。寿命编号仅在本次存活期间有效。
scoreboard objectives add zq_pellets dummy
scoreboard objectives add zq_life dummy
scoreboard objectives add zq_source dummy
scoreboard objectives add zq_due dummy
scoreboard objectives add zq_pulses dummy
