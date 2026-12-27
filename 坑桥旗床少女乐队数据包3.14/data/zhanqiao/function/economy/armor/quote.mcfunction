# 按所选部位的实际损耗比例计价，向上取整。
$scoreboard players operation #repair ec = #$(max) ec
$scoreboard players operation #repair ec -= @s $(pool)
$scoreboard players operation #repair ec *= #$(cost) ec
$scoreboard players operation #repair ec += #$(max) ec
scoreboard players remove #repair ec 1
$scoreboard players operation #repair ec /= #$(max) ec
