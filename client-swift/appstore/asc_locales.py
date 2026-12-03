"""Texts of every App Store locale (asc-texts-all.json; en-US and fr-FR from asc-texts.json) and, with --shots, the
screenshots of appstore/screenshots/<locale>/ (sets replaced). Usage: asc_locales.py [--shots] [locale...]"""
import hashlib, json, os, sys, time, urllib.request
from asc import call
A = "6842443793"; IOSV = "b8f73502-bbef-4c31-b39f-b0e3f5c6d74d"; INFO = "7eda4dd3-d5ea-40ff-a020-6f98fee3f83d"
PRIV = "https://www.vpnoverdns.com/privacy.html"
URLS = {"supportUrl": "https://www.vpnoverdns.com/support.html", "marketingUrl": "https://www.vpnoverdns.com/ios.html"}

def unwrap(t):
    out = []
    for para in t.split("\n\n"):
        lines = []
        for l in para.split("\n"):
            if l.startswith("•") or not lines: lines.append(l)
            else: lines[-1] += " " + l
        out.append("\n".join(lines))
    return "\n\n".join(out)

T = json.load(open("asc-texts-all.json"))
base = json.load(open("asc-texts.json"))
T["en-US"] = base["en"]; T["fr-FR"] = base["fr"]
args = [a for a in sys.argv[1:] if not a.startswith("--")]
shots = "--shots" in sys.argv
locales = args or sorted(T)

def all_pages(path):
    out = []
    while path:
        st, js = call("GET", path); out += js["data"]; path = js.get("links", {}).get("next")
    return out

vlocs = {x["attributes"]["locale"]: x["id"] for x in all_pages(f"/v1/appStoreVersions/{IOSV}/appStoreVersionLocalizations?limit=200")}
ilocs = {x["attributes"]["locale"]: x["id"] for x in all_pages(f"/v1/appInfos/{INFO}/appInfoLocalizations?limit=200")}
SETS = {"iphone-6.9": ("APP_IPHONE_67", ["1", "5", "2", "3", "4"]), "ipad-13": ("APP_IPAD_PRO_3GEN_129", ["1", "2", "3", "4"])}
failed = []
for loc in locales:
    t = T[loc]
    va = {"description": unwrap(t["description"]), "keywords": t["keywords"], "promotionalText": t["promo"], **URLS}
    ia = {"name": "VPN-over-DNS", "subtitle": t["subtitle"], "privacyPolicyUrl": PRIV}
    if loc in vlocs:
        st, js = call("PATCH", f"/v1/appStoreVersionLocalizations/{vlocs[loc]}", {"data": {"type": "appStoreVersionLocalizations", "id": vlocs[loc], "attributes": va}})
    else:
        st, js = call("POST", "/v1/appStoreVersionLocalizations", {"data": {"type": "appStoreVersionLocalizations", "attributes": {"locale": loc, **va},
            "relationships": {"appStoreVersion": {"data": {"type": "appStoreVersions", "id": IOSV}}}}})
        if st < 300: vlocs[loc] = js["data"]["id"]
    if st >= 300:
        failed.append((loc, "version", st, json.dumps(js)[:200])); continue
    if loc in ilocs:
        st2, js2 = call("PATCH", f"/v1/appInfoLocalizations/{ilocs[loc]}", {"data": {"type": "appInfoLocalizations", "id": ilocs[loc], "attributes": ia}})
    else:
        st2, js2 = call("POST", "/v1/appInfoLocalizations", {"data": {"type": "appInfoLocalizations", "attributes": {"locale": loc, **ia},
            "relationships": {"appInfo": {"data": {"type": "appInfos", "id": INFO}}}}})
    if st2 >= 300: failed.append((loc, "info", st2, json.dumps(js2)[:200]))
    print(loc, "texts", st, st2, flush=True)
    if not shots: continue
    d = f"screenshots/{loc}"
    if not os.path.isdir(d): print(loc, "no screenshots"); continue
    st, ex = call("GET", f"/v1/appStoreVersionLocalizations/{vlocs[loc]}/appScreenshotSets")
    existing = {s["attributes"]["screenshotDisplayType"]: s["id"] for s in ex["data"]}
    for prefix, (dtype, order) in SETS.items():
        sid = existing.get(dtype)
        if sid:
            st, cur = call("GET", f"/v1/appScreenshotSets/{sid}/appScreenshots")
            for c in cur["data"]: call("DELETE", f"/v1/appScreenshots/{c['id']}")
        else:
            st, js = call("POST", "/v1/appScreenshotSets", {"data": {"type": "appScreenshotSets", "attributes": {"screenshotDisplayType": dtype},
                "relationships": {"appStoreVersionLocalization": {"data": {"type": "appStoreVersionLocalizations", "id": vlocs[loc]}}}}})
            if st >= 300: failed.append((loc, dtype, st, json.dumps(js)[:200])); continue
            sid = js["data"]["id"]
        for n in order:
            path = f"{d}/{prefix}-{n}.png"
            if not os.path.exists(path): failed.append((loc, path, "missing", "")); continue
            data = open(path, "rb").read()
            st, js = call("POST", "/v1/appScreenshots", {"data": {"type": "appScreenshots", "attributes": {"fileName": os.path.basename(path), "fileSize": len(data)},
                "relationships": {"appScreenshotSet": {"data": {"type": "appScreenshotSets", "id": sid}}}}})
            if st >= 300: failed.append((loc, path, st, json.dumps(js)[:200])); continue
            shot = js["data"]["id"]
            for op in js["data"]["attributes"]["uploadOperations"]:
                req = urllib.request.Request(op["url"], data=data[op["offset"]:op["offset"] + op["length"]], method=op["method"],
                                             headers={h["name"]: h["value"] for h in op["requestHeaders"]})
                urllib.request.urlopen(req, timeout=120).read()
            st, js = call("PATCH", f"/v1/appScreenshots/{shot}", {"data": {"type": "appScreenshots", "id": shot,
                "attributes": {"uploaded": True, "sourceFileChecksum": hashlib.md5(data).hexdigest()}}})
            if st >= 300: failed.append((loc, path, st, json.dumps(js)[:200]))
    print(loc, "screenshots sent", flush=True)
print("FAILED:", len(failed))
for f in failed: print(" ", f)
