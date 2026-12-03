import json, re
from asc import call
INFO="7eda4dd3-d5ea-40ff-a020-6f98fee3f83d"
T=json.load(open("asc-texts.json"))
st,l=call("GET",f"/v1/appInfos/{INFO}/appInfoLocalizations")
for x in l["data"]:
    if x["attributes"]["locale"]=="fr-FR":
        st,js=call("PATCH",f"/v1/appInfoLocalizations/{x['id']}",{"data":{"type":"appInfoLocalizations","id":x["id"],"attributes":{
            "name":"VPN-over-DNS","subtitle":T["fr"]["subtitle"],"privacyPolicyUrl":"https://www.vpnoverdns.com/privacy.html"}}})
        print("info fr", st, "" if st<300 else js)
st,ar=call("GET",f"/v1/appInfos/{INFO}/ageRatingDeclaration")
rid=ar["data"]["id"]
skip={"kidsAgeBand","ageRatingOverride","ageRatingOverrideV2","koreaAgeRatingOverride","developerAgeRatingInfoUrl","gracRatingClassificationNumber"}
attrs={k:("NONE" if not isinstance(v,bool) else False) for k,v in ar["data"]["attributes"].items() if k not in skip}
for _ in range(5):
    st,js=call("PATCH",f"/v1/ageRatingDeclarations/{rid}",{"data":{"type":"ageRatingDeclarations","id":rid,"attributes":attrs}})
    if st<300: print("age rating", st); break
    changed=False
    for e in js.get("errors",[]):
        k=e.get("source",{}).get("pointer","").split("/")[-1]; d=e.get("detail","")
        if "Expected a BOOLEAN" in d: attrs[k]=False; changed=True
        elif "Expected a STRING" in d: attrs[k]="NONE"; changed=True
        else: print("error", k, d[:200])
    if not changed: break
st,ar=call("GET",f"/v1/appInfos/{INFO}/ageRatingDeclaration")
print({k:v for k,v in ar["data"]["attributes"].items() if v not in (None,)})
st,i=call("GET",f"/v1/appInfos/{INFO}")
print("appStoreAgeRating", i["data"]["attributes"].get("appStoreAgeRating"))
