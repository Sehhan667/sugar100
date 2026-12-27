"""Local weapon editor. Only the bundled UI can submit a weapon transaction."""
import hashlib
import json
import os
import secrets
import sys
import tempfile
import threading
import time
import traceback
import webbrowser
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import build_guns as guns

BASE = guns.ROOT
WEAPONS = BASE / "weapons"
UI = Path(__file__).resolve().parent / "editor"
ASSETS = {"": ("index.html", "text/html"), "app.js": ("app.js", "text/javascript"),
          "style.css": ("style.css", "text/css")}
RESERVED = {"con", "prn", "aux", "nul"} | {p + str(i) for p in ("com", "lpt") for i in range(1, 10)}


def read_sources():
    return {p.name: p.read_bytes() for p in sorted(WEAPONS.glob("*.json"))}


def version(sources):
    digest = hashlib.sha256()
    for name, raw in sources.items():
        digest.update(name.encode("utf8") + b"\0" + hashlib.sha256(raw).digest())
    return digest.hexdigest()


def inventory():
    sources = read_sources()
    records = []
    for name, raw in sources.items():
        try:
            w = json.loads(raw.decode("utf-8-sig"), object_pairs_hook=guns.unique)
            guns.compile_gun(w)
        except (ValueError, TypeError, OverflowError) as exc:
            raise ValueError(f"{name} — {exc}") from exc
        records.append(dict(file=name, data=w))
    return dict(version=version(sources), entries=sorted(records, key=lambda r: r["data"]["id"]),
                colors=guns.COLORS)


def atomic(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False, suffix=".tmp") as f:
        temp = Path(f.name)
        try:
            f.write(raw)
        except BaseException:
            f.close()
            temp.unlink(missing_ok=True)
            raise
    try:
        os.replace(temp, path)
    finally:
        temp.unlink(missing_ok=True)


def commit(changes):
    # The backups are outside weapons/, so the builder never picks them up.
    originals = {p: p.read_bytes() if p.exists() else None for p in changes}
    if not changes:
        return None
    stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    backup = BASE / "tools" / "backups" / stamp
    for p, old in originals.items():
        if old is not None:
            dest = backup / p.relative_to(BASE.parent)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(old)
    done = []
    try:
        for p, raw in changes.items():
            atomic(p, raw)
            done.append(p)
    except OSError:
        for p in reversed(done):
            if originals[p] is None:
                p.unlink(missing_ok=True)
            else:
                atomic(p, originals[p])
        raise
    return stamp


class DraftError(ValueError):
    def __init__(self, index, message):
        super().__init__(message)
        self.index = index


def save(payload):
    original = read_sources()
    guns.require(payload.get("version") == version(original),
                 "磁盘上的武器已被其他窗口修改。请先复制需要保留的数值，重新载入后再编辑。")
    drafts = payload.get("drafts")
    guns.require(isinstance(drafts, list), "缺少修改列表")
    staged = original.copy()
    used = {name.casefold() for name in staged}
    edits = {}
    for index, record in enumerate(drafts):
        w = record["data"]
        name = record.get("file")
        try:
            guns.compile_gun(w)
            if name is None:
                key = w["key"]
                guns.require(key.casefold() not in RESERVED and len(key) <= 128, "新文件的内部名无效或过长")
                name = key + ".json"
                guns.require(name.casefold() not in used, f"文件 {name} 已存在，请换一个内部名")
                used.add(name.casefold())
            else:
                guns.require(name in original and name not in edits, "原文件不存在或重复提交")
        except (ValueError, TypeError, OverflowError) as exc:
            raise DraftError(index, f"{name or '新武器'} — {exc}") from exc
        edits[name] = staged[name] = (json.dumps(w, ensure_ascii=False, indent=2, allow_nan=False) + "\n").encode("utf8")
    # Validate the entire candidate registry and both menus before writing anything.
    with tempfile.TemporaryDirectory(prefix="zq-guns-") as folder:
        for name, raw in staged.items():
            (Path(folder) / name).write_bytes(raw)
        outputs, count = guns.build(Path(folder), guns.MENU)
    changes = {WEAPONS / name: raw for name, raw in edits.items() if original.get(name) != raw}
    for path, text in outputs.items():
        if not path.exists() or path.read_text(encoding="utf8") != text:
            changes[path] = text.encode("utf8")
    guns.require(read_sources() == original, "保存前检测到外部修改，请重新载入。")
    backup = commit(changes)
    result = inventory()
    result.update(count=count, updated=len(changes), backup=backup,
                  missing=[p.name for p in (guns.MENU, guns.MENU.with_name("offweapon_menu.json")) if p not in outputs])
    return result


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def route(self):
        if self.headers.get("Host") != self.server.host or not self.path.startswith(self.server.prefix):
            self.send_error(404)
            return None
        self.server.last_seen = time.monotonic()
        return self.path[len(self.server.prefix):]

    def reply(self, data, mime="application/json", status=200):
        raw = data if isinstance(data, bytes) else json.dumps(data, ensure_ascii=False, allow_nan=False).encode("utf8")
        self.send_response(status)
        self.send_header("Content-Type", mime + "; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header("Content-Security-Policy", "default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; frame-ancestors 'none'; base-uri 'none'; form-action 'none'")
        self.end_headers()
        self.wfile.write(raw)

    def do_GET(self):
        route = self.route()
        if route is None:
            return
        try:
            if route in ASSETS:
                file, mime = ASSETS[route]
                self.reply((UI / file).read_bytes(), mime)
            elif route == "api/list":
                with self.server.transaction:
                    data = inventory()
                self.reply(data)
            elif route == "api/ping":
                self.reply({"ok": True})
            else:
                self.send_error(404)
        except (OSError, ValueError) as exc:
            self.reply({"error": str(exc)}, status=400)

    def do_POST(self):
        route = self.route()
        if route is None:
            return
        if (route != "api/save" or self.headers.get("Origin") != "http://" + self.server.host
                or self.headers.get_content_type() != "application/json"):
            self.send_error(403)
            return
        try:
            size = int(self.headers.get("Content-Length", "0"))
            guns.require(0 < size <= 4_000_000, "提交内容过大或为空")
            payload = json.loads(self.rfile.read(size), object_pairs_hook=guns.unique)
            guns.require(isinstance(payload, dict), "请求格式不正确")
            with self.server.transaction:
                result = save(payload)
            self.reply(result)
        except DraftError as exc:
            self.reply({"error": str(exc), "draft": exc.index}, status=400)
        except (OSError, ValueError, KeyError, TypeError, AttributeError, OverflowError) as exc:
            self.reply({"error": str(exc)}, status=400)


class LocalServer(ThreadingHTTPServer):
    transaction = threading.Lock()

    def get_request(self):
        conn, addr = super().get_request()
        conn.settimeout(4)
        return conn, addr


def start():
    with LocalServer(("127.0.0.1", 0), Handler) as server:
        server.host = "127.0.0.1:%d" % server.server_port
        server.prefix = "/" + secrets.token_urlsafe(24) + "/"
        url = "http://" + server.host + server.prefix
        server.timeout = 1
        server.last_seen = time.monotonic()
        if "--no-browser" in sys.argv:
            print(url, flush=True)
        elif not webbrowser.open(url):
            raise RuntimeError("未能打开默认浏览器，请检查系统浏览器设置。")
        while time.monotonic() - server.last_seen < 300:
            server.handle_request()


if __name__ == "__main__":
    try:
        start()
    except KeyboardInterrupt:
        pass
    except Exception:
        if sys.stderr is not None:
            raise
        import ctypes
        ctypes.windll.user32.MessageBoxW(0, traceback.format_exc(), "武器编辑器启动失败", 16)
