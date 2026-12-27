# 按弹丸命中部位分别预留耐久，混合命中也不跨部位扣除。
execute if score #headshot zq_gun matches 1 run return run function zhanqiao:economy/armor/cover {pool:"ec_helm",wear:"ec_hwear",percent:40}
function zhanqiao:economy/armor/cover {pool:"ec_plate",wear:"ec_wear",percent:50}
