# -*- coding: utf-8 -*-
"""Global case-sensitive rename eblanNFT -> OpenEblanNFT in loader and runtime."""
from pathlib import Path

loader = Path(r"C:\Users\user2\Desktop\eblanNFT\build\eblanNFT_clean.plugin")
runtime = Path(r"C:\Users\user2\Desktop\eblanNFT\build\runtime\eblannft_runtime\plugin.py")

for p in (loader, runtime):
    t = p.read_text(encoding="utf-8")
    n = t.count("eblanNFT")
    t = t.replace("eblanNFT", "OpenEblanNFT")
    p.write_text(t, encoding="utf-8")
    print("%s: renamed %d occurrences" % (p.name, n))
    # sanity: no double-prefix artifacts
    assert "OpenOpenEblanNFT" not in t, "double rename!"
    # identifiers like eblannft_* / _EBLANNFT_* must be untouched
    print("  remaining lowercase 'eblannft' refs:", t.count("eblannft"))
