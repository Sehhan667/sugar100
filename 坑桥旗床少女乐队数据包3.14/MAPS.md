# 地图管理

选图按钮仍写入 `*map map`。地图配置集中在 [map/registry.mcfunction](data/zhanqiao/function/map/registry.mcfunction)。开局时只查询一次，后续预加载、传送、重生、切点和回合重置都读取同一份配置。对局中修改编号会影响下一次开局。

| 编号 | 地图 | 热点 | 爆破 | 夺旗 | 生化 |
| --- | --- | --- | --- | --- | --- |
| -1 | Bridge | | | 支持 | |
| 0 | Standoff | 支持 | 支持 | 支持 | |
| 1 | Nuketown | 支持 | | | |
| 2 | Dust2 | | 支持 | | |
| 3 | Raid | | 支持 | | |
| 4 | Nuke | | 支持 | | |
| 5 | Summit | 支持 | 支持 | | 支持 |
| 6 | Inferno | | 支持 | | |
| 7 | 琥珀城 AmberMirage | | 支持 | | |

## 随机选图

- 大厅选图墙的「随机地图」和控制面板的「随机地图开关」共用 `/function zhanqiao:map/toggle_random`，默认关闭。用 `/scoreboard players get #random map` 查看，1 为开启，0 为关闭。切换在下一场生效。
- 开启后无需手选。每场从当前模式支持的地图编号中等概率独立抽取一张，可能连续抽到同一张。结果会在开局时公布。两种爆破共用 csgo 池，换边、重置回合或等待补人不会重新抽图。固定场地玩法保持原样。
- 随机结果不覆盖手选编号。关闭开关会恢复上次手选。使用 `/data get storage zhanqiao:maps pools` 可以核对各模式的候选编号。

## 琥珀城

大厅选图墙 (6, 109, 19) 或控制面板的「琥珀城 · 选图」对应 `/function zhanqiao:map/ambermirage`。要固定选中请关闭随机。普通爆破和经济爆破共用下列地点。

| 位置 | 主世界坐标 |
| --- | --- |
| 地图西北底角 | 576 156 544 |
| 地图东南顶角 | 719 190 687 |
| 进攻方（南） | 648 160 669 |
| 防守方（北） | 648 160 560 |
| C4 | 648 160 665 |
| A（红） | 693 160 586 |
| B（蓝） | 601 160 586 |

地图已写入主世界，9 个结构分片来自 `AmberMirage_1.21.11/AmberMirage-NBT.zip`。无需再放置分片。选中时预加载 9 × 9 个区块，对局结束后释放。

## 新增地图

1. 在地图表末尾复制一个相似的登记块，修改 `id` 和 `config.name`。同一编号只登记一次。`map/register` 在加载时自动构建按编号查询的目录和按模式抽取的候选列表。
2. 填入 `chunks`、实际支持的模式及坐标。没有的模式直接省略。多行命令除末行外，每行末尾保留反斜杠。配置值使用双引号的 JSON 写法，便于检查。
3. 在数据包根目录运行 `python tools/check_maps.py` 检查字段、预加载范围和各模式的开局检查。服务器运行时无需 Python。
4. 在无人对局时重载。这个包的 `load` 会重置对局、清理红蓝队背包并把所有玩家送回大厅。用 `/scoreboard players set *map map 8` 选图，加入红队或蓝队，点击模式按钮。要在大厅提供新选项，给新按钮配置同一条计分板命令。

以下是仅支持热点的示例，使用 Standoff 的部分坐标演示写法。实际建图时替换为新地图坐标。

```mcfunction
function zhanqiao:map/register {"id":8,"config":{ \
    "name":"example", "chunks":"320 348 460 447", \
    "hotspot":{ \
        "red":"341 137 363", "blue":"455 137 433", \
        "points":[ \
            {"pos":"380 136 402","dx":15,"dy":3,"dz":7,"beacon":"387 134 405 389 134 407","off":"minecraft:air"}, \
            {"pos":"399 136 439","dx":5,"dy":3,"dz":15,"beacon":"400 147 445 402 147 447","off":"minecraft:andesite_slab"} \
        ], \
        "spawns":[] \
    } \
}}
```

## 字段约定

- `chunks` 使用方块坐标 `x1 z1 x2 z2`，覆盖出生点、目标、信标和地图复原装置。单次矩形最多 256 个区块。离场时释放这个矩形，尽量避免与其他常加载区重叠。
- 可选的 `restore` 指向 `zhanqiao:map/<restore>`。需要触发结构方块或还原障碍时再提供，例如 `standoff`。启用热点建造后，切点也会触发还原。
- `hotspot` 的 `red` 和 `blue` 是入场坐标。非空列表 `points` 按顺序循环，每 2200 tick 切点。一个点的 `pos` 和 `dx/dy/dz` 同时用于判定、计分和显示。`beacon` 填底座两角，`off` 填关闭时的还原方块。`spawns` 是切点随机重生点对，填空列表可保留入场重生点。可选 `"no_build":1` 会像原来的 Summit 一样关闭热点建造开关。
- `csgo` 的 `attack`、`defend` 是攻守出生点，`bomb` 是掉落物起点，`a`、`b` 是两个安包方块。展示实体从方块位置计算。复制现有地图的 `a_color/b_color` 和 `a_glow/b_glow` 配置即可。
- `flag` 的 `red/blue` 是出生点，`red_flag/blue_flag` 是旗帜生成坐标，`red_base/blue_base` 是基地选择器的范围参数。计分、归还、保护共用该范围。可选 `tick` 调用 `zhanqiao:flag_mode/map/<tick>`，例如 Bridge 的虚空处理。
- `mowan.spawn` 是生化集合点。`shot` 可选，用于枪战开启时的击杀区域，`pos` 为起点，`box` 为选择器范围。

## 调试与兼容性

- `/data get storage zhanqiao:maps active` 查看本局编号、模式和配置。结束后该字段移除。
- `/data get storage zhanqiao:maps point` 查看当前热点。`/function zhanqiao:hotspot_mode/spotswitch` 可在热点测试局内立即切点。
- 手动选图时，未选图、编号未注册或地图不支持当前模式时，系统会提示并拒绝开局，保留 `*map map` 的原值。重新选图或更换模式后，再点击开始。
- 保留原模式启动函数和 `map/go/go*` 入口。旧的逐图内部函数 `hotspot_mode/point/<地图>/*`、`csgo_mode/map<编号>tick` 和 `csgo_mode/map/<地图>/*` 已合并。如果存档命令方块曾直接调用这些内部路径，需改用对应的模式入口。
- BattleBox 保留独立的固定地图和倒计时，共用区块加载与释放。其他固定场地玩法仍按原逻辑运行。
