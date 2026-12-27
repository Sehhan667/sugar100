scoreboard objectives add ec dummy
scoreboard objectives add zq_buy trigger
scoreboard objectives add zq_stats trigger
scoreboard objectives add ec_game dummy
scoreboard objectives add ec_half dummy
scoreboard objectives add ec_id dummy
scoreboard objectives add ec_cash dummy
scoreboard objectives add ec_main dummy
scoreboard objectives add ec_pistol dummy
scoreboard objectives add ec_vest dummy
# ec_armor 与 ec_helmet 仅供显示，结算用 ec_plate 和 ec_helm。
scoreboard objectives add ec_plate dummy
scoreboard objectives add ec_armor dummy
scoreboard objectives add ec_wear dummy
scoreboard objectives add ec_helm dummy
scoreboard objectives add ec_helmet dummy
scoreboard objectives add ec_hwear dummy
# 每 0.01 原伤消耗 6 内部单位。防弹衣覆盖 14 点原伤，头盔覆盖 20 点原伤。
scoreboard players set #wearRate ec 6
scoreboard players set #plateMax ec 8400
scoreboard players set #helmMax ec 12000
scoreboard players set #helmCost ec 350
scoreboard players set #vestCost ec 650
scoreboard objectives add ec_kit dummy
scoreboard objectives add ec_util dummy
scoreboard objectives add ec_cut dummy
scoreboard objectives add ec_last dummy
scoreboard objectives add ec_prev dummy
scoreboard objectives add ec_hp dummy
scoreboard objectives add ec_adr dummy
scoreboard objectives add ec_kills dummy
scoreboard objectives add ec_deaths dummy
scoreboard objectives add ec_assists dummy
scoreboard objectives add ec_hs dummy
scoreboard objectives add ec_dmg dummy
scoreboard objectives add ec_plants dummy
scoreboard objectives add ec_defuses dummy
scoreboard objectives add ec_rounds dummy
scoreboard objectives add ec_wins dummy
scoreboard objectives add ec_spent dummy
scoreboard objectives add ec_income dummy
scoreboard objectives add ec_shots dummy
scoreboard objectives add ec_hits dummy
scoreboard objectives add ec_mag0 dummy
scoreboard objectives add ec_mag1 dummy
scoreboard objectives add ec_ammo0 dummy
scoreboard objectives add ec_ammo1 dummy
scoreboard objectives add ec_cd0 dummy
scoreboard objectives add ec_cd1 dummy
scoreboard objectives add ec_cap0 dummy
scoreboard objectives add ec_cap1 dummy
scoreboard objectives add ec_pull0 dummy
scoreboard objectives add ec_pull1 dummy
scoreboard players set #100 ec 100
scoreboard players set #20 ec 20
scoreboard players set #cap ec 16000

scoreboard objectives add zq_fuse dummy
scoreboard objectives add zq_epoch dummy
scoreboard players set #two ec 2
function zhanqiao:flight/clear
scoreboard objectives add zq_vx dummy
scoreboard objectives add zq_vy dummy
scoreboard objectives add zq_vz dummy
