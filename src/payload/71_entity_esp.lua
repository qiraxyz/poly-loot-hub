-- 71_entity_esp: highlight + name/HP/distance ESP for mobs, bosses, heroes, enemy players
local ESP={items={},on=false,gen=0}
local COLS={mob=Color3.fromRGB(235,235,235),boss=Color3.fromRGB(220,50,50),hero=Color3.fromRGB(170,90,255),player=Color3.fromRGB(255,150,40)}
local BOSS_KW={"boss","king","queen","vex","archmage","kraken","abyssor","blackpowder","captain","horseman","golem","warden","guardian","yeti","grinch","nutcracker","mammoth","scarab","sandworm","inferno","demon","magma","cobra","dragon","titan","hydra","pharaoh","reaper"}
local HERO_KW={"hero","vex","abyssor","blackpowder","archmage","knight"}
local
function espKind(m)
if not m or not m.Parent then
return nil
end
if c:GetPlayerFromCharacter(m)then
return m==l.Character and nil or("player")
end
local rm=workspace:FindFirstChild(("RuntimeMounts"))
if rm and m:IsDescendantOf(rm)then
return nil
end
for _,tag in ipairs({("Boss"),("WorldBoss"),("DungeonBoss")})do
if b:HasTag(m,tag)then
return("boss")
end
end
if b:HasTag(m,("Hero"))then
return("hero")
end
if m:GetAttribute(("IsBoss"))==true or m:GetAttribute(("Boss"))==true or m:GetAttribute(("_Boss"))==true then
return("boss")
end
local nm=string.lower(tostring(m:GetAttribute(("CharacterId"))or m:GetAttribute(("Animal"))or m.Name or(""))):gsub("[%s_%-]","")
for _,kw in ipairs(HERO_KW)do
if string.find(nm,kw,1,true)then
return("hero")
end
end
for _,kw in ipairs(BOSS_KW)do
if string.find(nm,kw,1,true)then
return("boss")
end
end
if b:HasTag(m,("Mob"))or b:HasTag(m,("Combatant"))then
return("mob")
end
return nil
end
local
function espRoot(m)
return m:FindFirstChild(("HumanoidRootPart"))or m.PrimaryPart or m:FindFirstChildWhichIsA(("BasePart"),true)
end
local
function espInfo(m,kind)
local hum=m:FindFirstChildOfClass(("Humanoid"))
local hp=tonumber(m:GetAttribute(("Health")))
local mhp=tonumber(m:GetAttribute(("MaxHealth")))
if hum and hum.MaxHealth >0 then hp,mhp=hum.Health,hum.MaxHealth
end
local name=tostring(m:GetAttribute(("Animal"))or m:GetAttribute(("CharacterId"))or m.Name or("?"))
local pct=mhp and mhp>0 and math.floor(((hp or 0)/mhp)*100+.5)or nil
return name,hp,mhp,pct
end
local
function espWanted(kind)
if kind==("mob")then
return C.EspEntityMob ~=false
elseif kind==("boss")then
return C.EspEntityBoss ~=false
elseif kind==("hero")then
return C.EspEntityHero ~=false
elseif kind==("player")then
return C.EspEntityPlayer ~=false
end
return false
end
local
function espClear(entry)
if entry.hl then pcall(entry.hl.Destroy,entry.hl)
end
if entry.bb then pcall(entry.bb.Destroy,entry.bb)
end
entry.hl,entry.bb=nil,nil
end
local
function espDrop(m)
local e=ESP.items[m]
if e then
espClear(e)
ESP.items[m]=nil
end
end
local
function espUpdate(m,kind,dist)
local e=ESP.items[m]
local root=espRoot(m)
if not root then
if e then espDrop(m)
end
return
end
local col=COLS[kind]or COLS.mob
if not e then
e={}
ESP.items[m]=e
end
if not(e.hl and e.hl.Parent)then
local hl=Instance.new(("Highlight"))
hl.Name=("kw_esp_hl")
hl.FillTransparency=1
hl.OutlineTransparency=0
hl.DepthMode=Enum.HighlightDepthMode .AlwaysOnTop
hl.Adornee=m
hl.Parent=m
e.hl=hl
end
e.hl.OutlineColor=col
if not(e.bb and e.bb.Parent)then
local bb=Instance.new(("BillboardGui"))
bb.Name=("kw_esp_bb")
bb.AlwaysOnTop=true
bb.Size=UDim2.new(0,220,0,30)
bb.StudsOffset=Vector3.new(0,3,0)
local lbl=Instance.new(("TextLabel"))
lbl.Name=("lbl")
lbl.BackgroundTransparency=1
lbl.Size=UDim2.fromScale(1,1)
lbl.Font=Enum.Font .GothamBold
lbl.TextSize=14
lbl.TextColor3=col
lbl.TextStrokeTransparency=.35
lbl.TextStrokeColor3=Color3.new(0,0,0)
lbl.Parent=bb
bb.Adornee=root
bb.Parent=root
e.bb=bb
e.lbl=lbl
end
e.bb.Adornee=root
e.bb.Parent=root
e.bb.MaxDistance=math.max(dist,60)
e.lbl.TextColor3=col
local name,hp,mhp,pct=espInfo(m,kind)
local txt=name
if pct then txt=txt..(" %d%%"):format(pct)end
if kind==("player")and hp then txt=txt..(" %d"):format(math.floor(hp+.5))
end
e.lbl.Text=txt..(" [%dm]"):format(math.floor(dist+.5))
end
local
function espTick()
if not ESP.on or not C.EspEntityEnabled then
return
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if not hrp then
return
end
local p=hrp.Position
local maxD=math.clamp(tonumber(C.EspEntityDist)or 1000,50,5000)
local seen={}
local
function visit(m)
if seen[m]or m==ch or not m.Parent then
return
end
seen[m]=true
local kind=espKind(m)
if not kind or not espWanted(kind)then
return
end
if c:GetPlayerFromCharacter(m)then
local hum=m:FindFirstChildOfClass(("Humanoid"))
if hum and hum.Health <=0 then
return
end
else
local hum=m:FindFirstChildOfClass(("Humanoid"))
local hp=tonumber(m:GetAttribute(("Health")))
if(hp and hp<=0)or m:GetAttribute(("_Dying"))or(hum and hum.Health <=0)then
return
end
end
local root=espRoot(m)
if not root then
return
end
local d=(Vector3.new(root.Position.X -p.X ,0,root.Position.Z -p.Z )).Magnitude
if d>maxD then
return
end
espUpdate(m,kind,d)
end
for _,tag in ipairs({("Mob"),("Combatant"),("Boss"),("WorldBoss"),("DungeonBoss"),("Hero")})do
for _,item in ipairs(b:GetTagged(tag))do
visit(item:IsA(("Humanoid"))and item.Parent or item)
end
end
for _,pl in ipairs(c:GetPlayers())do
if pl~=l then
local cm=pl.Character
if cm then visit(cm)
end
end
end
for m in pairs(ESP.items)do
if not seen[m]then espDrop(m)
end
end
end
local
function espSet(on)
on=on and true or false
ESP.on=on
C.EspEntityEnabled=on
s()
if not on then
for m in pairs(ESP.items)do espDrop(m)
end
f:Notify({Title=("Entity ESP"),Content=("Deactivated"),Duration=2})
else
pcall(espTick)
f:Notify({Title=("Entity ESP"),Content=("Activated"),Duration=2})
end
end
Z.EntityEsp=function(on)espSet(on)j(("EspEntityEnabled"),C.EspEntityEnabled)end
Z.EntityEspTick=function()pcall(espTick)end
KILL.spawn(
function()
while task.wait(.25)do
pcall(espTick)
end
end)
