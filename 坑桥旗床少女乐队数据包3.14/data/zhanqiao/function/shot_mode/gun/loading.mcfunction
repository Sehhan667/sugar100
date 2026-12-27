# 正常长按到时自动回到主枪，恰好松手、原版已上箭时也能完成。
execute if score @s zq_pull >= @s zq_charge run return run function zhanqiao:shot_mode/refill_mag
execute if data entity @s SelectedItem.components."minecraft:charged_projectiles"[0] run return run function zhanqiao:shot_mode/refill_mag
execute if score @s mag matches 0 run return run title @s actionbar [{text:"按住右键装填  ",color:"gold"},{score:{name:"@s",objective:"zq_pull"}},{"text":"/"},{score:{name:"@s",objective:"zq_charge"}}]
title @s actionbar [{text:"按住右键装填 · F 取消  ",color:"gold"},{score:{name:"@s",objective:"zq_pull"}},{"text":"/"},{score:{name:"@s",objective:"zq_charge"}}]
