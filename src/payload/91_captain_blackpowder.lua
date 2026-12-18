-- 91_captain_blackpowder: Captain Blackpowder auto-kill
local Ed do
local c=((
function()
local c={root =nil,boss =nil,lastDir =nil;
[("lastLabel")]=nil,labelAt =0,noBossAt =nil}
local
function I(f)
local I=os.clock ()
if f==c.lastLabel or I-c.labelAt <.5 then
return
end c.lastLabel ,c.labelAt =f,I
local E=t.CPStatus 
if E then pcall(
function()E:SetDesc(f)
end)
end
end
local
function E(f)
if typeof(f)~=("Instance")or not f:IsA(("Model"))or f.Parent ==nil then
return false
end
if f:GetAttribute(("CharacterId"))~=("PirateCaptain")then
return false
end
local c=f:GetAttribute(("_DuelOwner"))
return type(c)~=("number")or c==l.UserId 
end
local
function Y(f)
local c=f:FindFirstChildOfClass(("Humanoid"))
if c then
return c.Health >0
end
return((tonumber(f:GetAttribute(("Health")))or 1))>0 and not f:GetAttribute(("_Dying"))
end
local
function F()
local f=c.boss 
if f and(E(f)and Y(f))then
return f
end c.boss =nil
local I=workspace:FindFirstChild(("Knight_Live"))
if I then
for f,I in ipairs(I:GetChildren())do
if E(I)and Y(I)then c.boss =I
return I
end
end
end
return nil
end
local
function b()v.Active =false
fd()
end
function v.Step(f,I)
local E=c.root 
if not E or not E.Parent then
return nil
end I=math.clamp (tonumber(C.CPSpeed )or 20,5,30)
local Y,F=f.Position ,E.Position 
local b=F.Y +math.clamp (tonumber(C.CPHeight )or 8,0,10)
local l=Vector3.new (F.X -Y.X ,0,F.Z -Y.Z )
local o=l.Magnitude 
local V=c.lastDir 
if o>1.5 then V=l.Unit 
end
if not V then
local f=d.CFrame .LookVector 
local c=Vector3.new (f.X ,0,f.Z )V=c.Magnitude >.01 and c.Unit or Vector3.new (0,0,-1)
end c.lastDir =V
local X=nil
if C.CPProne then X=CFrame.lookAt (Y,Y+V)*CFrame.Angles (-math.pi /2,0,0)
elseif C.CPFace then X=CFrame.lookAt (Y,Y+V)
end
local D=0 pcall(
function()D=math.clamp (E.AssemblyLinearVelocity .Y ,-30,30)
end)
local M=math.clamp (((b-Y.Y ))*6+D*.8,-I,I)
local p=Vector3.zero 
if o>1.6 then p=l.Unit *math.min (I,((o-1.5))*8)
end
local s=p+Vector3.new (0,M,0)
if s.Magnitude >I then s=s.Unit *I
end
return s,X
end
local
function o()
local f=l.Character 
local E=f and f:FindFirstChild(("HumanoidRootPart"))
if not C.CPEnabled or not E then v.Active ,c.root ,c.noBossAt =false,nil,nil
return
end
local Y=F()
local d=Y and((Y:FindFirstChild(("HumanoidRootPart"))or Y.PrimaryPart ))
if Y and d then c.root ,c.noBossAt =d,nil U()v.Active =true
local f,F=tonumber(Y:GetAttribute(("Health")))or 0,tonumber(Y:GetAttribute(("MaxHealth")))or 0
local b=Y:FindFirstChildOfClass(("Humanoid"))
if b and b.MaxHealth >0 then f,F=b.Health ,b.MaxHealth 
end
local l=F>0 and math.floor ((f/F)*100+.5)or 0
local o=(Vector3.new (d.Position .X -E.Position .X ,0,d.Position .Z -E.Position .Z )).Magnitude I(("Fighting Captain Blackpowder | %d m | HP %d%%"):format(math.floor (o+.5),l))
return
end v.Active ,c.root =false,nil
local o=os.clock ()c.noBossAt =c.noBossAt or o
if o-c.noBossAt >3 then b()
end I(("Waiting for Captain Blackpowder (start the fight yourself)"))
end KILL.spawn(
function()
while task.wait (.1)do pcall(o)
end
end)
local
function V(E)C.CPEnabled =E s()c.boss ,c.root ,c.lastLabel ,c.noBossAt =nil,nil,nil,nil
if E then
if not C.AutoAttackEnabled then L(true)j(("AutoAttackEnabled"),true)
end I(("Waiting for Captain Blackpowder (start the fight yourself)"))
else b()I(("Disabled"))
end f:Notify({Title =("Captain Blackpowder");
[("Content")]=E and ("Activated (works while the boss is alive)")or ("Deactivated"),Duration =2})
end
function Z.Captain(f)V(f)j(("CPEnabled"),f)
end
return{applyCaptain =V}
end))()Ed=c.applyCaptain 
end do
local f=((
function()
local f={run =false;
[("step")]=0;
[("last")]=0;
[("cache")]={}}
local
function c(c)
local I=c and c:GetAttribute(("WeaponId"))
if type(I)~=("string")then
return nil
end
local E=f.cache [I]
if E~=nil then
return E or nil
end
local Y,F=pcall(
function()
local f=game:GetService(("ReplicatedStorage"))
local E=((f:WaitForChild(("Weapon_Engine"),3)):WaitForChild(("Modules"),3)):WaitForChild(("WeaponConfig"),3)
return(require(E)).Resolve (I,{c,c:FindFirstChild(("Anim"))},true)
end)E=((Y and type(F)==("table")))and F or false f.cache [I]=E
return E or nil
end
local
function I(f)
return((tonumber(f.DefaultAnimLen )or.8))/((tonumber(f.SwingSpeed )or 1))
end
local
function E(f,c)
local E=I(f)
if c~=1 then
local c=f.Timing and(f.Timing .ComboCancel and f.Timing .ComboCancel [1])
return(((tonumber(c)or.55))*E)*.75
end
return E*.7
end
local
function Y()
if not P(tonumber(C.AutoAttackRadius )or 15)then f.step =0
return
end
-- Yield the hand to Auto Heal / Auto Item (see 50_core): attacking with a
-- potion equipped just fails and stalls the loop.
if Z.InvBusyUntil and os.clock ()<Z.InvBusyUntil then
return
end
local Y=os.clock ()
local F=l.Character
if F and F:GetAttribute(("IsDrinking"))==true then
return
end 
local b=F and F:FindFirstChildOfClass(("Tool"))
local d=(C.AutoAttackSync ==true)and c(b)or nil
if not d or d.AttackMode ==("Projectile")or d.Type ==("Pickaxe")then f.step =0
if Y-f.last >=.1 then f.last =Y o:FireServer(1)
end
return
end
local V=(d.Combo and tonumber(d.Combo .Count ))or 1
if V<1 then V=1
end
local X=math.clamp (tonumber(C.AutoAttackSyncSpeed )or 1,.1,1)
if Y-f.last >(I(d)*1.5)/X then f.step =0
end
local D=f.step +1
if D>V then D=1
end
if Y-f.last >=E(d,D)/X+.03 then f.last =Y f.step =D o:FireServer(D)
end
end KILL.spawn(
function()
while task.wait (.03)do
if f.run and C.AutoAttackEnabled then pcall(Y)
end
end
end)
function Z.AtkInit(c)f.run =c~=false;
(getgenv()).kw_atk_on =f.run 
end
return{}
end))()
end do
local f=((
function()do
local f={run =false,manual =false;
[("busy")]=false;
[("remoteOk")]=nil;
[("reply")]=nil;
[("cool")]=0;
[("warnAt")]={};
[("guiAt")]=0;
[("guiData")]=nil;
[("skip")]={},mirror ={}}
local c={("Weapons");
("Armors")}
local
function I(c,I)
local E=os.clock ()
if f.warnAt [c]and E-f.warnAt [c]<60 then
return
end f.warnAt [c]=E
return
end
local
function E(f)
local c,I=pcall(
function()
local c=F:FindFirstChild(("Inventory_Engine"))
local I=c and c:FindFirstChild(("Modules"))
local E=I and I:FindFirstChild(f)
return E and require(E)
end)
return c and I or nil
end
local
function Y()
local f=getgenv()
local c=f.kw_pdr 
if type(c)==("table")then
local I=rawget(c,("Data"))
if type(I)==("table")and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table"))then
return I
end f.kw_pdr =nil
end
local I=f.kw_pdc 
if type(I)==("table")and(os.clock ()-((f.kw_pdcAt or 0))<20 and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table")))then
return I
end f.kw_pdc =nil
if type(getgc)~=("function")or f.kw_pdBusy or os.clock ()-((f.kw_pdAt or-100))<15 then
return nil
end f.kw_pdBusy =true f.kw_pdAt =os.clock ()
local E,Y=nil,-1 pcall(
function()
local c=getgc(true)
for I=1,#c,1 do
local F=c[I]
if type(F)==("table")then
local c=rawget(F,("Data"))
if type(c)==("table")and(type(rawget(c,("Inventory")))==("table")and(type(rawget(c,("Hotbar")))==("table")and((rawget(F,("changed_listeners"))~=nil or rawget(F,("write_lib"))~=nil or rawget(F,("Token"))~=nil))))then f.kw_pdr =F E,Y=nil,-1 break
end
local I=rawget(F,("Inventory"))
if type(I)==("table")and type(rawget(F,("Hotbar")))==("table")then
local f=0
for c,I in pairs(I)do
if type(I)==("table")then
for c in pairs(I)do f=f+1
end
end
end
if f>Y then E,Y=F,f
end
end
end
if I%4000==0 then task.wait ()
end
end
end)f.kw_pdBusy =nil
if f.kw_pdr and type(rawget(f.kw_pdr ,("Data")))==("table")then
return rawget(f.kw_pdr ,("Data"))
end
if E then f.kw_pdc ,f.kw_pdcAt =E,os.clock ()
end
return E
end
local
function b()
local c=os.clock ()
if f.guiData and c-f.guiAt <5 then
return f.guiData 
end
local I=l:FindFirstChildOfClass(("PlayerGui"))
if not I then
return nil
end
local E={("InventorySerial");
("Serial"),("ItemSerial");
("SerialId")}
local Y={("ItemId");
("Id"),("ItemID"),("WeaponId")}
local F={Helmet =true,ChestPlate =true,Leggings =true,Boots =true}
local b={}
local d=l.Character 
if d then
for f,c in ipairs(d:GetChildren())do
if c:IsA(("Tool"))then
local f=c:GetAttribute(("InventorySerial"))
if type(f)==("string")then b[f]=true
end
end
end
end
local o,V,X={},{},0
for f,c in ipairs(I:GetDescendants())do
if f%500==0 then task.wait ()
end
if c:IsA(("GuiObject"))then
local f=c:GetAttributes()
if next(f)then
local I,l
for c,E in ipairs(E)do
if type(f[E])==("string")and f[E]~=("")then I=f[E]break
end
end
for c,I in ipairs(Y)do
if type(f[I])==("string")and f[I]~=("")then l=f[I]break
end
end
local d=c:FindFirstChild(("Favorited"),true)
local D=d and(d:IsA(("GuiObject"))and d.Visible )
if I and(l and(not b[I]and(not D and(f.Locked ~=true and(f.Favorited ~=true and(f.Equipped ~=true and not c:FindFirstAncestor(("Hotbar"))))))))then
local f=l:match(("(%S+)$"))
if f and F[f]then V[I]={Id =l}
else o[I]={Id =l}
end X=X+1
end
end
end
end
if X==0 then
return nil
end
local D={Inventory ={Weapons =o,Armors =V},Hotbar ={};
[("Equipped")]={}}f.guiData ,f.guiAt =D,c
return D
end
function f.hunt()
local f=getgenv()
local c=f.kw_pdr 
if type(c)==("table")and type(rawget(c,("Data")))==("table")then
return rawget(c,("Data"))
end
local I=f.kw_pdc 
if type(I)==("table")and(os.clock ()-((f.kw_pdcAt or 0))<20 and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table")))then
return I
end
local E=(type(debug)==("table")and debug.getupvalues )or getupvalues
if type(getconnections)~=("function")or type(E)~=("function")then
return nil
end
if f.kw_huntBusy or os.clock ()-((f.kw_huntAt or-100))<20 then
return nil
end f.kw_huntBusy =true f.kw_huntAt =os.clock ()
local Y,b,l,d={},{},nil,0 pcall(
function()
for f,c in ipairs(F:GetDescendants())do
local I
if c:IsA(("RemoteEvent"))then I=c.OnClientEvent 
elseif c:IsA(("BindableEvent"))then I=c.Event 
end
if I then
local f,c=pcall(getconnections,I)
if f and type(c)==("table")then
for f,c in ipairs(c)do
if c.Function then b[#b+1]={c.Function ;
0}
end
end
end
end
end
while#b>0 and(not l and d<6000)do
local f=table.remove (b)
local c,I=f[1],f[2]
local F=type(c)
if((F==("table")or F==("function")))and(not Y[c]and I<=4)then Y[c]=true d=d+1
if d%300==0 then task.wait ()
end
if F==("function")then
if not((type(iscclosure)==("function")and iscclosure(c)))then
local f,Y=pcall(E,c)
if f and type(Y)==("table")then
for f,c in pairs(Y)do b[#b+1]={c,I+1}
end
end
end
else
local f=rawget(c,("Data"))
if type(rawget(c,("Inventory")))==("table")and type(rawget(c,("Hotbar")))==("table")then l=c
elseif type(f)==("table")and(type(rawget(f,("Inventory")))==("table")and type(rawget(f,("Hotbar")))==("table"))then l=f
else
local f=0
for c,E in pairs(c)do f=f+1
if f>60 then break
end b[#b+1]={E;
I+1}
end
end
end
end
end
end)f.kw_huntBusy =nil
if l then f.kw_pdc ,f.kw_pdcAt =l,os.clock ()
end
return l
end
local
function d()
if not f.pd and((f.pdTries or 0))<4 then
local c,I=pcall(
function()
local f=(game:GetService(("StarterPlayer"))):FindFirstChild(("StarterPlayerScripts"))
local c=f and f:FindFirstChild(("Data_Client"))
local I=c and c:FindFirstChild(("PlayerData"))
return I and require(I)
end)
if c and I then f.pd =I
else f.pdTries =((f.pdTries or 0))+1
end
end
if f.pd then
local c,I=pcall(
function()
return f.pd :Get()
end)
local E=c and(type(I)==("table")and I.Data )or nil
if type(E)==("table")then f.src =("PlayerData")
return E
end
end
local c=Y()
if c then f.src =(getgenv()).kw_pdr and ("replica (getgc)")or ("snapshot (getgc)")
return c
end
local I,E=pcall(f.hunt )
if I and E then f.src =("upvalues")
return E
end
local F,l=pcall(b)
if F and l then f.src =("GUI (inventory open)")
return l
end f.src =("none")
return nil
end
local
function o(f)
local c=E(("InvLimits"))
if not c then
return nil
end
local I,Y=pcall(
function()
return c.GetCap (f)-c.CountSlots (f)
end)
return I and Y or nil
end
local
function V(I,Y)Y=Y or{}
local F,b=E(("ItemRegistry")),E(("SellValue"))
local d={}
if type(C.AutoSellItems )==("table")then
for f,c in pairs(C.AutoSellItems )do d[tostring(c)]=true
end
end
local o={}
if type(I.Hotbar )==("table")then
for f,c in pairs(I.Hotbar )do o[c]=true
end
end
if type(I.Equipped )==("table")then
for f,c in pairs(I.Equipped )do o[c]=true
end
end pcall(
function()
for f,c in ipairs({l.Character ;
l:FindFirstChildOfClass(("Backpack"))})do
if c then
for f,c in ipairs(c:GetChildren())do
local I=c:IsA(("Tool"))and c:GetAttribute(("InventorySerial"))
if I then o[I]=true
end
end
end
end
end)Y.reg ,Y.sv =F~=nil,b~=nil
local V,X={},0
local D=type(I.Inventory )==("table")and I.Inventory or{}
local
function M(f)Y[f]=((Y[f]or 0))+1
end
for c,I in ipairs(c)do
local E=D[I]
if type(E)==("table")then
for c,E in pairs(E)do M(("total"))
local l=type(E)==("table")and((E.Locked or E.Favorited or E.Favorite or E.favorited or E.Starred or E.starred or E.Equipped or E.Held ))
local D=type(E)==("table")and(E.Serial ~=nil and tostring(E.Serial ))or nil
if type(E)~=("table")then M(("bad"))
elseif not d[tostring(E.Id )]then M(("notPicked"))Y.sample =Y.sample or{}
if#Y.sample <12 and not Y.sampleSeen then Y.sampleSeen ={}
end
if#Y.sample <12 and not Y.sampleSeen [tostring(E.Id )]then Y.sampleSeen [tostring(E.Id )]=true Y.sample [#Y.sample +1]=tostring(E.Id )
end
elseif l then M(("marked"))
elseif o[c]or(D and o[D])then M(("inHands"))
elseif f.skip [c]or(D and f.skip [D])then M(("skipped"))
else
local f=F and F[E.Id ]or(not F and{Kind =(I==("Weapons"))and ("Weapon")or ("Armor"),Stackable =false})or nil
if not f then M(("noDef"))
elseif E.Source ==("Starter")and f.Kind ==("Weapon")then M(("starter"))
else
local I=1
if b then
local f,c=pcall(b.For ,E)I=f and tonumber(c)or 0
end
if I>0 then V[c]=f.Stackable and((tonumber(E.Count )or 1))or 1 X=X+1
else M(("noWorth"))
end
end
end
end
end
end
for c,I in pairs(f.mirror )do
if V[c]==nil and(d[tostring(I.Id )]and(not o[c]and not f.skip [c]))then V[c]=1 X=X+1 M(("fromPickups"))
end
end
return V,X
end
local
function X()
local f=F:FindFirstChild(("Inventory_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
local I=c and c:FindFirstChild(("SellRequest"))
if I then
return I
end
local E,Y=pcall(
function()
return F:FindFirstChild(("SellRequest"),true)
end)
return E and Y or nil
end
local
function D(c)
if type(c)==("table")and(type(c.id )==("string")and type(c.serial )==("string"))then f.mirror [c.serial ]={Id =c.id ,at =os.clock ()}
end
end
local
function M()
if not f.hooked then f.hooked =true KILL.spawn(
function()
local f,c=pcall(
function()
local f=F:WaitForChild(("UI_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),30)
return c and c:WaitForChild(("NewItemPickup"),30)
end)
if f and c then KILL.track(c.OnClientEvent :Connect(
function(f)
if type(f)~=("table")then
return
end
if f.id ~=nil then D(f)
else
for f,c in pairs(f)do D(c)
end
end
end))
end
end)
end
if f.conn then
return
end
local c=X()
if c then f.conn =KILL.track(c.OnClientEvent :Connect(
function(c,I,E)f.reply ={ok =c==true,why =E}
local Y=c
end))
end
end
local
function p(c)
local I=X()
if not I then f.err =("SellRequest remote not found")
return false
end M()
local E,Y,F={},0,false
local
function b()
if Y==0 then
return true
end f.reply =nil f.sentAt ,f.sentN =os.clock (),Y I:FireServer(E)E,Y={},0
local c=os.clock ()
while not f.reply and os.clock ()-c<3 do task.wait (.05)
end
if f.reply ==nil then
return true
end
return f.reply .ok ==true
end
for f,c in pairs(c)do E[f]=c Y=Y+1
if Y>=40 then
if not b()then
return false
end F=true task.wait (.3)
end
end
if Y>0 then
if not b()then
return false
end F=true
end
return F
end
local
function s(c)
for I=1,25,1 do
if next(c)==nil then
return false
end
if p(c)then
for c in pairs(c)do f.mirror [c]=nil
end
return true
end
local E=f.reply and f.reply .why 
local Y=type(E)==("string")and E:match(("([^%-]+)$"))
if not Y or c[Y]==nil then
return false
end f.skip [Y]=true c[Y]=nil f.guiData =nil
end
return false
end
local a=("Inventory not readable on this executor: open the Inventory menu once and wait 2 s, then try again")
local
function t()
local c=d()or(next(f.mirror )~=nil and{}or nil)
if not c then I(("nodata"),a)
return
end
local E,Y=V(c)
if Y==0 then I(("none"),("Nothing to sell: pick items in the rarity lists"))
return
end
if s(E)then f.remoteOk =true f.cool =os.clock ()+6 f.guiData =nil I(("sold"),("Sold ")..(Y..(" item(s)")))
return
end
local F=f.reply and f.reply .why or ("no reply")I(("refused"),("Server refused the sale (")..(tostring(F)..("). Retry in 20 s")))f.cool =os.clock ()+20 f.guiData =nil
end
local
function j()
if f.busy then
return
end f.busy =true KILL.spawn(
function()f.tryAt =os.clock ()
local c,I=pcall(t)
if not c then f.err =tostring(I)
end f.busy ,f.manual =false,false
end)
end KILL.spawn(
function()
local c=os.clock ()
while task.wait (1.5)do f.tickAt =os.clock ()
if os.clock ()-c>300 then c=os.clock ()f.skip ={}
end
if f.run and(not f.busy and os.clock ()>=f.cool )then
local c,E=pcall(
function()
if l:GetAttribute(("HDRun"))~=nil or l:GetAttribute(("DungeonRun"))~=nil or l:GetAttribute(("DraculaCastleRun"))~=nil then
return
end
if not l.Character then
return
end
local c=d()or(next(f.mirror )~=nil and{}or nil)
if not c then I(("nodata"),a)
return
end
local E,Y=V(c)
local F=o(c)
local b=tonumber(C.AutoSellMin )or 5
local X=tonumber(C.AutoSellFree )or 3
if Y>0 and((Y>=b or(F and F<=X)))then j()
end
end)
if not c then f.err =tostring(E)
end
end
end
end)
function Z.SellInit(c)f.run =c~=false
if f.run then f.remoteOk ,f.cool ,f.skip =nil,0,{}M()
end
end
function Z.SellNow()
if f.busy then
return
end f.manual ,f.cool =true,0 M()j()
end
end
return{}
end))()
end
