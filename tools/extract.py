# -*- coding: utf-8 -*-
"""Extract the embedded DEX and ZIP payload from eblannft_v.plugin."""
import base64
import hashlib
import io
import re
import zipfile
from pathlib import Path

SRC = Path(r"C:\Users\user2\Desktop\eblanNFT\eblannft_v.plugin")
OUT = Path(r"C:\Users\user2\Desktop\eblanNFT\extracted")
OUT.mkdir(exist_ok=True)

text = SRC.read_text(encoding="utf-8")

def extract_b64_blob(name):
    m = re.search(r'^%s\s*=\s*"""(.*?)"""' % name, text, re.S | re.M)
    if not m:
        raise SystemExit("blob %s not found" % name)
    raw_b64 = m.group(1).strip()
    data = base64.b64decode(raw_b64)
    return data

dex = extract_b64_blob("_DEX_B64")
(OUT / "classes.dex").write_bytes(dex)
print("classes.dex: %d bytes, sha256=%s, magic=%s" % (len(dex), hashlib.sha256(dex).hexdigest(), dex[:8].hex()))

payload = extract_b64_blob("_PAYLOAD_B64")
(OUT / "payload.zip").write_bytes(payload)
print("payload.zip: %d bytes, sha256=%s" % (len(payload), hashlib.sha256(payload).hexdigest()))

# compare with declared sha
declared = re.search(r'_PAYLOAD_SHA256\s*=\s*"([0-9a-f]{64})"', text).group(1)
print("declared payload sha:", declared, "match:", declared == hashlib.sha256(payload).hexdigest())

# unzip payload
pydir = OUT / "runtime"
if pydir.exists():
    import shutil
    shutil.rmtree(pydir)
pydir.mkdir()
with zipfile.ZipFile(io.BytesIO(payload)) as zf:
    for info in zf.infolist():
        print("  payload entry:", info.filename, info.file_size)
        zf.extract(info, pydir)

# save the python loader itself as a .py copy for grepping convenience
(OUT / "loader_source.py").write_text(text, encoding="utf-8")
print("done")
