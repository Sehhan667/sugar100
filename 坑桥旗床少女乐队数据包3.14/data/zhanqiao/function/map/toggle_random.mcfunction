# 大厅与控制面板共用。切换只影响下一场，保留手选地图和当前回合。
execute if score #random map matches 1 run return run function zhanqiao:map/random_off
scoreboard players set #random map 1
tellraw @a {text:"随机地图已开启。下次开局将从当前模式支持的地图中抽取一张，爆破全场使用同一张地图。",color:"green"}
