from asc import call
A="6842443793"
st,pp=call("GET",f"/v1/apps/{A}/appPricePoints?filter[territory]=USA&limit=5")
free=[p for p in pp["data"] if float(p["attributes"]["customerPrice"])==0.0]
print("price points", st, [p["attributes"] for p in pp["data"][:2]])
fid=free[0]["id"]
st,js=call("POST","/v1/appPriceSchedules",{"data":{"type":"appPriceSchedules","relationships":{
    "app":{"data":{"type":"apps","id":A}},"baseTerritory":{"data":{"type":"territories","id":"USA"}},
    "manualPrices":{"data":[{"type":"appPrices","id":"${price1}"}]}}},
  "included":[{"type":"appPrices","id":"${price1}","attributes":{"startDate":None},"relationships":{"appPricePoint":{"data":{"type":"appPricePoints","id":fid}}}}]})
print("price schedule", st, "" if st<300 else str(js)[:400])
terr=[];url="/v1/territories?limit=200"
while url:
    st,t=call("GET",url); terr+= [x["id"] for x in t["data"]]; url=t.get("links",{}).get("next")
print("territories", len(terr))
inc=[];rel=[]
for i,t in enumerate(terr):
    lid="${t%d}"%i
    rel.append({"type":"territoryAvailabilities","id":lid})
    inc.append({"type":"territoryAvailabilities","id":lid,"attributes":{"available": t!="CHN"},"relationships":{"territory":{"data":{"type":"territories","id":t}}}})
st,js=call("POST","/v2/appAvailabilities",{"data":{"type":"appAvailabilities","attributes":{"availableInNewTerritories":True},
    "relationships":{"app":{"data":{"type":"apps","id":A}},"territoryAvailabilities":{"data":rel}}},"included":inc})
print("availability", st, "" if st<300 else str(js)[:600])
