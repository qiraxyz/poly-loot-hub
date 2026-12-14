-- 93_pumpkin_dungeon: Pumpkin (Halloween) dungeon auto farm
local bd do
local c=((
function()
local c=83
local I=("HalloweenDungeon_Chain")
local E={bossName =nil,advanceAt =nil,gateInst =nil,advDir =nil;
[("reachedAt")]=nil,portalAt =nil,goal =nil,goalY =nil,face =nil;
[("targetY")]=nil,stop =0,lastProfile =nil,lastDir =nil}
local
function Y()E.bossName ,E.advanceAt ,E.gateInst =nil,nil,nil E.advDir ,E.reachedAt ,E.portalAt =nil,nil,nil E.idleSince ,E.sawMob ,E.roomMk ,E.fsReachedAt =nil,false,nil,nil O()
end
local V={("Mobs");
("Boss 1 · Pumpkin Golem");
("Boss 2 · Headless Horseman");
("Boss 3 · Living Pumpkin")}
local
function X(f)
if type(f)~=("string")then
return nil
end
local c=f:lower()
if c:find(("golem"))then
return 2
end
if c:find(("horseman"))then
return 3
end
if c:find(("pumpkin"))then
return 4
end
return nil
end
local
function D(f)
return X(f:GetAttribute(("Animal")))or X(f.Name )
end
local M={crow ={h =("DFHeightCrow");
[("p")]=("DFPrioCrow")};
[("bat")]={h =("DFHeightBat"),p =("DFPrioBat")};
[("mimic")]={h =("DFHeightMimic"),p =("DFPrioMimic")};
[("wraith")]={h =("DFHeightWraith");
[("p")]=("DFPrioWraith")}}
local
function p(f)
local c=(tostring(f:GetAttribute(("Animal"))or (""))):lower()
if c:find(("crow"))then
return M.crow 
end
if c:find(("bat"))then
return M.bat 
end
if c:find(("mimic"))then
return M.mimic 
end
if c:find(("wraith"))or c:find(("ghost"))then
return M.wraith 
end
return nil
end
local
function a(f)
local c=(({("DFHeight1"),("DFHeight2");
("DFHeight3");
("DFHeight4")}))[f]or ("DFHeight1")
return r(C[c])
end
local t,P={},0
local
function y()
if os.clock ()-P<1 then
return t
end P=os.clock ()
local f={}
local c=workspace:FindFirstChild(I)
if c then
for c,I in ipairs(c:GetChildren())do
local E=I:FindFirstChild(("HD_Markers"))
if E then table.insert (f,E)
end
if I:IsA(("Folder"))then
for c,I in ipairs(I:GetChildren())do
local E=I:FindFirstChild(("HD_Markers"))
if E then table.insert (f,E)
end
end
end
end
end t=f
return f
end
local
function z(f)
for c,I in ipairs(y())do
if I.Parent then
local c=I:GetAttribute(("WestX"))
local E=I:GetAttribute(("EastX"))or I:GetAttribute(("GateX"))
local Y=I:GetAttribute(("ZMin"))
local F=I:GetAttribute(("ZMax"))
if c and(E and(Y and(F and(f.X >=math.min (c,E)-3 and(f.X <=math.max (c,E)+3 and(f.Z >=Y-3 and f.Z <=F+3))))))then
return I
end
end
end
return nil
end
local
function q(f,c)
local I=tonumber(f:GetAttribute(("WestX")))
local E=tonumber(f:GetAttribute(("EastX"))or f:GetAttribute(("GateX")))
if not((I and E))then
return nil
end
local Y,F=tonumber(f:GetAttribute(("ZMin"))),tonumber(f:GetAttribute(("ZMax")))
local b=((Y and F))and((Y+F))*.5 or tonumber(f:GetAttribute(("LaneZ")))
if not b then
return nil
end
return Vector3.new (((I+E))*.5,c,b)
end
local H=0
local
function R(f)
if os.clock ()-H<3 then
return
end H=os.clock ()task.spawn (
function()pcall(
function()l:RequestStreamAroundAsync(f,2)
end)
end)
end
local
function g()
local f={}
local c=workspace:FindFirstChild(("Animal_Live"))
local I=c and c:FindFirstChild(("Aggressors"))
local E=I and I:GetChildren()or b:GetTagged(("Mob"))
for c,I in ipairs(E)do
if I:IsA(("Model"))and(I.Parent and(((tonumber(I:GetAttribute(("Health")))or 0))>0 and(not I:GetAttribute(("_Dying"))and((I:GetAttribute(("_DungeonRun"))~=nil or I:GetAttribute(("_DungeonRoom"))~=nil or I:GetAttribute(("_HDLevel"))~=nil)))))then table.insert (f,I)
end
end
return f
end
local
function h()
local f=l.Character 
local I=f and f:FindFirstChild(("HumanoidRootPart"))
if not C.DFEnabled or not I or l:GetAttribute(("HDRun"))==nil then A.Active =false
return
end A.Active =true
local Y=I.Position 
local F=z(Y)
local b=(F and tonumber(F:GetAttribute(("FloorY"))))or c
local d,M,s,t=nil,math.huge ,math.huge ,nil
for f,c in ipairs(g())do
local I=(c:GetPivot()).Position 
local E=(Vector3.new (I.X -Y.X ,0,I.Z -Y.Z )).Magnitude 
if D(c)then t=c
end
local F=p(c)
local b=F and((tonumber(C[F.p ])or 9))or 9
if b<M or(b==M and E<s)then d,M,s=c,b,E
end
end
local Z=t or d
if F and F~=E.roomMk then E.roomMk ,E.sawMob ,E.idleSince ,E.fsReachedAt =F,false,nil,nil
end
if Z then E.sawMob ,E.idleSince =true,nil
else E.idleSince =E.idleSince or os.clock ()
end
local j=X(l:GetAttribute(("HDBoss")))or X(E.bossName )or(t and D(t))or 1
local P
if j>1 and C.DFBossHeights then P=a(j)
else
local f=Z and p(Z)P=f and r(C[f.h ])or r(C.DFHeight1 )
end
local L=((j>1 and C.DFBossHeights ))and V[j]or(Z and tostring(Z:GetAttribute(("Animal"))or ("mob"))or ("idle"))
if L~=E.lastProfile then E.lastProfile =L
end
local y=b
if C.DFRelTarget and Z then y=(Z:GetPivot()).Position .Y 
elseif not F then y=Z and(Z:GetPivot()).Position .Y or(Y.Y -P)
end E.targetY =y+P E.stuck =false E.underFloor =F~=nil and Y.Y <b-.5
if C.DFUnstick and(Z and(Z.Parent and not D(Z)))then
local f=(Z:GetPivot()).Position 
local c=tonumber(Z:GetAttribute(("Health")))or 0
local I=(Vector3.new (f.X -Y.X ,0,f.Z -Y.Z )).Magnitude 
local F=os.clock ()
local b=E.watch 
if not b or b.mob ~=Z then b={mob =Z;
[("hp")]=c,t =F;
[("stuck")]=false}E.watch =b
end
if c<b.hp -.01 then b.t =F
end b.hp =c
if I>15 then b.t =F
end
if not b.stuck and F-b.t >=7 then b.stuck =true
end
if b.stuck then E.stuck =true E.targetY =f.Y +3
end
else E.watch =nil
end
if Z and(Z.Parent and C.AutoAttackEnabled )then
local f=(Z:GetPivot()).Position 
local c=tonumber(Z:GetAttribute(("Health")))or 0
local F=(Vector3.new (f.X -Y.X ,0,f.Z -Y.Z )).Magnitude 
local b=os.clock ()
local l=E.hw 
if not l or l.mob ~=Z then l={mob =Z,hp =c,t =b,fix =0}E.hw =l
end
if c<l.hp -.01 then l.t =b
end l.hp =c
if F>15 then l.t =b
end
if b-l.t >=4 and b-l.fix >=8 then l.fix ,l.t =b,b E.resyncUntil =b+2.5 pcall(
function()o:FireServer(0)
end)I.AssemblyLinearVelocity =Vector3.zero 
end
if E.resyncUntil and b<E.resyncUntil then E.stuck =true E.targetY =f.Y +3
end
else E.hw =nil
end E.goalY ,E.goal ,E.face =nil,nil,nil E.stop =0
local H=nil
if Z then O()
else H=u()
end
if Z then
local f=(Z:GetPivot()).Position E.goal =Vector3.new (f.X ,0,f.Z )E.face =f E.reachedAt =nil
elseif type(H)==("table")then E.goal =Vector3.new (H.pos .X ,0,H.pos .Z )E.goalY =H.pos .Y +2 E.stop =1 J(H)
elseif H==("wait")then
elseif E.portalAt and not C.DFAutoRepeat then E.goal =Vector3.new (E.portalAt .X ,0,E.portalAt .Z )E.goalY =E.portalAt .Y +3 E.stop =1
elseif E.advanceAt and os.clock ()>=E.advanceAt then
local f
if typeof(E.gateInst )==("Instance")and E.gateInst .Parent then f=(E.gateInst :GetPivot()).Position 
elseif F and(F:GetAttribute(("GateX"))and F:GetAttribute(("LaneZ")))then f=Vector3.new (F:GetAttribute(("GateX")),b,F:GetAttribute(("LaneZ")))
end
if f then
local c=Vector3.new (f.X -Y.X ,0,f.Z -Y.Z )
if not E.advDir then E.advDir =c.Magnitude >.1 and c.Unit or Vector3.new (1,0,0)
end
if c.Magnitude <8 then E.reachedAt =E.reachedAt or os.clock ()
end
local I=40+12*((E.reachedAt and(os.clock ()-E.reachedAt )or 0))
local F=f+E.advDir *I E.goal =Vector3.new (F.X ,0,F.Z )E.stop =1
end
elseif not E.advanceAt and F then
local f=E.idleSince and(os.clock ()-E.idleSince )or 0
local c=tonumber(F:GetAttribute(("GateX")))
local I=tonumber(F:GetAttribute(("WestX")))
local l=E.sawMob and((E.bossName and 25 or 10))or 45
local d=c and((Y.X -c))*((((I and c<I))and-1 or 1))>0
if d then
elseif c and(f>=l and not E.portalAt )then
local f=tonumber(F:GetAttribute(("LaneZ")))or Y.Z 
local l=Vector3.new (((I and c<I))and-1 or 1,0,0)
local d=Vector3.new (c-Y.X ,0,f-Y.Z )
if d.Magnitude <8 then E.fsReachedAt =E.fsReachedAt or os.clock ()
end
local o=math.min (40+12*((E.fsReachedAt and(os.clock ()-E.fsReachedAt )or 0)),150)
local V=Vector3.new (c,b,f)+l*o E.goal =Vector3.new (V.X ,0,V.Z )E.stop =1
else
local c=q(F,b)
if c then
if f>=1.5 then R(c)
end E.goal =Vector3.new (c.X ,0,c.Z )E.stop =3
end
end
end
end
function A.Step(f,c)
local I=f.Position 
local Y=E.goalY or E.targetY 
if not Y then
return nil
end
if E.stuck then c=math.clamp (c,5,10)
end
local F=math.clamp (((Y-I.Y ))*6,-c,c)
local b=Vector3.zero 
if E.goal then
local f=Vector3.new (E.goal .X -I.X ,0,E.goal .Z -I.Z )
local Y=f.Magnitude 
if Y>E.stop +.1 then b=f.Unit *math.min (c,((Y-E.stop ))*8)
end
end
local l=E.lastDir 
if E.face then
local f=Vector3.new (E.face .X -I.X ,0,E.face .Z -I.Z )
if f.Magnitude >1.5 then l=f.Unit 
end
elseif b.Magnitude >1 then l=b.Unit 
end
if not l then
local f=d.CFrame .LookVector 
local c=Vector3.new (f.X ,0,f.Z )l=c.Magnitude >.01 and c.Unit or Vector3.new (0,0,-1)
end E.lastDir =l
local o=nil
if C.DFProne then o=CFrame.lookAt (I,I+l)*CFrame.Angles (-math.pi /2,0,0)
elseif E.face and C.DFFace then o=CFrame.lookAt (I,I+l)
end
return b+Vector3.new (0,F,0),o
end task.spawn (
function()
while task.wait (.1)do pcall(h)
if A.Active then pcall(U)
end
end
end)
local
function T(c)C.DFEnabled =c s()E.lastProfile =nil
if c then U()
if not C.AutoAttackEnabled then L(true)j(("AutoAttackEnabled"),true)
end
else A.Active =false K.farmNoclip (("DF"),false)fd()
end f:Notify({Title =("Dungeon Farm"),Content =c and ("Activated (works inside the dungeon)")or ("Deactivated");
[("Duration")]=2})
end task.spawn (
function()
while task.wait (.2)do
local f=C.DFEnabled and(((C.DFNoclip or E.stuck or E.underFloor ))and A.Active )pcall(K.farmNoclip ,("DF"),f and true or false)
end
end)
function Z.DungeonFarm(f)T(f)j(("DFEnabled"),f)
end task.spawn (
function()
local f=F:WaitForChild(("HalloweenDungeon_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local I=c and c:WaitForChild(("Scene"),10)
if not I then
return
end I.OnClientEvent :Connect(
function(f,c)c=type(c)==("table")and c or{}
if f==("arrive")or f==("left")or f==("failed")or f==("exit")or f==("victory")then Y()
elseif f==("room")then E.advanceAt ,E.gateInst ,E.advDir ,E.reachedAt =nil,nil,nil,nil E.idleSince ,E.sawMob ,E.fsReachedAt =nil,false,nil E.bossName =c.boss and((c.title or ("boss")))or nil
elseif f==("boss")then E.bossName =c.name 
elseif f==("bossdown")then
elseif f==("gate")then
if c.open then
local f=workspace:GetServerTimeNow()
local I=((math.max (0,((tonumber(c.startsAt )or f))-f)+((tonumber(c.unseal )or 1)))+((tonumber(c.swing )or 2.2)))+.3 E.advanceAt =os.clock ()+I E.gateInst =c.gate E.advDir ,E.reachedAt =nil,nil
end
elseif f==("wayout")then E.bossName =nil E.portalAt =(typeof(c.at )==("Vector3"))and c.at or nil
end
end)
end)
return{applyDungeonFarm =T}
end))()bd=c.applyDungeonFarm 
end
