# 未注册和模式不兼容分别提示，失败时保留大厅选图。
$execute unless data storage zhanqiao:maps catalog.m$(id) run tellraw @a {text:"地图编号 $(id) 未注册，无法开局。请重新选图。",color:"red"}
$execute unless data storage zhanqiao:maps catalog.m$(id) run return fail
$execute unless data storage zhanqiao:maps catalog.m$(id).$(mode) run tellraw @a [{text:"地图「",color:"red"},{nbt:"catalog.m$(id).name",storage:"zhanqiao:maps",color:"yellow"},{text:"」不支持$(label)模式，已取消开局。请更换地图或模式。"}]
$execute unless data storage zhanqiao:maps catalog.m$(id).$(mode) run return fail
$data modify storage zhanqiao:maps pending set from storage zhanqiao:maps catalog.m$(id)
$data modify storage zhanqiao:maps pending.id set value $(id)
$data modify storage zhanqiao:maps pending.mode set value "$(mode)"
