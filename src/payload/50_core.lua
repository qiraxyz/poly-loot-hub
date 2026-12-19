-- 50_core: core state, getgenv proxy and notify/keybind helpers
local C=setmetatable({},{__index =
function(f,c)
return(getgenv())[c]
end;
[("__newindex")]=
function(f,c,I)(getgenv())[c]=I
end})
local t={}
local Z={}Z.Mobile =E.TouchEnabled and not E.KeyboardEnabled 
function Z.Kb(f,c)
if Z.Mobile then
return nil
end
return f:Keybind(c)
end
local
function j(f,c)
local I=t[f]
if I then pcall(
function()
if I.Set then I:Set(c,false)
elseif I.SetValue then I:SetValue(c)
end
end)
end
end
-- Normalize selection tables. Obsidian/WindUI callbacks can hand over either a
-- map ({ ["Chicken"] = true }) or an array ({ "Chicken" }), and older configs
-- may store either shape. PickMap always returns the map form; PickArray
-- returns the ordered subset of `vals` present in src.
function Z.PickMap(v)
local out={}
if type(v)~=("table")then
return out
end
for k,item in pairs(v)do
if type(item)==("boolean")then
if item then out[tostring(k)]=true
end
elseif type(item)==("table")then
local nm=item.Title or item.Name or item.Value
if nm~=nil then out[tostring(nm)]=true
end
elseif item~=nil then
out[tostring(item)]=true
end
end
return out
end
function Z.PickArray(vals,src)
local map=Z.PickMap(src)
local out={}
if type(vals)==("table")then
for _,nm in ipairs(vals)do
if map[nm]then out[#out+1]=nm
end
end
end
return out
end
local
function P(f)
local I=l.Character 
local E=I and I:FindFirstChild(("HumanoidRootPart"))
local H=I and I:FindFirstChildOfClass(("Humanoid"))
if not E or(H and H.Health <=0)then
return false
end
local Y=E.Position 
local rx,rz,r2=Y.X ,Y.Z ,f*f
local rm=workspace:FindFirstChild(("RuntimeMounts"))
for _,tag in ipairs({("Mob"),("Combatant")})do
for _,item in ipairs(b:GetTagged(tag))do
local hum=item:IsA(("Humanoid"))and item or item:FindFirstChildOfClass(("Humanoid"))
local m=hum and hum.Parent or item
if m and m.Parent and m~=I and not c:GetPlayerFromCharacter(m)and(not rm or not m:IsDescendantOf(rm))then
local hp=tonumber(m:GetAttribute(("Health")))
if(not hp or hp>0)and not m:GetAttribute(("_Dying"))and(not hum or hum.Health >0)then
local root=m:FindFirstChild(("HumanoidRootPart"))or(m:IsA(("Model"))and m.PrimaryPart)
local pos=root and root.Position or(m:IsA(("Model"))and m:GetPivot().Position)
if pos then
local dx,dz=pos.X -rx,pos.Z -rz
if dx*dx+dz*dz<=r2 then
return true
end
end
end
end
end
end
return false
end
local
function L(c)C.AutoAttackEnabled =c s()
if Z.AtkInit then pcall(Z.AtkInit ,c)
end f:Notify({Title =("Auto Attack");
[("Content")]=c and ("Activated (radius: %d)"):format(tonumber(C.AutoAttackRadius )or 15)or ("Deactivated");
[("Duration")]=2})
end
function Z.AutoAttack(f)L(f)j(("AutoAttackEnabled"),f)
end KILL.spawn(
function()
while task.wait (.1)do
if C.AutoAttackEnabled and not(getgenv()).kw_atk_on then pcall(
function()
-- Do not swing while Auto Heal / Auto Item own the hand (potion equipped,
-- drinking): the attack remote silently fails and the farm looks stuck.
if Z.InvBusyUntil and os.clock() < Z.InvBusyUntil then
return
end
local ch=l.Character
if ch and ch:GetAttribute(("IsDrinking"))==true then
return
end
if not Z._atkTried and Z.AtkInit then Z._atkTried =true pcall(Z.AtkInit ,true)
end
if P(tonumber(C.AutoAttackRadius )or 15)then o:FireServer(1)
end
end)
end
end
end)
-- Auto respawn when nothing has been damaged for a while (stuck attack loop).
do
local lastHit,armed=0,false
local hp={}
local dunSince=nil
-- Only run inside a dungeon run (standard, Dracula Castle, HD/event). Outside
-- a dungeon a missed attack is normal, and killing the player would just
-- interrupt normal farming. The attribute can be left over after leaving a
-- dungeon, so the lobby and the run signals must both agree; the timer only
-- arms after the signal has stayed on for a moment.
local
function guiShown(node)
if not node then
return false
end
if Z._reallyShown then
local ok,res=pcall(Z._reallyShown ,node)
if ok then
return res==true
end
end
return true
end
local chainAt,chainFound=0,false
local
function findChain()
local now=os.clock ()
if now-chainAt<1 then
return chainFound
end
chainAt=now
local ok,res=pcall(
function()return workspace:FindFirstChild(("XmasDungeon_Chain"),true)
end)
chainFound=ok and res~=nil or false
return chainFound
end
-- Xmas / Nutcracker markers, cached 1 s. Shared with 93b (Z._xmasScan) so the
-- dungeon event knows it is in the Xmas dungeon even when the chain folder is
-- renamed. Only workspace children are walked, never all descendants.
function Z._xmasScan()
local now=os.clock ()
if now-((Z._xmasScanAt or 0))>1 then
Z._xmasScanAt =now
Z._xmasFound =false
pcall(
function()
local function hit(node)
local n=string.lower(node.Name)
return n:find(("xmas"),1,true)or n:find(("nutcracker"),1,true)
end
for _,ch in ipairs(workspace:GetChildren())do
if hit(ch)then Z._xmasFound =true return end
end
local live=workspace:FindFirstChild(("Animal_Live"))
local ag=live and live:FindFirstChild(("Aggressors"))
if ag then
for _,m in ipairs(ag:GetChildren())do
if hit(m)or string.lower(tostring(m:GetAttribute(("Animal"))or "")):find(("nutcracker"),1,true)then
Z._xmasFound =true return
end
end
end
end)
end
return Z._xmasFound ==true
end
local
function inDungeon()
if Z._inLobby and Z._inLobby()then
return false
end
if findChain()then
return true
end
for _,k in ipairs({("DungeonRun"),("HDRun"),("DraculaCastleRun")})do
local v=l:GetAttribute(k)
if v~=nil and v~=false then
return true
end
end
if tonumber(l:GetAttribute(("DungeonRoom")))~=nil then
return true
end
do
local room=l:GetAttribute(("DungeonRoom"))
if room==nil and l.Character then room=l.Character:GetAttribute(("DungeonRoom"))end
if room~=nil and room~=false and room~=""then
return true
end
end
-- Xmas dungeon markers: the chain folder is sometimes renamed per room, so any
-- top-level workspace node (or live animal) whose name says Xmas/Nutcracker also
-- counts. Cached 1 s; only children are walked, never all descendants.
if Z._xmasScan and Z._xmasScan()then
return true
end
-- Dungeon HUD / Xmas boss bar only exist while a run is live; the GUI nodes
-- stay in PlayerGui after leaving, so require them to actually be shown.
if Z._findGuiPath then
if guiShown(Z._findGuiPath({("DungeonHud")}))then
return true
end
if guiShown(Z._findGuiPath({("XmasBossBar")}))then
return true
end
end
return false
end
Z.InDungeon =inDungeon
-- Debug helper for the "Check dungeon detection" button: dumps every signal the
-- detector looks at, plus workspace nodes whose name looks dungeon related, so a
-- dungeon that is not detected can be reported without a console session.
Z.DungeonSignals =
function()
local names={}
local ok=pcall(
function()
for _,ch in ipairs(workspace:GetChildren())do
local n=string.lower(ch.Name)
if n:find(("dungeon"),1,true)or n:find(("xmas"),1,true)then
names[#names+1]=ch.Name
end
end
for _,ch in ipairs(workspace:GetDescendants())do
if #names>=25 then
break
end
local n=string.lower(ch.Name)
if n:find(("dungeon"),1,true)or n:find(("xmas"),1,true)then
names[#names+1]=ch:GetFullName()
end
end
end)
local attrs={}
pcall(
function()
for k,v in pairs(l:GetAttributes())do
attrs[#attrs+1]=k..("=")..tostring(v)
end
end)
return{chain =findChain(),DungeonRun =l:GetAttribute(("DungeonRun")),HDRun =l:GetAttribute(("HDRun")),DraculaCastleRun =l:GetAttribute(("DraculaCastleRun")),DungeonRoom =l:GetAttribute(("DungeonRoom")),charRoom =l.Character and l.Character:GetAttribute(("DungeonRoom")),xmasFound =Z._xmasFound,hud =Z._findGuiPath and guiShown(Z._findGuiPath({("DungeonHud")})),xmasBar =Z._findGuiPath and guiShown(Z._findGuiPath({("XmasBossBar")})),lobby =Z._inLobby and Z._inLobby()or false,names =ok and names or{},attrs =attrs}
end
local
function respawnChar()
local char=l.Character
if not char then
return
end
local hum=char:FindFirstChildOfClass(("Humanoid"))
pcall(
function()
if char.BreakJoints then char:BreakJoints()
end
end)
if hum then pcall(
function()hum.Health =0
end)
end
end
KILL.spawn(
function()
while task.wait (.5)do
local active=false
if C.CombatNoHitRespawnEnabled and C.AutoAttackEnabled and inDungeon()then
-- Require the dungeon signal to hold for a couple of seconds, so a leftover
-- attribute right after leaving a run cannot fire a respawn.
if not dunSince then dunSince=os.clock ()
end active=os.clock ()-dunSince>=2
else
dunSince=nil
end
if not active then hp={}armed=false lastHit=0
elseif Z._healActive and os.clock ()<(Z._healHoldUntil or 0)then
-- Auto Heal paused the attack loop on purpose; a missed hit here is not a
-- stuck loop, keep the timer fresh.
hp={}armed=false lastHit=os.clock ()
else
local char=l.Character
local hum=char and char:FindFirstChildOfClass(("Humanoid"))
local root=char and char:FindFirstChild(("HumanoidRootPart"))
if not hum or hum.Health <=0 then hp={}armed=false lastHit=0
else
local now=os.clock ()
local seen={}
if root then
local pos=root.Position
for _,tag in ipairs({("Mob"),("Combatant")})do
for _,item in ipairs(b:GetTagged(tag))do
local mh=item:IsA(("Humanoid"))and item or item:FindFirstChildOfClass(("Humanoid"))
local m=mh and mh.Parent or item
if m and m.Parent and m~=char and not c:GetPlayerFromCharacter(m)then
local part=m:FindFirstChild(("HumanoidRootPart"))or(m:IsA(("Model"))and m.PrimaryPart)
local mp=part and part.Position
if not mp and m:IsA(("Model"))then mp=(m:GetPivot()).Position
end
if not mp or(mp-pos).Magnitude <=200 then
local h=mh and mh.MaxHealth >0 and mh.Health or tonumber(m:GetAttribute(("Health")))
if h and h>0 then
seen[m]=true
local prev=hp[m]
if prev and h<prev-.01 then lastHit=now
end hp[m]=h
else hp[m]=nil
end
end
end
end
end
end
for m in pairs(hp)do
if not seen[m]then hp[m]=nil
end
end
if next(seen)==nil then
-- Nothing to attack nearby: not a stuck loop, so keep the timer fresh.
hp={}lastHit=now armed=false
elseif not armed then armed=true lastHit=now
end
local wait=math.clamp(tonumber(C.CombatNoHitRespawnTime)or 45,30,60)
if now-lastHit>=wait then
lastHit=now pcall(respawnChar)
pcall(
function()f:Notify({Title =("Auto Respawn");Content =(("No damage dealt for %ds, respawning"):format(wait));Duration =3})
end)
end
end
end
end
end)
end
