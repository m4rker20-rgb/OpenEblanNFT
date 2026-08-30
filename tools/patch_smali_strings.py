# -*- coding: utf-8 -*-
"""Purge remaining API path/key strings from SyncClient smali classes."""
import re
from pathlib import Path

base = Path(r"C:\Users\user2\Desktop\eblanNFT\extracted\smali_out\com\eblannft\core")
targets = [base / "SyncClient.smali", base / "SyncClient$5.smali", base / "SyncClient$6.smali"]

for p in targets:
    if not p.exists():
        print("skip (missing):", p.name)
        continue
    t = p.read_text(encoding="utf-8")
    orig = t
    # neutralize default key field
    t = re.sub(r'(\.field static final DEFAULT_KEY:Ljava/lang/String; = )"[^"]*"',
               r'\1""', t)
    # neutralize any const-string containing /api/v1/ or the plugin key or the server IP
    def _neutral(m):
        s = m.group(2)
        if "/api/v1/" in s or "6ef78976" in s or "128.140.65.15" in s or "X-Plugin-Key" in s:
            return m.group(1) + '""'
        return m.group(0)
    t = re.sub(r'(const-string [vp]\d+, )("[^"]*")', _neutral, t)
    if t != orig:
        p.write_text(t, encoding="utf-8")
        print("patched:", p.name)
    else:
        print("no change:", p.name)
