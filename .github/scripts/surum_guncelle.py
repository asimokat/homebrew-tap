#!/usr/bin/env python3
"""imzala.net'teki canlı mac sürümünü okur, yeniyse Casks/imzala-masaustu.rb dosyasını günceller.

Özetler latest-mac.json dosyasından alınmaz, indirilen kurulum dosyalarından hesaplanır;
json'daki özetle uyuşmazsa hiçbir şey yazılmaz ve iş hata ile biter.
"""
import hashlib
import json
import re
import sys
import urllib.request
from pathlib import Path

ADRES = "https://imzala.net/indir/masaustu"
CASK = Path(__file__).resolve().parents[2] / "Casks" / "imzala-masaustu.rb"


def ac(url):
    return urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "homebrew-tap-ci"}), timeout=60)


def ozet(url):
    h = hashlib.sha256()
    with ac(url) as r:
        while parca := r.read(1 << 20):
            h.update(parca)
    return h.hexdigest()


def sirala(surum):
    return tuple(int(x) for x in surum.split("."))


def main():
    with ac(f"{ADRES}/latest-mac.json") as r:
        bilgi = json.load(r)
    yeni = bilgi["version"]
    if not re.fullmatch(r"\d+\.\d+\.\d+", yeni):
        sys.exit(f"Beklenmeyen sürüm biçimi: {yeni!r}")
    metin = CASK.read_text(encoding="utf-8")
    eski = re.search(r'^  version "([\d.]+)"$', metin, re.M).group(1)
    if sirala(yeni) <= sirala(eski):
        print(f"Güncel: {eski} (canlı {yeni})")
        return
    ozetler = {}
    for ad, json_adi in (("arm64", "arm64"), ("x64", "x64")):
        ozetler[ad] = ozet(f"{ADRES}/imzala-Masaustu-{yeni}-{ad}.dmg")
        if ozetler[ad] != bilgi[json_adi]["sha256"]:
            sys.exit(f"{ad}: indirilen dosyanın özeti latest-mac.json ile uyuşmuyor")
    metin, a = re.subn(r'^  version "[\d.]+"$', f'  version "{yeni}"', metin, flags=re.M)
    metin, b = re.subn(r'(arm:   )"[0-9a-f]{64}"', rf'\g<1>"{ozetler["arm64"]}"', metin)
    metin, c = re.subn(r'(intel: )"[0-9a-f]{64}"', rf'\g<1>"{ozetler["x64"]}"', metin)
    if (a, b, c) != (1, 1, 1):
        sys.exit(f"Cask beklenen biçimde değil: {(a, b, c)}")
    CASK.write_text(metin, encoding="utf-8", newline="\n")
    print(f"Güncellendi: {eski} -> {yeni}")


if __name__ == "__main__":
    main()
