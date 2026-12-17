-- 90_vex: Archmage Vex auto-kill
local cd,Id do
local c=((
function()
local
function c(f)
return math.clamp (tonumber(f)or 10,0,10)
end
local I={boss =nil,airborne =false;
[("lastDir")]=nil,lastLabel =nil;
[("lastLabelAt")]=0,noBossAt =nil,lastSummon =0,busy =false,weapon =nil}
local E=Vector3.new (-480,62,320)
local
function Y(f)
local c=os.clock ()
if f~=I.lastLabel and c-I.lastLabelAt >2.5 then I.lastLabel ,I.lastLabelAt =f,c
end
end
local
function o(f)
return typeof(f)==("Instance")and(f:IsA(("Model"))and(f.Parent ~=nil and(f:GetAttribute(("CharacterId"))==("MageBoss")and f:GetAttribute(("_SharedBoss"))==true)))
end
local
function V(f)
local c=f:FindFirstChildOfClass(("Humanoid"))
if c then
return c.Health >0
end
return((tonumber(f:GetAttribute(("Health")))or 1))>0 and not f:GetAttribute(("_Dying"))
end
local
function X()
if I.boss and(o(I.boss )and V(I.boss ))then
return I.boss 
end I.boss =nil
local f=workspace:FindFirstChild(("Knight_Live"))
if f then
for f,c in ipairs(f:GetChildren())do
if o(c)and V(c)then I.boss =c
return c
end
end
end
return nil
end
local
function D(f)
return f and((f:FindFirstChild(("HumanoidRootPart"))or f.PrimaryPart ))
end S.sf ={on =false;
[("wards")]=nil;
[("center")]=nil;
[("startedAt")]=0;
[("channel")]=5,wr =6.5;
[("retreat")]=false}KILL.spawn(
function()
local f=F:WaitForChild(("Quest_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local I=c and c:WaitForChild(("MageBossFX"),10)
if not I then
return
end KILL.track(I.OnClientEvent :Connect(
function(f,c)pcall(
function()
if f==("Starfall")and type(c)==("table")then S.sf .on =true S.sf .retreat =false S.sf .startedAt =tonumber(c.startedAt )or workspace:GetServerTimeNow()S.sf .channel =tonumber(c.channel )or 5 S.sf .wr =tonumber(c.wardRadius )or 6.5 S.sf .center =(typeof(c.center )==("Vector3"))and c.center or nil
local f={}
if type(c.wards )==("table")then
for c,I in pairs(c.wards )do
if typeof(I)==("Vector3")then table.insert (f,I)
end
end
end S.sf .wards =f
elseif f==("StarfallCancel")or f==("StarfallImpact")or f==("Cleanup")then S.sf .on ,S.sf .retreat =false,false
end
end)
end))
end)
function S.Starfall()
if not S.sf .on then
return nil
end
local f=(S.sf .startedAt +S.sf .channel )-workspace:GetServerTimeNow()
if f<-0.4 then S.sf .on ,S.sf .retreat =false,false
return nil
end
return f
end
local
function M(f,c)
local E=RaycastParams.new ()E.FilterType =Enum.RaycastFilterType .Exclude 
local Y={f}
if l.Character then table.insert (Y,l.Character )
end
for f,c in ipairs({("Knight_Live");
("Animal_Live")})do
local I=workspace:FindFirstChild(c)
if I then table.insert (Y,I)
end
end E.FilterDescendantsInstances =Y
local F=workspace:Raycast(c.Position ,Vector3.new (0,-400,0),E)
local b=F and(c.Position .Y -F.Position .Y )or 400
if I.airborne then
if b<7 then I.airborne =false
end
elseif b>10 then I.airborne =true
end
end
function S.Step(f,E)
local Y=I.boss 
local F=D(Y)
if not F then
return nil
end E=math.clamp (tonumber(C.VXSpeed )or 20,5,20)
local b=f.Position 
local l=F.Position 
local o=S.Starfall ()
local V=l.Y +c(C.VXHeight )
local X=(Vector3.new (l.X -b.X ,0,l.Z -b.Z )).Magnitude 
local M=I.lastDir 
local p=Vector3.new (l.X -b.X ,0,l.Z -b.Z )
if p.Magnitude >1.5 then M=p.Unit 
end
if not M then
local f=d.CFrame .LookVector 
local c=Vector3.new (f.X ,0,f.Z )M=c.Magnitude >.01 and c.Unit or Vector3.new (0,0,-1)
end I.lastDir =M
local s=nil
if C.VXProne then s=CFrame.lookAt (b,b+M)*CFrame.Angles (-math.pi /2,0,0)
elseif C.VXFace then s=CFrame.lookAt (b,b+M)
end
if o and(C.VXSafe and(S.sf .wards and#S.sf .wards >0))then
local f,c=nil,math.huge 
for I,E in ipairs(S.sf .wards )do
local Y=(Vector3.new (E.X -b.X ,0,E.Z -b.Z )).Magnitude 
if Y<c then f,c=E,Y
end
end
local I=f.Y +3
local E=math.sqrt (c*c+((I-b.Y ))^2)
local Y=math.max (0,E-S.sf .wr *.4)/20+.5
if S.sf .retreat or o<=Y then S.sf .retreat =true
local E=Vector3.zero 
if c>.6 then E=(Vector3.new (f.X -b.X ,0,f.Z -b.Z )).Unit *math.min (20,((c-.5))*8)
end
local Y=math.clamp (((I-b.Y ))*6,-20,20)
local F=E+Vector3.new (0,Y,0)
if F.Magnitude >20 then F=F.Unit *20
end
return F,s
end
end
if I.airborne then
return Vector3.zero ,s
end
local a=0 pcall(
function()a=math.clamp (F.AssemblyLinearVelocity .Y ,-30,30)
end)
local t=math.clamp (((V-b.Y ))*((o and 9 or 6))+a*.8,-E,E)
local Z=Vector3.zero 
if X>1.6 then Z=(Vector3.new (l.X -b.X ,0,l.Z -b.Z )).Unit *math.min (E,((X-1.5))*8)
end
local j=Z+Vector3.new (0,t,0)
if j.Magnitude >E then j=j.Unit *E
end
return j,s
end
local
function p(f)
if f then U()
elseif C.FlyEnabled then G(false)j(("FlyEnabled"),false)
end
end
local
function a(f)
if not((f and f:IsA(("Tool"))))then
return false
end
local c=((f.Name :lower()):gsub(("[%s_]"),("")))
return c==("riftkey")or c:find(("rift"),1,true)~=nil
end
local t=nil
local
function P()
if not t then
local f,c=pcall(
function()
local f=(game:GetService(("StarterPlayer"))):FindFirstChild(("StarterPlayerScripts"))
local c=f and f:FindFirstChild(("Data_Client"))
local I=c and c:FindFirstChild(("PlayerData"))
return I and require(I)
end)
if f and c then t=c
end
end
if not t then
return nil
end
local f,c=pcall(
function()
return t:Get()
end)
return f and c or nil
end
local
function y()
local f=P()
local c=f and f.Data 
if not c then
return nil
end
local I,E=c.Hotbar ,c.Inventory 
if type(E)~=("table")then
return nil
end
local
function Y(f)
if not f then
return nil
end
for c,I in pairs(E)do
if type(I)==("table")and type(I[f])==("table")then
return I[f]
end
end
return nil
end
if type(I)==("table")then
for f=1,9,1 do
local c=Y(I[f])
if c and((tostring(c.Id )):lower()):find(("rift"),1,true)then
return I[f]
end
end
end
for f,c in pairs(E)do
if type(c)==("table")then
for f,c in pairs(c)do
if type(c)==("table")and((tostring(c.Id )):lower()):find(("rift"),1,true)then
return f
end
end
end
end
return nil
end
local
function z()
local f=F:FindFirstChild(("Inventory_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
return c and c:FindFirstChild(("EquipRequest"))
end
local
function q(f)
if f:IsA(("BasePart"))then
return f.Position 
end
if f:IsA(("Model"))then
return(f:GetPivot()).Position 
end
return nil
end
local
function H(f,c)
local I,E=nil,c or 70
for c,Y in ipairs(b:GetTagged(("MageRift")))do
local F=Y:GetAttribute(("RiftState"))
if F and F~=("closing")then
local c=q(Y)
if c then
local Y=(Vector3.new (c.X -f.Position .X ,0,c.Z -f.Position .Z )).Magnitude 
if Y<=E then I,E=F,Y
end
end
end
end
return I
end
local
function R(f)
local c=workspace:FindFirstChild(("MageBoss_Arena"))
local I=c and c:FindFirstChild(("ArenaCenter"))
local Y=((I and I:IsA(("BasePart"))))and I.Position or E
return((f.Position -Y)).Magnitude <130
end
local
function g(c)I.lastLabel ,I.lastLabelAt =c,os.clock ()warn(("[kw/vex] ")..tostring(c))
local E=os.clock ()
if c~=I.noteLast or E-((I.noteAt or 0))>4 then I.noteLast ,I.noteAt =c,E pcall(
function()f:Notify({Title =("Archmage Vex"),Content =tostring(c);
[("Duration")]=5})
end)
end
end KILL.spawn(
function()
local f=F:WaitForChild(("Quest_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local E=c and c:WaitForChild(("MageRift"),60)
if not E then
return
end KILL.track(E.OnClientEvent :Connect(
function(f,c)
if f~=("summon")or type(c)~=("table")or c.ok ~=false then
return
end
local E=tostring(c.reason or ("busy"))
local Y={room =("Rift rejected: no flat open ground here (moving and retrying)"),town =("Rift rejected: can't open a rift in town");
[("challenge")]=("Rift rejected: can't open at the challenge grounds");
[("level")]=("Rift rejected: level 100 needed"),open =("Rift rejected: a rift is already open");
[("fight")]=("Rift rejected: Vex is already fighting");
[("notheld")]=("Rift rejected: key not in hands"),failed =("Rift rejected: failed, key returned");
[("busy")]=("Rift rejected: busy")}I.reason ,I.reasonAt =E,os.clock ()
if E==("room")then I.needMove =true
end g(Y[E]or(("Rift rejected: ")..E))
end))
end)
function S.held(f,c)
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then
if a(I)then
return I
end
if c and I:GetAttribute(("InventorySerial"))==c then
return I
end
for f,c in pairs(I:GetAttributes())do
if type(c)==("string")and(c:lower()):find(("rift"),1,true)then
return I
end
end
end
end
return nil
end
function S.snap(f)
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then c[I]=true
end
end
return c
end
function S.heldNew(f,c,I)
local E=S.held (f,c)
if E then
return E
end
for f,c in ipairs(f:GetChildren())do
if c:IsA(("Tool"))and(not I[c]and(c:GetAttribute(("WeaponId"))==nil and not c:GetAttribute(("IsConsumableTool"))))then
return c
end
end
return nil
end
function S.uiSlot()
local f=nil pcall(
function()
local c=l:FindFirstChildOfClass(("PlayerGui"))
local I=c and c:FindFirstChild(("Hotbar"))
local E=I and I:FindFirstChild(("Holder"))
if not E then
return
end
for c=1,9,1 do
local I=E:FindFirstChild(("Slot")..c)
local Y=I and I:GetAttribute(("ItemId"))
if type(Y)==("string")and(Y:lower()):find(("rift"),1,true)then f=c
return
end
end
end)
return f
end
function S.slotOf(f)
local c=P()
local I=c and(c.Data and c.Data .Hotbar )
if type(I)==("table")then
for c=1,9,1 do
if I[c]==f then
return c
end
end
end
return nil
end
function S.scan()S.scanPath =nil
local f=P()
local c=f and f.Data 
local I,E,Y={},{},{}
if type(c)~=("table")then
return nil,I
end
local
function F(f,c,b,l)
if b>6 or Y[f]then
return
end Y[f]=true
for f,Y in pairs(f)do
local d=c..(("/")..tostring(f))
if type(f)==("string")and(f:lower()):find(("rift"),1,true)then I[#I+1]=("KEY  ")..(d..((" = ")..type(Y)))E[#E+1]={serial =f,path =d}
end
if type(Y)==("string")then
if(Y:lower()):find(("rift"),1,true)then I[#I+1]=("VAL  ")..(d..((" = ")..Y))
if type(l)==("string")then E[#E+1]={serial =l;
[("path")]=c}
end
end
elseif type(Y)==("table")then F(Y,d,b+1,f)
end
end
end F(c,("Data"),0,nil)
local b=nil
for f,c in ipairs(E)do
if c.path :find(("Inventory"),1,true)then b=c break
end
end b=b or E[1]
if b then S.scanPath =b.path 
return b.serial ,I
end
return nil,I
end
function S.dump(f)
local c=P()
local I=c and c.Data 
local E={}
if type(I)~=("table")then E[1]=("no player data (PlayerData module not found)")
else
for f,c in pairs(I)do
if type(c)==("table")then
local I=0
for f in pairs(c)do I=I+1
end E[#E+1]=("Data.")..(tostring(f)..((" = table(")..(I..(")"))))
else E[#E+1]=("Data.")..(tostring(f)..((" = ")..type(c)))
end
end
local f=I.Inventory 
if type(f)==("table")then
for f,c in pairs(f)do
if type(c)==("table")then
local I,Y={},0
for f,c in pairs(c)do Y=Y+1
if#I<8 then I[#I+1]=type(c)==("table")and tostring(c.Id )or(tostring(f)..(("=")..tostring(c)))
end
end E[#E+1]=("Inventory.")..(tostring(f)..((" (")..(Y..(("): ")..table.concat (I,(", "))))))
end
end
end
local c=I.Hotbar 
if type(c)==("table")then
for f=1,9,1 do E[#E+1]=("Hotbar[")..(f..(("] = ")..tostring(c[f])))
end
end
end
if f and#f>0 then E[#E+1]=("-- 'rift' matches --")
for f,c in ipairs(f)do E[#E+1]=c
end
else E[#E+1]=("-- 'rift' matches: none --")
end
return table.concat (E,("\
"))
end
function S.report(f)
for f in((f..("\
"))):gmatch(("(.-)\
"))do warn(("[kw/vex dump] ")..f)
end pcall(
function()
if setclipboard then setclipboard(f)
end
end)pcall(
function()
if not isfolder(("kw_free"))then makefolder(("kw_free"))
end writefile(("kw_free/vexdump.txt"),f)
end)g(("Data dump copied to clipboard and saved to kw_free/vexdump.txt (also in console F9). Send it to the developer"))
end
function S.freeSlot()
local f=P()
local c=f and(f.Data and f.Data .Hotbar )
if type(c)~=("table")then
return nil
end
for f=2,9,1 do
if type(c[f])~=("string")or c[f]==("")then
return f
end
end
return nil
end
function S.press(f)pcall(
function()
local c={("One");
("Two");
("Three");
("Four");
("Five"),("Six");
("Seven"),("Eight"),("Nine")}
local I=Enum.KeyCode [c[f]]
local E=game:GetService(("VirtualInputManager"))E:SendKeyEvent(true,I,false,game)task.wait (.06)E:SendKeyEvent(false,I,false,game)
end)
end
function S.silentSlot(f)
if not((getconnections and f))then
return
end pcall(
function()
local c={("One"),("Two");
("Three"),("Four");
("Five"),("Six"),("Seven");
("Eight"),("Nine")}
local I=Enum.KeyCode [c[f]]
local E=game:GetService(("UserInputService"))
local Y=game:GetService(("CoreGui"))
for f,c in ipairs({("InputBegan");
("InputEnded")})do
for f,E in ipairs(getconnections(E[c]))do
local F=E.Function 
if type(F)==("function")then
local f,E=pcall(
function()
return(getfenv(F)).script 
end)
if f and(typeof(E)==("Instance")and not E:IsDescendantOf(Y))then
local f={UserInputType =Enum.UserInputType .Keyboard ;
[("KeyCode")]=I,UserInputState =(c==("InputBegan"))and Enum.UserInputState .Begin or Enum.UserInputState .End }pcall(F,f,false)
end
end
end task.wait (.06)
end
end)
end
local
function h()I.busy =true I.lastSummon =os.clock ()KILL.spawn(
function()
local f,c=pcall(
function()
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
local E=f and f:FindFirstChild(("HumanoidRootPart"))
if not c or not E or c.Health <=0 then
return
end p(false)task.wait (.3)
if I.needMove then I.needMove =false I.moveN =(((I.moveN or 0))%6)+1
local f=math.rad (I.moveN *63)
local Y=14+I.moveN *4 c:MoveTo(E.Position +Vector3.new (math.cos (f)*Y,0,math.sin (f)*Y))
local F=os.clock ()
while os.clock ()-F<3 and c.Parent do task.wait (.1)
end
end
local Y=os.clock ()
while c.Parent and(c.FloorMaterial ==Enum.Material .Air and os.clock ()-Y<5)do task.wait (.1)
end
local b=z()
local d=y()
local o=nil
if not d then d,o=S.scan ()
if d then g(("Rift Key found by deep scan: ")..(tostring(d)..((" at ")..tostring(S.scanPath ))))
end
end
local V=(not d)and S.uiSlot ()or nil
local X=S.held (f,d)
if not X then
if not d and not V then g(("Rift Key not found in your inventory data (no item with 'rift' in its Id)"))
if os.clock ()-((I.dumpAt or-999))>60 then I.dumpAt =os.clock ()S.report (S.dump (o))
end
return
end
if d and not b then g(("Inventory_Engine EquipRequest remote not found"))
return
end
if V then g(("Rift Key found in hotbar slot ")..(V..(" (UI mode)")))
end
local E=F:FindFirstChild(("Inventory_Engine"))
local Y=E and E:FindFirstChild(("Remotes"))
local D=Y and Y:FindFirstChild(("HotbarBindRequest"))
local M=nil
local p={}
for f,c in ipairs({b,D})do
if c then p[#p+1]=KILL.track(c.OnClientEvent :Connect(
function(f)
if type(f)==("string")then M=f
end
end))
end
end
local s=V or S.slotOf (d)
local C=os.clock ()
while f:GetAttribute(("IsDrinking"))and os.clock ()-C<6 do task.wait (.1)
end
if not s then
local c=S.freeSlot ()g(("Rift Key is not in the hotbar. Free slot: ")..(tostring(c)..((", bind remote: ")..tostring(D~=nil))))
if D then
local I={
function()D:FireServer(d)
end,
function()D:FireServer(d,c)
end,
function()D:FireServer(c,d)
end}
for E=1,#I,1 do
if E>1 and not c then break
end pcall(I[E])
local Y=os.clock ()
while os.clock ()-Y<1.3 do task.wait (.1)s=S.slotOf (d)X=S.held (f,d)
if s or X then break
end
end
if s or X then g(("Bound to hotbar slot ")..(tostring(s)..((" (variant ")..(E..(")")))))break
end
if M==("full")then break
end
end
end
if not s and not X then g(M==("full")and ("Hotbar is full: free one slot (2-9) for Rift Key")or ("Could not bind Rift Key to the hotbar (server ignored the request)"))
end
end
if not X then
local I=S.snap (f)
for E=1,8,1 do X=S.heldNew (f,d,I)
if X then break
end
if c.Health <=0 then
return
end
local Y=E%4
if Y==1 then
if d and b then b:FireServer(d)
end
elseif Y==2 and s then S.press (s)
elseif Y==3 and s then S.silentSlot (s)
else
local f=l:FindFirstChildOfClass(("Backpack"))
if f then
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))and((a(I)or I:GetAttribute(("InventorySerial"))==d))then pcall(
function()c:EquipTool(I)
end)break
end
end
end
end
local F=os.clock ()
while os.clock ()-F<2 do task.wait (.1)X=S.heldNew (f,d,I)
if X then break
end
end
if X then break
end
end
end
for f,c in ipairs(p)do c:Disconnect()
end
if not X then
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then c[#c+1]=I.Name 
end
end g(M==("full")and ("Hotbar full (1 weapon + 8 items): free one slot for Rift Key")or M==("in_use")and ("Rift Key: item is in use right now")or(("Can't equip Rift Key (slot ")..(tostring(s)..(("), in hands: ")..((#c>0 and table.concat (c,(", "))or ("nothing")))))))
return
end
end task.wait (.4)X:Activate()
local D=os.clock ()
local M=false
while os.clock ()-D<5 do task.wait (.1)
if H(E,70)then break
end
if X.Parent ~=f and os.clock ()-D>2 then break
end
if not M and os.clock ()-D>2.2 then M=true
local f=F:FindFirstChild(("Quest_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
local I=c and c:FindFirstChild(("MageRiftSummon"))
if I then I:FireServer()
end
end
end
if H(E,70)then g(("Rift placed: stay in the circle"))p(true)
else g(("Rift did not open (see game message)"))
end
local s=I.weaponSerial 
if s and b then
local c=false
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))and I:GetAttribute(("InventorySerial"))==s then c=true
end
end
if not c then b:FireServer(s)
end
end
end)
if not f then g(("Summon error: ")..tostring(c))
end I.busy =false
end)
end
local
function u()
local f=l.Character 
local c=f and f:FindFirstChild(("HumanoidRootPart"))
if not C.VXEnabled or not c then S.Active ,I.airborne =false,false I.lastLabel ,I.noBossAt ,I.riftWaitAt =nil,nil,nil I.stillSince ,I.flyAt =nil,nil
return
end
local E=f:FindFirstChildOfClass(("Tool"))
if E and(not a(E)and E:GetAttribute(("WeaponId"))~=nil)then
local f=E:GetAttribute(("InventorySerial"))
if type(f)==("string")then I.weaponSerial =f
end
end
local F=X()
local b=D(F)
if F and b then I.noBossAt ,I.riftWaitAt =nil,nil I.stillSince ,I.flyAt =nil,nil p(true)M(F,b)
local f=S.Starfall ()
if f then I.airborne =false
end S.Active =true
if f then Y(S.sf .retreat and ("Starfall: flying to the safe zone")or ("Starfall: hitting Vex to break the channel"))
elseif I.airborne then Y(("Vex is flying: waiting"))
else Y(("Vex is on the ground: attacking"))
end
return
end S.Active ,I.airborne =false,false
local d=os.clock ()I.noBossAt =I.noBossAt or d
if not C.VXAutoRift then Y(("Waiting for Archmage Vex"))
return
end
if I.busy or d-I.noBossAt <5 then
return
end
if R(c)then Y(("Waiting for Archmage Vex"))
return
end
local o=H(c,70)
if o then I.riftWaitAt =I.riftWaitAt or d
if d-I.riftWaitAt <45 then p(true)Y(("Rift (")..(o..("): waiting")))
return
end
else I.riftWaitAt =nil
end
if d-I.lastSummon <8 then
return
end h()
end KILL.spawn(
function()
while task.wait (.1)do pcall(u)
end
end)
local
function J(c)C.VXEnabled =c s()I.lastLabel ,I.airborne ,I.noBossAt =nil,false,nil
if c then
if not C.AutoAttackEnabled then L(true)j(("AutoAttackEnabled"),true)
end
else S.Active =false fd()
end f:Notify({Title =("Archmage Vex");
[("Content")]=c and ("Activated (works while Vex is alive)")or ("Deactivated");
[("Duration")]=2})
end
function Z.Vex(f)J(f)j(("VXEnabled"),f)
end
return{applyVex =J;
[("vxClampH")]=c}
end))()cd=c.applyVex Id=c.vxClampH 
end
