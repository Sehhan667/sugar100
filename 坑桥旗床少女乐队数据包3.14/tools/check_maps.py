"""检查地图表。只读文件，不连接服务器，使用 Python 3 标准库。"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "data/zhanqiao/function"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def unique(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, f"重复字段 {key}")
        result[key] = value
    return result


def read_registry():
    text = (ROOT / "map/registry.mcfunction").read_text(encoding="utf-8")
    maps = {}
    for line in text.replace("\\\n", "").splitlines():
        if not line or line.startswith("#") or line in {
            "data modify storage zhanqiao:maps catalog set value {}",
            "data modify storage zhanqiao:maps pools set value {hotspot:[],csgo:[],flag:[],mowan:[]}",
        }:
            continue
        prefix = "function zhanqiao:map/register "
        require(line.startswith(prefix), f"登记格式不正确，请检查行尾续行符 {line[:80]}")
        entry = json.loads(line[len(prefix):], object_pairs_hook=unique)
        require(isinstance(entry, dict) and set(entry) == {"id", "config"}, "登记项需要 id 和 config")
        number = entry["id"]
        require(type(number) is int and -2147483648 <= number <= 2147483647 and number not in maps, f"地图编号无效或重复 {number}")
        maps[number] = entry["config"]
    return maps


def coords(text, count=3):
    require(isinstance(text, str) and re.fullmatch(r"-?\d+( -?\d+)*", text), f"需要整数坐标 {text!r}")
    values = list(map(int, text.split()))
    require(len(values) == count, f"需要 {count} 个坐标分量 {text!r}")
    return values


def check_map(data):
    require(re.fullmatch(r"[a-z0-9_-]+", data["name"]), "地图名称格式有误")
    modes = {"hotspot", "csgo", "flag", "mowan"}
    require(modes.intersection(data), "没有可用模式")
    require(not set(data) - modes - {"name", "chunks", "restore", "shot"}, "存在未知地图字段")
    x, z, xx, zz = [n // 16 for n in coords(data["chunks"], 4)]
    require((abs(xx - x) + 1) * (abs(zz - z) + 1) <= 256, "单次预加载超过 256 个区块")

    def position(pos):
        px, py, pz = pos
        require(-64 <= py < 320, f"超出主世界高度 {pos}")
        require(min(x, xx) <= px // 16 <= max(x, xx) and min(z, zz) <= pz // 16 <= max(z, zz),
                f"坐标 {pos} 不在预加载范围")

    def teams(pair):
        for team in ("red", "blue"):
            position(coords(pair[team]))

    if "restore" in data:
        require((ROOT / "map" / (data["restore"] + ".mcfunction")).is_file(), "缺少 restore 函数")
    if "hotspot" in data:
        hot = data["hotspot"]
        teams(hot)
        require(isinstance(hot["points"], list) and hot["points"], "需要至少一个热点")
        require(isinstance(hot["spawns"], list), "spawns 必须是列表")
        for pair in hot["spawns"]:
            teams(pair)
        for point in hot["points"]:
            position(coords(point["pos"]))
            for size in ("dx", "dy", "dz"):
                require(type(point[size]) is int and point[size] > 0, f"热点尺寸无效 {size}")
            beacon = coords(point["beacon"], 6)
            position(beacon[:3])
            position(beacon[3:])
            require(re.fullmatch(r"[\w:./-]+", point["off"]), "信标关闭方块格式有误")
    if "csgo" in data:
        csgo = data["csgo"]
        for field in ("attack", "defend", "bomb", "a", "b"):
            position(coords(csgo[field]))
        require(csgo["a"] != csgo["b"], "两个包点重合")
        for key in ("a_color", "b_color", "a_glow", "b_glow"):
            require(re.fullmatch(r"[a-z_]+", csgo[key]), f"包点字段格式有误 {key}")
    if "flag" in data:
        flag = data["flag"]
        teams(flag)
        for team in ("red", "blue"):
            position(coords(flag[team + "_flag"]))
            require(re.fullmatch(r"x=-?[\d.]+,y=-?[\d.]+,z=-?[\d.]+,dx=-?\d+,dy=-?\d+,dz=-?\d+",
                                 flag[team + "_base"]), f"{team} 基地选择器格式有误")
        if "tick" in flag:
            require((ROOT / "flag_mode/map" / (flag["tick"] + ".mcfunction")).is_file(), "缺少夺旗 tick 函数")
    if "mowan" in data:
        position(coords(data["mowan"]["spawn"]))
    if "shot" in data:
        coords(data["shot"]["pos"])
        require(re.fullmatch(r"dx=-?\d+,dy=-?\d+,dz=-?\d+", data["shot"]["box"]), "枪战边界格式有误")


def main():
    maps = read_registry()
    for number, data in maps.items():
        try:
            check_map(data)
        except (TypeError, ValueError, KeyError) as exc:
            raise ValueError(f"地图 {number} 请检查字段 {exc}") from exc
    for entry in ("hotspot", "csgo", "economy", "flag", "mowan"):
        mode = "csgo" if entry == "economy" else entry
        path = "economy/start.mcfunction" if entry == "economy" else f"{mode}_mode/start{mode}.mcfunction"
        start = (ROOT / path).read_text(encoding="utf-8")
        selection = re.search(r'map/select \{mode:"' + mode + r'",label:"[^"]+",strict:([01])\}', start)
        supported = [number for number, data in maps.items() if mode in data]
        require(selection and int(selection[1]) == int(mode == "csgo"), f"{entry} 选图入口或队伍检查参数有误")
        guard = "execute unless score #selected map matches 1 run return fail"
        require(guard in start and "team/begin" in start and selection.end() < start.index(guard) < start.index("team/begin"),
                f"{entry} 必须在开局前拦截无效地图")
        require(supported, f"{mode} 没有可用地图")
        print(f"{entry}  {supported}")
    print(f"已检查 {len(maps)} 张地图")


if __name__ == "__main__":
    try:
        main()
    except ValueError as error:
        raise SystemExit(str(error)) from error
