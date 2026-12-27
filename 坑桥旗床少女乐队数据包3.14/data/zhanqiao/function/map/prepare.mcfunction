gamemode spectator @a
execute if data storage zhanqiao:maps active.chunks run function zhanqiao:map/load_chunks with storage zhanqiao:maps active
title @a title "正在预加载地图..."
title @a subtitle "请稍后，为了等会服务器不会飞起来，这是必须的"
