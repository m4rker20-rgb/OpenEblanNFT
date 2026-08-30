# -*- coding: utf-8 -*-
"""Assemble the final clean .plugin: embed cleaned payload.zip + classes_clean.dex."""
import base64
import hashlib
import io
import re
import zipfile
from pathlib import Path

ROOT = Path(r"C:\Users\user2\Desktop\eblanNFT")
RUNTIME_DIR = ROOT / "build" / "runtime"
DEX = ROOT / "build" / "classes_clean.dex"
PLUGIN = ROOT / "build" / "OpenEblanNFT.plugin"

# 1) build payload zip (entries keep the eblannft_runtime/ prefix)
buf = io.BytesIO()
with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as zf:
    pkg = "eblannft_runtime"
    for name in sorted(p.name for p in RUNTIME_DIR.joinpath(pkg).iterdir() if p.is_file()):
        zf.write(RUNTIME_DIR / pkg / name, f"{pkg}/{name}")
payload = buf.getvalue()
print("payload.zip: %d bytes, sha256=%s" % (len(payload), hashlib.sha256(payload).hexdigest()))
for info in zipfile.ZipFile(io.BytesIO(payload)).infolist():
    print("  entry:", info.filename, info.file_size)

# 2) read dex
dex = DEX.read_bytes()
print("dex: %d bytes, sha256=%s" % (len(dex), hashlib.sha256(dex).hexdigest()))

# 3) embed into the loader
text = PLUGIN.read_text(encoding="utf-8")

new_dex_b64 = base64.b64encode(dex).decode("ascii")
new_payload_b64 = base64.b64encode(payload).decode("ascii")

text, n1 = re.subn(r'(_DEX_B64 = """).*?(""")', lambda m: m.group(1) + "\n" + new_dex_b64 + "\n" + m.group(2),
                   text, count=1, flags=re.S)
text, n2 = re.subn(r'(_PAYLOAD_B64 = """).*?(""")', lambda m: m.group(1) + "\n" + new_payload_b64 + "\n" + m.group(2),
                   text, count=1, flags=re.S)
declared = hashlib.sha256(payload).hexdigest()
text, n3 = re.subn(r'(_PAYLOAD_SHA256 = )"[0-9a-f]{64}"', r'\1"%s"' % declared, text, count=1)

print("embed: dex=%d payload=%d sha=%d" % (n1, n2, n3))
assert n1 == n2 == n3 == 1, "embed failed"

PLUGIN.write_text(text, encoding="utf-8")
print("final size: %d bytes" % PLUGIN.stat().st_size)

# 4) self-check: decode the blobs back out of the final file and compare
m = re.search(r'_DEX_B64\s*=\s*"""(.*?)"""', text, re.S)
assert base64.b64decode(m.group(1).strip()) == dex, "dex blob mismatch"
m = re.search(r'_PAYLOAD_B64\s*=\s*"""(.*?)"""', text, re.S)
raw = base64.b64decode(m.group(1).strip())
assert hashlib.sha256(raw).hexdigest() == declared, "payload blob mismatch"
m = re.search(r'_PAYLOAD_SHA256\s*=\s*"([0-9a-f]{64})"', text)
assert m.group(1) == declared, "declared sha mismatch"
print("self-check: OK (dex + payload roundtrip, sha match)")
