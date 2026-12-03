import json
from asc import call
A="6842443793"; IOSV="b8f73502-bbef-4c31-b39f-b0e3f5c6d74d"; ENLOC="ec8bf577-1fb7-4421-822f-a5bbc11f65fe"
INFO="7eda4dd3-d5ea-40ff-a020-6f98fee3f83d"; INFOEN="9627853c-6c1e-4a4a-b02d-eb2a5a7cc68f"
T=json.load(open("asc-texts.json"))
def unwrap(t):
    out=[]
    for para in t.split("\n\n"):
        lines=[]
        for l in para.split("\n"):
            if l.startswith("•") or not lines: lines.append(l)
            else: lines[-1]+=" "+l
        out.append("\n".join(lines))
    return "\n\n".join(out)
def ok(tag, r):
    st,js=r
    print(tag, st, "" if st<300 else json.dumps(js)[:400])
URLS={"supportUrl":"https://www.vpnoverdns.com/support.html","marketingUrl":"https://www.vpnoverdns.com/ios.html"}
ok("version", call("PATCH",f"/v1/appStoreVersions/{IOSV}",{"data":{"type":"appStoreVersions","id":IOSV,"attributes":{"versionString":"3.1.0","copyright":"2012-2026 Alexandre Fenyo"}}}))
def vloc(l): t=T[l]; return {"description":unwrap(t["description"]),"keywords":t["keywords"],"promotionalText":t["promo"],**URLS}
ok("loc en", call("PATCH",f"/v1/appStoreVersionLocalizations/{ENLOC}",{"data":{"type":"appStoreVersionLocalizations","id":ENLOC,"attributes":vloc("en")}}))
ok("loc fr", call("POST","/v1/appStoreVersionLocalizations",{"data":{"type":"appStoreVersionLocalizations","attributes":{"locale":"fr-FR",**vloc("fr")},
   "relationships":{"appStoreVersion":{"data":{"type":"appStoreVersions","id":IOSV}}}}}))
PRIV="https://www.vpnoverdns.com/privacy.html"
ok("info en", call("PATCH",f"/v1/appInfoLocalizations/{INFOEN}",{"data":{"type":"appInfoLocalizations","id":INFOEN,"attributes":{"subtitle":T["en"]["subtitle"],"privacyPolicyUrl":PRIV}}}))
ok("info fr", call("POST","/v1/appInfoLocalizations",{"data":{"type":"appInfoLocalizations","attributes":{"locale":"fr-FR","name":"VPN-over-DNS","subtitle":T["fr"]["subtitle"],"privacyPolicyUrl":PRIV},
   "relationships":{"appInfo":{"data":{"type":"appInfos","id":INFO}}}}}))
ok("categories", call("PATCH",f"/v1/appInfos/{INFO}",{"data":{"type":"appInfos","id":INFO,"relationships":{
   "primaryCategory":{"data":{"type":"appCategories","id":"UTILITIES"}},"secondaryCategory":{"data":{"type":"appCategories","id":"DEVELOPER_TOOLS"}}}}}))
ok("content rights", call("PATCH",f"/v1/apps/{A}",{"data":{"type":"apps","id":A,"attributes":{"contentRightsDeclaration":"DOES_NOT_USE_THIRD_PARTY_CONTENT"}}}))
st,ar=call("GET",f"/v1/appInfos/{INFO}/ageRatingDeclaration")
print("age rating current", st)
if st==200:
    rid=ar["data"]["id"]; attrs={}
    for k,v in ar["data"]["attributes"].items():
        if k in ("kidsAgeBand","ageRatingOverride","ageRatingOverrideV2","koreaAgeRatingOverride","developerAgeRatingInfoUrl"): continue
        if isinstance(v,bool) or v is None and k.startswith(("is","unrestricted","lootBox","gambling","advertising","messaging","userGenerated","healthOrWellness","parentalControls","ageAssurance")):
            attrs[k]=False
        elif isinstance(v,str) or v is None:
            attrs[k]="NONE"
    print(sorted(attrs))
    ok("age rating", call("PATCH",f"/v1/ageRatingDeclarations/{rid}",{"data":{"type":"ageRatingDeclarations","id":rid,"attributes":attrs}}))
