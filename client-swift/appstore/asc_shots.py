import hashlib, os, time, urllib.request
from asc import call
IOSV="b8f73502-bbef-4c31-b39f-b0e3f5c6d74d"
st,l=call("GET",f"/v1/appStoreVersions/{IOSV}/appStoreVersionLocalizations")
locs={x["attributes"]["locale"]:x["id"] for x in l["data"]}
SETS={"iphone-6.9":("APP_IPHONE_67",["1","5","2","3","4"]),"ipad-13":("APP_IPAD_PRO_3GEN_129",["1","2","3","4"])}
for lang,locale in (("en","en-US"),("fr","fr-FR")):
    loc=locs[locale]
    st,ex=call("GET",f"/v1/appStoreVersionLocalizations/{loc}/appScreenshotSets")
    existing={s["attributes"]["screenshotDisplayType"]:s["id"] for s in ex["data"]}
    for prefix,(dtype,order) in SETS.items():
        sid=existing.get(dtype)
        if not sid:
            st,js=call("POST","/v1/appScreenshotSets",{"data":{"type":"appScreenshotSets","attributes":{"screenshotDisplayType":dtype},
                "relationships":{"appStoreVersionLocalization":{"data":{"type":"appStoreVersionLocalizations","id":loc}}}}})
            if st>=300: print(locale,dtype,st,js); continue
            sid=js["data"]["id"]
        else:
            st,cur=call("GET",f"/v1/appScreenshotSets/{sid}/appScreenshots")
            for c in cur["data"]: call("DELETE",f"/v1/appScreenshots/{c['id']}")
        for n in order:
            path=f"screenshots/{lang}/{prefix}-{n}.png"; data=open(path,"rb").read()
            st,js=call("POST","/v1/appScreenshots",{"data":{"type":"appScreenshots","attributes":{"fileName":os.path.basename(path),"fileSize":len(data)},
                "relationships":{"appScreenshotSet":{"data":{"type":"appScreenshotSets","id":sid}}}}})
            if st>=300: print(path,st,js); continue
            shot=js["data"]["id"]
            for op in js["data"]["attributes"]["uploadOperations"]:
                chunk=data[op["offset"]:op["offset"]+op["length"]]
                req=urllib.request.Request(op["url"],data=chunk,method=op["method"],headers={h["name"]:h["value"] for h in op["requestHeaders"]})
                urllib.request.urlopen(req,timeout=120).read()
            st,js=call("PATCH",f"/v1/appScreenshots/{shot}",{"data":{"type":"appScreenshots","id":shot,"attributes":{"uploaded":True,"sourceFileChecksum":hashlib.md5(data).hexdigest()}}})
            print(locale,dtype,path,st)
time.sleep(20)
for locale,loc in locs.items():
    st,ex=call("GET",f"/v1/appStoreVersionLocalizations/{loc}/appScreenshotSets")
    for s in ex["data"]:
        st,cur=call("GET",f"/v1/appScreenshotSets/{s['id']}/appScreenshots")
        print(locale,s["attributes"]["screenshotDisplayType"],[c["attributes"]["assetDeliveryState"]["state"] for c in cur["data"]])
