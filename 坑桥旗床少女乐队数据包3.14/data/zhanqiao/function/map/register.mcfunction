# 同一份配置同时供手动查表和随机抽取使用。兼容原有 catalog.m编号 路径。
$data modify storage zhanqiao:maps catalog.m$(id) set value $(config)
$execute if data storage zhanqiao:maps catalog.m$(id).hotspot run data modify storage zhanqiao:maps pools.hotspot append value $(id)
$execute if data storage zhanqiao:maps catalog.m$(id).csgo run data modify storage zhanqiao:maps pools.csgo append value $(id)
$execute if data storage zhanqiao:maps catalog.m$(id).flag run data modify storage zhanqiao:maps pools.flag append value $(id)
$execute if data storage zhanqiao:maps catalog.m$(id).mowan run data modify storage zhanqiao:maps pools.mowan append value $(id)
