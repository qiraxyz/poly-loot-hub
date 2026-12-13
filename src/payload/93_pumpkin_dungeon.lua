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
end do
local c=((
function()do
local c=game:GetService(("RunService"))
local I=game:GetService(("UserInputService"))
local E=game:GetService(("GuiService"))
local Y={conn =nil;
[("root")]=nil;
[("flakes")]={},stars ={},parts ={};
[("frost")]={};
[("ic")]={};
[("last")]=0;
[("added")]={};
[("warned")]=false}
local F={("Accent");
("Dialog"),("Outline"),("Text"),("Placeholder"),("Background"),("Button");
("Icon")}
local b={Frost ={Accent =("#3A9BDC");
[("Dialog")]=("#F5FAFE"),Outline =("#A9CBE3");
[("Text")]=("#17324A"),Placeholder =("#4F7391");
[("Background")]=("#E8F3FB");
[("Button")]=("#D6E9F7"),Icon =("#3A9BDC");
[("flake")]=("#8FBCE0");
[("cap")]=("#FFFFFF");
[("rim")]=("#7FB8E0")},Polar ={Accent =("#4FD1E8"),Dialog =("#132740"),Outline =("#23405F");
[("Text")]=("#E4F1FF");
[("Placeholder")]=("#7FA3C4");
[("Background")]=("#0E1B2E"),Button =("#132740"),Icon =("#4FD1E8");
[("flake")]=("#DFF3FF");
[("cap")]=("#EAF6FF"),rim =("#7FB8E0")},Cozy ={Accent =("#D8453B"),Dialog =("#2E1C1C"),Outline =("#4A2A2A");
[("Text")]=("#FBEFE3");
[("Placeholder")]=("#C9A58F"),Background =("#241616");
[("Button")]=("#2E1C1C"),Icon =("#E8B450");
[("flake")]=("#FFF6EA"),cap =("#FFF6EA"),rim =("#E8B450")}}
local
function l()
local c=Z.Win 
local I=c and c.UIElements 
local E=I and I.Main 
if typeof(E)==("Instance")and E:IsA(("GuiObject"))then
return E
end
local Y=f.ScreenGui 
if Y then
for f,c in ipairs(Y:GetDescendants())do
if c:IsA(("Frame"))and c.Name ==("Main")then
return c
end
end
end
return nil
end
local
function d(c)
local I=b[c]or b.Polar 
local E=("kw_")..((b[c]and c or ("Polar")))pcall(
function()
if not Y.added [E]then
local c={Name =E}
for f,E in ipairs(F)do c[E]=Color3.fromHex (I[E])
end f:AddTheme(c)Y.added [E]=true
end f:SetTheme(E)
end)
return I
end
local
function o()
if Y.conn then pcall(
function()Y.conn :Disconnect()
end)Y.conn =nil
end
for f,c in ipairs(Y.ic )do pcall(
function()c:Disconnect()
end)
end Y.ic ={}
if Y.root then pcall(
function()Y.root :Destroy()
end)Y.root =nil
end
for f,c in ipairs(Y.frost )do
for f,c in ipairs(c.cn or{})do pcall(
function()c:Disconnect()
end)
end
if c.ov then pcall(
function()c.ov :Destroy()
end)
end
end Y.flakes ,Y.stars ,Y.parts ,Y.frost ={},{},{},{}
end
local
function V(f,c)
local I=Instance.new (("UICorner"))I.CornerRadius =c I.Parent =f
end
local
function X(c)
local F=Y.root 
local b=F and F.Parent 
if not b or b.Visible ==false then
return nil
end
local l=f.ScreenGui 
local d
if c.UserInputType ==Enum.UserInputType .Touch then d=Vector2.new (c.Position .X ,c.Position .Y )
else d=I:GetMouseLocation()
if not((l and l.IgnoreGuiInset ))then d=d-E:GetGuiInset()
end
end
local o=l and l:FindFirstChildOfClass(("UIScale"))
local V=o and o.Scale or 1
local X=((d-F.AbsolutePosition ))/V
local D=F.AbsoluteSize /V
if X.X <0 or X.Y <0 or X.X >D.X or X.Y >D.Y then
return nil
end
return X
end
local
function D(f,c,I)
local E=Y.root 
if not E then
return
end
for c=1,c,1 do
if#Y.parts >=60 then break
end
local F=2+math.random (0,3)
local b=Instance.new (("Frame"))b.BackgroundColor3 =I b.BorderSizePixel =0 b.Size =UDim2.fromOffset (F,F)b.Position =UDim2.fromOffset (f.X ,f.Y )b.ZIndex =54 V(b,UDim.new (1,0))b.Parent =E Y.parts [#Y.parts +1]={o =b,x =f.X ;
[("y")]=f.Y ,vx =((math.random ()-.5))*70,vy =-20+math.random ()*40,life =0;
[("max")]=.6+math.random ()*.5}
end
end
local
function M(f)
local c=Z._tabs or{}
local I=Color3.fromHex (f.cap )
for f,c in ipairs(c)do
local E pcall(
function()E=c.UIElements .Main 
end)
if typeof(E)==("Instance")and E:IsA(("GuiObject"))then
local f=Instance.new (("Frame"))f.Name =("kwfrost")f.BackgroundColor3 =I f.BackgroundTransparency =.82 f.BorderSizePixel =0 f.Size =UDim2.fromScale (1,1)f.ClipsDescendants =true f.Active =false f.ZIndex =40 pcall(
function()f.Interactable =false
end)
local c=E:FindFirstChildOfClass(("UICorner"))
if c then(c:Clone()).Parent =f
end
local F=Instance.new (("UIGradient"))F.Rotation =25 F.Transparency =NumberSequence.new ({NumberSequenceKeypoint.new (0,.05),NumberSequenceKeypoint.new (.35,.55),NumberSequenceKeypoint.new (.6,.2),NumberSequenceKeypoint.new (1,.6)})F.Parent =f
local b=Instance.new (("UIStroke"))b.Color =I b.Thickness =1 b.Transparency =.5 b.Parent =f f.Parent =E
local l={b =E;
[("ov")]=f;
[("st")]=b,f =1;
[("idle")]=0;
[("hov")]=false;
[("cn")]={}}l.cn [1]=E.MouseEnter :Connect(
function()l.hov =true
end)l.cn [2]=E.MouseMoved :Connect(
function()l.hov =true
end)l.cn [3]=E.MouseLeave :Connect(
function()l.hov =false
end)Y.frost [#Y.frost +1]=l
end
end
end
local
function p(f)
for c,I in ipairs(Y.frost )do
if I.hov then I.idle =0 I.f =math.max (0,I.f -f*1.8)
else I.idle =I.idle +f
if I.idle >10 and I.f <1 then I.f =math.min (1,I.f +f*.3)
end
end I.ov .BackgroundTransparency =1-.18*I.f I.st .Transparency =1-.5*I.f 
end
end
local
function s(E,F,b)
local d=l()
if not d then
if not Y.warned then Y.warned =true pcall(
function()f:Notify({Title =("Winter"),Content =("Menu frame not found: theme only"),Duration =3})
end)
end
return
end
local o=Instance.new (("Frame"))o.Name =("fxl")o.BackgroundTransparency =1 o.BorderSizePixel =0 o.Size =UDim2.fromScale (1,1)o.ClipsDescendants =true o.Active =false o.ZIndex =50 pcall(
function()o.Interactable =false
end)
local s=d:FindFirstChildOfClass(("UICorner"))
if s then
local f=s:Clone()f.Parent =o
end
local a=Instance.new (("UIStroke"))a.Color =Color3.fromHex (E.rim )a.Thickness =1.5 a.Transparency =.45 a.Parent =o
local C=Color3.fromHex (E.flake )
for f=1,4,1 do
local c=Instance.new (("Frame"))c.BackgroundColor3 =C c.BorderSizePixel =0 c.Size =UDim2.fromOffset (3,3)c.Position =UDim2.new (.12+f*.17,0,0,6+((f%2))*6)c.ZIndex =53 V(c,UDim.new (1,0))c.Parent =o Y.stars [f]={o =c;
[("s")]=1.2+f*.45;
[("p")]=f*1.7}
end
for f=1,F,1 do
local c=math.random ()
local I=math.floor (7+c*13)
local E=Instance.new (("Frame"))E.BackgroundTransparency =1 E.BorderSizePixel =0 E.AnchorPoint =Vector2.new (.5,.5)E.Size =UDim2.fromOffset (I,I)E.ZIndex =52
local F=.55-c*.5
local b=I>=14 and 2 or 1
for f=0,2,1 do
local c=Instance.new (("Frame"))c.BackgroundColor3 =C c.BackgroundTransparency =F c.BorderSizePixel =0 c.AnchorPoint =Vector2.new (.5,.5)c.Position =UDim2.fromScale (.5,.5)c.Size =UDim2.new (1,0,0,b)c.Rotation =f*60 c.ZIndex =52 c.Parent =E
if I>=12 then
for f,I in ipairs({.2,.8})do
local E=Instance.new (("Frame"))E.BackgroundColor3 =C E.BackgroundTransparency =F E.BorderSizePixel =0 E.AnchorPoint =Vector2.new (.5,.5)E.Position =UDim2.fromScale (I,.5)E.Size =UDim2.new (.34,0,0,1)E.Rotation =60 E.ZIndex =52 E.Parent =c
local Y=E:Clone()Y.Rotation =-60 Y.Parent =c
end
end
end E.Parent =o Y.flakes [f]={o =E,x =math.random ();
[("y")]=math.random ();
[("v")]=.05+c*.14,s =.6+math.random ()*1.4,p =math.random ()*6.28;
[("r")]=((math.random ()-.5))*70,a =math.random ()*360}
end o.Parent =d Y.root =o pcall(M,E)
if b then Y.ic [1]=I.InputChanged :Connect(
function(f)
local c=f.UserInputType 
if c~=Enum.UserInputType .MouseMovement and c~=Enum.UserInputType .Touch then
return
end
local I=os.clock ()
if I-Y.last <.03 then
return
end
local E=X(f)
if not E then
return
end Y.last =I D(E,1+math.random (0,1),C)
end)Y.ic [2]=I.InputBegan :Connect(
function(f)
local c=f.UserInputType 
if c~=Enum.UserInputType .MouseButton1 and c~=Enum.UserInputType .Touch then
return
end
local I=X(f)
if I then D(I,12,C)
end
end)
end Y.conn =c.Heartbeat :Connect(
function(f)
local c=Y.root 
local I=c and c.Parent 
if not I or I.Visible ==false then
return
end
local E=os.clock ()pcall(p,f)
for c,I in ipairs(Y.flakes )do I.y =I.y +I.v *f
if I.y >1.03 then I.y =-0.03 I.x =math.random ()
end I.o .Position =UDim2.fromScale (I.x +math.sin (E*I.s +I.p )*.012,I.y )I.o .Rotation =I.a +E*I.r 
end
for f,c in ipairs(Y.stars )do c.o .BackgroundTransparency =.45+.45*math.sin (E*c.s +c.p )
end
for c=#Y.parts ,1,-1 do
local I=Y.parts [c]I.life =I.life +f
if I.life >=I.max then pcall(
function()I.o :Destroy()
end)table.remove (Y.parts ,c)
else I.vy =I.vy +140*f I.x =I.x +I.vx *f I.y =I.y +I.vy *f I.o .Position =UDim2.fromOffset (I.x ,I.y )I.o .BackgroundTransparency =I.life /I.max 
end
end
end)
end
function Z.GentianInit(c)o()
if c then
local f=d(C.WinTheme )
local c=math.clamp (math.floor (tonumber(C.WinSnow )or 18),0,40)pcall(s,f,c,C.WinFx ~=false)
else pcall(
function()f:SetTheme(("Dark"))
end)
end
end
end
return{}
end))()
end
