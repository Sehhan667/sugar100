"""Build the gun registry and the companion dialog with Python 3.9+."""
import argparse
import json
import math
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROFILES = ROOT / "data/zhanqiao/function/shot_mode/gun/profiles.mcfunction"
MENU = ROOT.parent / "menu/data/dlmc-control_panel/dialog/mainweapon_menu.json"
MODES = {"auto": "自动", "single": "单发", "burst": "连发"}
COLORS = "black dark_blue dark_green dark_aqua dark_red dark_purple gold gray dark_gray blue green aqua red light_purple yellow white".split()


def require(test, message):
    if not test:
        raise ValueError(message)


def number(value, field, lo, hi, integer=False):
    types = (int,) if integer else (int, float)
    require(type(value) in types and lo <= value <= hi,
            f"{field} 应为 {lo} 至 {hi} 的" + ("整数" if integer else "数值"))
    return value


def cents(value, field):
    value = number(value, field, 0, 10000)
    require(round(value, 2) == value, f"{field} 最多保留两位小数")
    return round(value * 100)


def unique(pairs):
    data = dict(pairs)
    require(len(data) == len(pairs), "存在重复的 JSON 字段")
    return data


def validate(w):
    required = set("id key name category fire_mode interval_ticks magazine reserve quick_charge damage pellets spread_deg pattern sneak hit_effect move_speed model color pitch".split())
    require(isinstance(w, dict), "武器定义必须是对象")
    missing = required - w.keys()
    extra = w.keys() - required - {"burst", "menu_name", "head_multiplier", "price", "kill_reward", "slot", "hip_spread_deg"}
    require(not missing, f"缺少 {sorted(missing)}")
    require(not extra, f"不认识的字段 {sorted(extra)}")
    for field in ("key", "name", "menu_name", "category", "model"):
        v = w.get(field, w["name"])
        require(isinstance(v, str) and v.strip() and not re.search(r'["\\$\x00-\x1f]', v), f"{field} 为空或含有不支持的字符")
    require(re.fullmatch("[a-z0-9_]+", w["key"]), "key 仅支持小写字母、数字和下划线")
    require(re.fullmatch("[a-z0-9_./-]+", w["model"]), "model 需填写 minecraft 命名空间内的模型路径")
    for field, options in [("color", COLORS), ("fire_mode", MODES), ("sneak", ["none","scope","slide"]),
                           ("pattern", ["random","ring"]), ("hit_effect", ["none","flame"])]:
        require(isinstance(w[field], str) and w[field] in options, f"{field} 可选 {', '.join(options)}")
    for key, lo, hi in [("id",0,2147483647), ("interval_ticks",1,12000), ("magazine",1,1000000),
                        ("reserve",0,1000000), ("quick_charge",0,3), ("pellets",1,32)]:
        number(w[key], key, lo, hi, True)
    require(w.get("slot","primary") in ("primary","pistol"), "slot 可选 primary 或 pistol")
    number(w.get("price",2500),"price",0,16000,True)
    number(w.get("kill_reward",300),"kill_reward",0,16000,True)
    require(w["id"] <= 2147483547, "编号加上购买偏移量 100 后超出计分板范围")
    require(w.get("slot") != "pistol" or w["id"] >= 7, "副武器 0 至 6 已预留给原有装备")
    require(w["id"] != 4, "编号 4 留给重锤")
    number(w["pitch"], "pitch", 0.5, 2)
    number(w["move_speed"], "move_speed", -0.1, 1)
    number(w["spread_deg"], "spread_deg", 0, 90)
    cents(w["spread_deg"], "spread_deg")
    extra_spread = number(w.get("hip_spread_deg", 0), "hip_spread_deg", 0, 90)
    cents(extra_spread, "hip_spread_deg")
    require(not extra_spread or w["sneak"] == "scope", "腰射额外散布要求 sneak 为 scope")
    if w["fire_mode"] == "burst":
        b = w.get("burst")
        require(isinstance(b, dict) and set(b) == {"shots", "interval_ticks"}, "连发需填写 burst.shots 和 burst.interval_ticks")
        number(b["shots"], "burst.shots", 2, 100, True)
        number(b["interval_ticks"], "burst.interval_ticks", 1, 12000, True)
    else:
        require("burst" not in w, "只有 burst 模式可以填写 burst 参数")
    require(type(w["damage"]) is list and w["damage"], "至少需要一段伤害")
    multiplier = number(w.get("head_multiplier", 1), "head_multiplier", 0, 100)
    bands = []
    last = 0
    for band in w["damage"]:
        require(isinstance(band, dict) and set(band) in ({"until","body"}, {"until","body","head"}), "每段填写 until、body 和可选的 head")
        end = number(band["until"], "until", 1, 256, True)
        require(end > last, "until 必须严格递增")
        last = end
        body = cents(band["body"], "body")
        require("head" in band or "head_multiplier" in w, "需提供 head 或顶层 head_multiplier")
        head = cents(band["head"], "head") if "head" in band else round(body * multiplier)
        bands.append(dict(end=end*10, body=body, head=head))
    return bands


def compile_gun(w):
    bands = validate(w)
    mode = w["fire_mode"]
    b = w.get("burst", {})
    pellets, spread = w["pellets"], w["spread_deg"]
    pattern = "straight" if not spread else w["pattern"]
    ring = []
    if pattern == "ring":
        if pellets % 2:
            ring.append(dict(yaw=0, pitch=0))
        count = pellets - len(ring)
        require(count, "单弹丸散布请用 random，或把 spread_deg 设为 0")
        # 原 KRM262 的 3.2° 环形散布使用 2.3° 对角偏移，保留相同的量化精度。
        digits = 1 if spread >= 1 and round(spread, 1) == spread else 3
        for i in range(count):
            a = i * math.tau / count
            ring.append(dict(yaw=round(spread*math.cos(a), digits), pitch=round(spread*math.sin(a), digits)))
    return dict(id=w["id"], side=int(w.get("slot")=="pistol"), price=w.get("price",2500),
                reward=w.get("kill_reward",300), type=w["key"], name=w["name"], category=w["category"], mode=mode,
                label=MODES[mode], shots=b.get("shots",1), intra=b.get("interval_ticks",1),
                interval=w["interval_ticks"], mag=w["magazine"], reserve=w["reserve"], quick=w["quick_charge"],
                range=bands[-1]["end"]//10, bands=bands, pellets=pellets, spread=cents(spread,"spread_deg"),
                hip=cents(w.get("hip_spread_deg", 0), "hip_spread_deg"),
                pattern=pattern, ring=ring, scope=int(w["sneak"]=="scope"), slide=int(w["sneak"]=="slide"),
                flame=int(w["hit_effect"]=="flame"), speed=w["move_speed"], model=w["model"],
                color=w["color"], pitch=w["pitch"])


def build(folder, menu):
    profiles, names, keys = {}, {}, set()
    for path in sorted(folder.glob("*.json")):
        try:
            w = json.loads(path.read_text(encoding="utf-8-sig"), object_pairs_hook=unique)
            p = compile_gun(w)
            i = p["id"]
            require(i not in profiles, f"编号 {i} 重复")
            require(p["type"] not in keys, f"key {p['type']} 重复")
            profiles[i] = p
            keys.add(p["type"])
            names[i] = w.get("menu_name", p["name"])
        except ValueError as exc:
            raise ValueError(f"{path.name} — {exc}") from exc
    require(0 in profiles and not profiles[0]["side"], "必须保留编号 0 作为默认主武器")
    require(8 in profiles and profiles[8]["side"] == 1 and profiles[8]["price"] == 0, "需保留编号 8 的免费初始手枪")
    lines = ["# 由 tools/build_guns.py 生成。请编辑 weapons/*.json。",
             "data modify storage zhanqiao:guns weapons set value {}"]
    for i, p in sorted(profiles.items()):
        lines.append(f"data modify storage zhanqiao:guns weapons.w{i} set value " + json.dumps(p, ensure_ascii=False, separators=(",",":")))
    outputs = {PROFILES: "\n".join(lines)+"\n"}
    # 商店只发出请求。服务端始终按注册表核验编号、价格和槽位。
    def button(label, code, tip):
        return dict(label=label,tooltip=tip,width=148,action={"type":"minecraft:run_command","command":f"trigger zq_buy set {code}"})
    actions = []
    for i, p in sorted(profiles.items(), key=lambda e:(-e[1]["side"],e[1]["price"],e[0])):
        slot = "副" if p["side"] else "主"
        tip = f'{p["category"]} · {p["label"]} · {p["mag"]}/{p["reserve"]} 发 · {p["range"]} 格 · 击杀 +＄{p["reward"]}'
        if p["flame"]:
            tip += f' · 龙息 {p["pellets"]} 颗，每颗命中每秒追加 0.5 点，持续 4 秒'
        actions.append(button(f'{slot}  {names[i]}  ＄{p["price"]}',100+i,tip))
    for code,label,tip in [(2,"防弹衣 / 补甲","新购 ＄650 · 身体减伤 50% · 覆盖 14 点原伤 · 按损耗修复"),(3,"头盔 / 修复","新购 ＄350 需防弹衣 · 头部减伤 60% · 覆盖 20 点原伤 · 按损耗修复"),
                           (4,"拆弹器  ＄400","防守方专用，拆弹从 8 秒缩短为 4 秒"),
                           (5,"烟雾弹  ＄300","阻挡视线"),(6,"闪光弹  ＄200","近距离致盲"),(7,"小摔炮  ＄300","碰撞即爆"),
                           (10,"手榴弹  ＄350","2.5 秒引信，落地弹跳"),
                           (8,"回收主枪","以标价的一半出售当前主枪"),(9,"回收手枪","以标价的一半出售当前手枪")]:
        actions.append(button(label,code,tip))
    shop=dict(type="minecraft:multi_action",title="经济爆破  ·  军械库",columns=3,pause=False,after_action="close",
              body=[dict(type="minecraft:plain_message",width=440,contents="悬停查看参数  ·  同槽换购抛出旧枪，右键拾取  ·  每轮限一枚投掷物")],
              actions=actions,exit_action={"label":"关闭"})
    outputs[ROOT / "data/zhanqiao/dialog/shop.json"] = json.dumps(shop,ensure_ascii=False,indent=2)+"\n"
    # 两套菜单只更新下次发装的偏好。trigger 用编号 + 1，让 0 可以表示没有请求。
    for side, path, objective, trigger in [
        (0, menu, "mainweapon", "zq_pick_main"),
        (1, menu.with_name("offweapon_menu.json"), "offweapon", "zq_pick_side"),
    ]:
        if not path.exists():
            continue
        dialog = json.loads(path.read_text(encoding="utf-8-sig"))
        labels = {i: names[i] for i, p in profiles.items() if p["side"] == side}
        prefix = f"scoreboard players set @s {objective} "
        request = f"trigger {trigger} set "
        extra = []
        for button in dialog["actions"]:
            command = button.get("action", {}).get("command", "")
            if command.startswith(prefix):
                i = int(command[len(prefix):])
            elif command.startswith(request):
                i = int(command[len(request):]) - 1
            else:
                extra.append(button)
                continue
            if (side and 0 <= i <= 6) or (not side and i == 4):
                labels[i] = button["label"]
        dialog["actions"] = [{"label": label, "action": {"type":"minecraft:run_command","command":request+str(i+1)}}
                             for i, label in sorted(labels.items())] + extra
        outputs[path] = json.dumps(dialog, ensure_ascii=False, indent=2)+"\n"
    return outputs, len(profiles)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true", help="仅校验定义及生成文件")
    args = parser.parse_args()
    outputs, count = build(ROOT / "weapons", MENU)
    if MENU not in outputs:
        print("未找到配套菜单包，仅处理主数据包。")
    stale = [p for p, text in outputs.items() if not p.exists() or p.read_text(encoding="utf8") != text]
    if args.check:
        require(not stale, "请重新生成 " + ", ".join(p.name for p in stale))
    for path in stale:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(outputs[path], encoding="utf8")
    print(f"已校验 {count} 把枪，更新 {len(stale)} 个文件。")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError) as exc:
        sys.exit(str(exc))
