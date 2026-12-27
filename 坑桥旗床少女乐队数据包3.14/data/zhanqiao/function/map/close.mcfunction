# 中止预加载时不能让上局的延迟函数把玩家重新送进地图。
schedule clear zhanqiao:battlebox/boxreset
schedule clear zhanqiao:battlebox/boxgo
schedule clear zhanqiao:reset
schedule clear zhanqiao:csgo_mode/fuckmojang
schedule clear zhanqiao:wait/wait
execute if data storage zhanqiao:maps point run function zhanqiao:hotspot_mode/off with storage zhanqiao:maps point
data remove storage zhanqiao:maps point
execute if data storage zhanqiao:maps active.loaded run function zhanqiao:map/unload_chunks with storage zhanqiao:maps active
data remove storage zhanqiao:maps active
