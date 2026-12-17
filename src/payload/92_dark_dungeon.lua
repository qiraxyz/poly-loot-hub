-- 92_dark_dungeon: Dark Dungeon auto farm
local Yd,Fd do
local c=((
function()
local
function c(f)
return math.clamp (tonumber(f)or 0,-10,20)
end
local I={}I.KEY_OPEN =3.65 I.SCAN =700 I.HEIGHT ={dog =("DKHeightDog"),spider =("DKHeightSpider");
[("hound")]=("DKHeightHound"),boss =("DKHeightBoss")}I.TITLE ={dog =("Shadow Dog"),spider =("Jumping Spider"),hound =("Hellhound");
[("boss")]=("Voodoo Doll")}
local E={goal =nil;
[("goalY")]=nil,face =nil,targetY =nil;
[("stop")]=0;
[("lastDir")]=nil,lastLabel =nil,lastLabelAt =0,lock =nil;
[("openAt")]=nil,reachedAt =nil,wayOut =false,wall =nil,wallScanAt =0}
local
function Y(f)
local c=os.clock ()
if f~=E.lastLabel and c-E.lastLabelAt >1.5 then E.lastLabel ,E.lastLabelAt =f,c
end
end
local
function o()E.lock ,E.openAt ,E.reachedAt =nil,nil,nil E.wayOut ,E.wall =false,nil O()
end
local
function V()
return l:GetAttribute(("DungeonRun"))~=nil and(l:GetAttribute(("HDRun"))==nil and l:GetAttribute(("DraculaCastleRun"))==nil)
end
local
function X(f)
local c=((tostring(f:GetAttribute(("Animal"))or (""))..((" ")..f.Name ))):lower()
if c:find(("effigy"),1,true)then
return ("effigy")
end
if c:find(("voodoo"),1,true)then
return ("boss")
end
if c:find(("shadow"),1,true)then
return ("dog")
end
if c:find(("jumping"),1,true)then
return ("spider")
end
if c:find(("hellhound"),1,true)or c:find(("hell hound"),1,true)then
return ("hound")
end
return nil
end
local
function D(f)
local c,E,Y={},{},{}
local
function F(F)
if Y[F]then
return
end Y[F]=true
if not((F:IsA(("Model"))and F.Parent ))then
return
end
if((tonumber(F:GetAttribute(("Health")))or 0))<=0 or F:GetAttribute(("_Dying"))then
return
end
local b=X(F)
if not b then
return
end
local l=(F:GetPivot()).Position 
if(Vector3.new (l.X -f.X ,0,l.Z -f.Z )).Magnitude >I.SCAN then
return
end
if b==("effigy")then table.insert (E,{m =F,p =l})
else table.insert (c,{m =F,kind =b;
[("p")]=l})
end
end
local l=workspace:FindFirstChild(("Animal_Live"))
local d=l and l:FindFirstChild(("Aggressors"))
if d then
for f,c in ipairs(d:GetChildren())do F(c)
end
end
for f,c in ipairs(b:GetTagged(("Mob")))do F(c)
end
return c,E
end
local
function M(f,c)
local I=tonumber(f:GetAttribute(("_GroundY")))
if I then
return I
end
local E=RaycastParams.new ()E.FilterType =Enum.RaycastFilterType .Exclude 
local Y={f}
if l.Character then table.insert (Y,l.Character )
end
local F=workspace:FindFirstChild(("Animal_Live"))
if F then table.insert (Y,F)
end E.FilterDescendantsInstances =Y
local b=workspace:Raycast(c+Vector3.new (0,2,0),Vector3.new (0,-300,0),E)
return b and b.Position .Y or c.Y 
end
local
function p(f)
local c=f:GetAttribute(("Owner"))
if c==nil then
return true
end
local I=tostring(c)
return I==l.Name or I==l.DisplayName or I==tostring(l.UserId )
end
local
function a(f,c)
local I=l.Character 
if I then
for f,c in ipairs(b:GetTagged(("CobraAttackVisual")))do
if c:IsA(("BasePart"))and(c.Parent and c:GetAttribute(("CobraVFXKind"))==("VoodooEffigy"))then
local f=c:FindFirstChild(("Target"))
if f and(f:IsA(("ObjectValue"))and f.Value ==I)then
local f=c:FindFirstChild(("Effigy"))
local I=f and(f:IsA(("ObjectValue"))and f.Value )or nil
if I and I.Parent then
local f=tonumber(I:GetAttribute(("_HitsLeft")))or tonumber(c:GetAttribute(("Hits")))or 1
if f>0 then
return(I:GetPivot()).Position 
end
else
return c.Position 
end
end
end
end
end
for f,I in ipairs(f)do
if p(I.m )then
local f=tonumber(I.m :GetAttribute(("_HitsLeft")))
if((f==nil or f>0))and((I.p -c)).Magnitude <=150 then
return I.p 
end
end
end
return nil
end
local
function t(f)
local c=E.wall 
if not((c and c.Parent ))then c=nil
if os.clock ()-E.wallScanAt >2 then E.wallScanAt =os.clock ()c=workspace:FindFirstChild(("ExitWall"),true)E.wall =c
end
end
if not c then
return nil
end
local I
if c:IsA(("BasePart"))then I=c.Position 
elseif c:IsA(("Model"))then I=(c:GetPivot()).Position 
end
if I and((I-f)).Magnitude <=800 then
return I
end
return nil
end
local
function P()
local f=l.Character 
local F=f and f:FindFirstChild(("HumanoidRootPart"))
if not C.DKEnabled or not F or not V()then w.Active =false E.lastLabel =nil
return
end w.Active =true E.goal ,E.goalY ,E.face ,E.targetY ,E.stop =nil,nil,nil,nil,0
local b=F.Position 
local d,o=D(b)
if C.DKEffigy then
local f=a(o,b)
if f then O()E.goal =Vector3.new (f.X ,0,f.Z )E.face =f E.targetY =f.Y +c(C.DKHeightEffigy )Y(("Voodoo Effigy: breaking it"))
return
end
end
local X,p,s=nil,nil,math.huge 
for f,c in ipairs(d)do
local I=(Vector3.new (c.p .X -b.X ,0,c.p .Z -b.Z )).Magnitude 
if c.kind ==("boss")then p=c
end
if I<s then X,s=c,I
end
end X=p or X
if X then O()
local f=c(C[I.HEIGHT [X.kind ]])
local F=C.DKRelTarget and X.p .Y or M(X.m ,X.p )E.targetY =F+f E.goal =Vector3.new (X.p .X ,0,X.p .Z )E.face =X.p Y(("%s: height %d"):format(I.TITLE [X.kind ],f))
return
end
local Z=u()
if type(Z)==("table")then E.goal =Vector3.new (Z.pos .X ,0,Z.pos .Z )E.goalY =Z.pos .Y +2 E.stop =1 J(Z)Y(("Collecting drops"))
return
elseif Z==("wait")then E.goalY =b.Y 
return
end
if E.wayOut and C.DKAutoRepeat then E.goalY =b.Y 
return
end
if E.wayOut then
local f=t(b)
if f then E.goal =Vector3.new (f.X ,0,f.Z )E.goalY =f.Y E.stop =1 Y(("Flying to the exit wall"))
return
end
end
if C.DKAutoAdvance and(E.lock and(E.openAt and os.clock ()>=E.openAt ))then
local f=E.lock 
local c=(Vector3.new (f.X -b.X ,0,f.Z -b.Z )).Magnitude 
if not E.reachedAt and c<6 then E.reachedAt =os.clock ()
end
if E.reachedAt then
local c=30+12*math.min (os.clock ()-E.reachedAt ,6)E.goal =Vector3.new (f.X +c,0,f.Z )
else E.goal =Vector3.new (f.X -4,0,f.Z )
end E.goalY =f.Y E.stop =1 Y(("Room cleared: flying to the next room"))
return
end E.goalY =b.Y 
end
function w.Step(f,c)c=math.clamp (tonumber(C.DKSpeed )or 35,5,40)
local I=f.Position 
local Y=E.goalY or E.targetY 
if not Y then
return nil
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
if E.face and C.DKProne then o=CFrame.lookAt (I,I+l)*CFrame.Angles (-math.pi /2,0,0)
elseif E.face and C.DKFace then o=CFrame.lookAt (I,I+l)
end
local V=b+Vector3.new (0,F,0)
if V.Magnitude >c then V=V.Unit *c
end
return V,o
end KILL.spawn(
function()
while task.wait (.1)do pcall(P)
if w.Active then pcall(U)
end
end
end)
local
function y(c)C.DKEnabled =c s()E.lastLabel =nil
if c then U()
if not C.AutoAttackEnabled then L(true)j(("AutoAttackEnabled"),true)
end
else w.Active =false K.farmNoclip (("DK"),false)fd()
end f:Notify({Title =("Dark Dungeon"),Content =c and ("Activated (works inside the Dark Dungeon)")or ("Deactivated");
[("Duration")]=2})
end
function Z.DarkFarm(f)y(f)j(("DKEnabled"),f)
end KILL.spawn(
function()
while task.wait (.2)do
local f=C.DKEnabled and(C.DKNoclip and w.Active )pcall(K.farmNoclip ,("DK"),f and true or false)
end
end)KILL.spawn(
function()
local f=F:WaitForChild(("Dungeon_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local Y=c and c:WaitForChild(("Scene"),10)
if not Y then
return
end KILL.track(Y.OnClientEvent :Connect(
function(f,c)c=type(c)==("table")and c or{}
if f==("arrive")or f==("left")or f==("failed")or f==("exit")or f==("descend")then o()
elseif f==("room")then E.lock ,E.openAt ,E.reachedAt =nil,nil,nil
elseif f==("unlock")then
if typeof(c.lock )==("Vector3")then
local f=workspace:GetServerTimeNow()
local Y=(math.max (0,((tonumber(c.startsAt )or f))-f)+I.KEY_OPEN )+.3 E.lock =c.lock E.openAt =os.clock ()+Y E.reachedAt =nil
if c.final then E.wayOut =true
end
end
elseif f==("wayout")then E.wayOut =true
end
end))
end)
return{applyDarkFarm =y,dkClampH =c}
end))()Yd=c.applyDarkFarm Fd=c.dkClampH 
end do
local f=((
function()do
local f={keys ={},pickKey =nil;
[("pick")]=nil}
local fMag={keys ={},pickKey =nil,pick =nil}
local c={[("Vex (Archmage)")]={("mageboss");
("archmage");
("vex")},[("Captain Blackpowder")]={("piratecaptain");
("blackpowder")};
[("Abyssor (Kraken)")]={("kraken"),("abyssor")};
[("Pumpkin Golem")]={("golem")};
[("Headless Horseman")]={("horseman")};
[("Living Pumpkin")]={("livingpumpkin")};
[("Triple Head Cobra")]={("triplecobra");
("tripleheadcobra")}}
local I={MageBoss =true,PirateCaptain =true;
[("Kraken")]=true}
local
function E(f)
if type(f)~=("string")then
return ("")
end
return((f:lower()):gsub(("[%s_%-]"),("")))
end
local
function Y(st,I)
if type(I)~=("table")then
return nil
end
local Y={}
local seen={}
for k,v in pairs(I)do
local nm=nil
if v==true then nm=k
elseif type(v)==("string")then nm=v
elseif type(v)==("table")then nm=v.Title or v.Name or v.Value
end
if nm~=nil then
nm=tostring(nm)
if not seen[nm]then seen[nm]=true Y[#Y+1]=nm
end
end
end
if#Y==0 then
return nil
end table.sort (Y)
local F=table.concat (Y,("|"))
if st.pickKey ~=F then st.pickKey =F
local I={list ={};
[("other")]=false}
for f,Y in ipairs(Y)do
if Y==("Other enemies")then I.other =true
elseif c[Y]then I.list [#I.list +1]={keys =c[Y],sub =true}
else I.list [#I.list +1]={keys ={E(Y)},sub =false}
end
end st.pick =I
end
return st.pick 
end
local
function F(f,c)
if not c then
return true
end
local Y=E(f:GetAttribute(("Animal")))
local F=f:GetAttribute(("CharacterId"))
local b=E(F)
local l=E(f.Name )
for f,c in ipairs(c.list )do
for f,I in ipairs(c.keys )do
if c.sub then
if Y:find(I,1,true)or b:find(I,1,true)or l:find(I,1,true)then
return true
end
elseif Y==I or b==I or l==I then
return true
end
end
end
if c.other and(Y==("")and not((type(F)==("string")and I[F])))then
return true
end
return false
end Z.CastFilter =
function(ent)
return F(ent,Y(f,C.CastPick ))
end
Z.MagnetFilter =
function(ent)
return F(ent,Y(fMag,C.MagnetPick ))
end
end
return{}
end))()
end do
local f=((
function()do
local f={items ={},folder =nil}
local c={{tag =("MageRift");
[("on")]=("EspVex"),col =("EspVexCol");
[("dc")]=("36E07A");
[("words")]={("vex"),("archmage"),("mage")}};
{tag =("KrakenRift");
[("on")]=("EspKraken");
[("col")]=("EspKrakenCol"),dc =("2F8CFF"),words ={("abyssor"),("kraken")}}}
local
function E(f,c)
local I=F:FindFirstChild(("Map_Engine"))
local E=I and I:FindFirstChild(("Landmarks"))
if E then
local I,Y=nil,math.huge 
for E,F in ipairs(E:GetChildren())do
if F:IsA(("Vector3Value"))and F:GetAttribute(("Rift"))==true then
local E=((F.Name ..((" ")..(tostring(F:GetAttribute(("Name")))..((" ")..(tostring(F:GetAttribute(("Label")))..((" ")..(tostring(F:GetAttribute(("Blurb")))..((" ")..tostring(F:GetAttribute(("RiftBoss")))))))))))):lower()
local b=false
for f,c in ipairs(f.words )do
if E:find(c,1,true)then b=true break
end
end
if b and(f.tag ==("MageRift")and((E:find(("abyssor"),1,true)or E:find(("kraken"),1,true))))then b=false
end
if b then
local f=(Vector3.new (F.Value .X -c.X ,0,F.Value .Z -c.Z )).Magnitude 
if f<Y then Y,I=f,F.Value 
end
end
end
end
if I then
return I
end
local F=E:FindFirstChild(f.tag )
if F and F:IsA(("Vector3Value"))then
return F.Value 
end
end
return nil
end
local
function Y(f,c)
local I=((tostring(f or (""))):gsub(("[^%x]"),("")))
if#I~=6 then I=c
end
return I
end
local
function o(f)
return Color3.fromRGB (tonumber(f:sub(1,2),16),tonumber(f:sub(3,4),16),tonumber(f:sub(5,6),16))
end
local
function V()
if f.folder and f.folder .Parent then
return f.folder 
end
local c=Instance.new (("Folder"))c.Name =("kw_portal_esp")
local I=pcall(
function()c.Parent =(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not I or not c.Parent then pcall(
function()c.Parent =l:FindFirstChildOfClass(("PlayerGui"))
end)
end f.folder =c
return c
end
local
function X(c)
local I=f.items [c]
if not I then
return
end f.items [c]=nil pcall(
function()I.hl :Destroy()
end)
end
local
function D()
for f in pairs(f.items )do X(f)
end
if f.folder then pcall(
function()f.folder :Destroy()
end)f.folder =nil
end
end
local
function M(f)
local c=f:FindFirstChild(("Origin"))
if c and c:IsA(("BasePart"))then
return c.Position 
end
if f:IsA(("BasePart"))then
return f.Position 
end
if f:IsA(("Model"))then
return(f:GetPivot()).Position 
end
return nil
end
local
function p(c,I)
local E=f.items [I]
if not E then
local c=Instance.new (("Highlight"))c.Name =("kw_esp_hl")c.Adornee =I c.DepthMode =Enum.HighlightDepthMode .AlwaysOnTop c.FillTransparency =1 c.OutlineTransparency =0 c.Parent =V()E={hl =c}f.items [I]=E
end E.hl .OutlineColor =o(Y(C[c.col ],c.dc ))
end
local
function a()
if not C.EspPortals then
if next(f.items )or f.folder then D()
end
return
end
local I=l.Character 
local E=I and I:FindFirstChild(("HumanoidRootPart"))
local Y=E and E.Position or d.CFrame .Position 
local F=math.clamp (tonumber(C.EspDist )or 1000,100,5000)
local o={}
for f,c in ipairs(c)do
if C[c.on ]~=false then
for f,I in ipairs(b:GetTagged(c.tag ))do
if I.Parent and(I:IsDescendantOf(workspace)and(I:GetAttribute(("RiftState"))~=nil and not I:GetAttribute(("PortalGone"))))then
local f=M(I)
if f and((f-Y)).Magnitude <=F then o[I]=true p(c,I)
end
end
end
end
end
for f in pairs(f.items )do
if not o[f]then X(f)
end
end
end KILL.spawn(
function()
while task.wait (.25)do pcall(a)
end
end)KILL.spawn(
function()
while task.wait (2)do
if C.EspPortals or C.EspArrows then
local f=l.Character 
local I=f and f:FindFirstChild(("HumanoidRootPart"))
local Y=I and I.Position or d.CFrame .Position 
local F=math.clamp (tonumber(C.EspDist )or 1000,100,5000)
for f,c in ipairs(c)do
if C[c.on ]~=false then
local f,I=pcall(E,c,Y)
if f and(I and(Vector3.new (I.X -Y.X ,0,I.Z -Y.Z )).Magnitude <=F)then
local f=false
for c,E in ipairs(b:GetTagged(c.tag ))do
if E.Parent and E:IsDescendantOf(workspace)then
local c=M(E)
if c and(Vector3.new (c.X -I.X ,0,c.Z -I.Z )).Magnitude <150 then f=true break
end
end
end
if not f then pcall(
function()l:RequestStreamAroundAsync(I,5)
end)
end
end
end
end
end
end
end)
local t={gui =nil;
[("items")]={},targets ={},lm ={},scanAt =0,conn =nil}
local P={("Vex");
("Abyssor")}
local
function L()
for f in pairs(t.items )do t.items [f]=nil
end t.targets ={}
if t.gui then pcall(
function()t.gui :Destroy()
end)t.gui =nil
end
end
local
function y()
if t.gui and t.gui .Parent then
return t.gui 
end
local f=Instance.new (("ScreenGui"))f.Name =("kw_portal_arrows")f.ResetOnSpawn =false f.IgnoreGuiInset =true f.DisplayOrder =50
local c=pcall(
function()f.Parent =(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not c or not f.Parent then pcall(
function()f.Parent =l:FindFirstChildOfClass(("PlayerGui"))
end)
end t.gui =f
return f
end
local
function z(f)
local c=t.items [f]
if c and(c.arrow .Parent and c.lbl .Parent )then
return c
end
local I=y()
local E=Instance.new (("TextLabel"))E.Name =("kw_arrow")E.AnchorPoint =Vector2.new (.5,.5)E.Size =UDim2.fromOffset (34,34)E.BackgroundTransparency =1 E.Text =("▲")E.Font =Enum.Font .GothamBold E.TextSize =30 E.TextStrokeTransparency =.3 E.TextStrokeColor3 =Color3.new (0,0,0)E.Visible =false E.Parent =I
local Y=Instance.new (("TextLabel"))Y.Name =("kw_arrow_lbl")Y.AnchorPoint =Vector2.new (.5,.5)Y.Size =UDim2.fromOffset (90,16)Y.BackgroundTransparency =1 Y.Font =Enum.Font .GothamBold Y.TextSize =13 Y.TextStrokeTransparency =.3 Y.TextStrokeColor3 =Color3.new (0,0,0)Y.Visible =false Y.Parent =I c={arrow =E;
[("lbl")]=Y}t.items [f]=c
return c
end
local
function q()
local f=l.Character 
local I=f and f:FindFirstChild(("HumanoidRootPart"))
local Y=I and I.Position or d.CFrame .Position 
local F=math.clamp (tonumber(C.EspArrowD )or 15000,500,20000)
local o=tick()
local V={}
for f,c in ipairs(c)do
if C[c.on ]~=false then
local I,l=nil,math.huge 
for f,c in ipairs(b:GetTagged(c.tag ))do
if c.Parent and(c:IsDescendantOf(workspace)and(c:GetAttribute(("RiftState"))~=nil and not c:GetAttribute(("PortalGone"))))then
local f=M(c)
if f then
local c=((f-Y)).Magnitude 
if c<l then l,I=c,f
end
end
end
end
if I then
if l<=F then V[f]={pos =I,flat =false}
end
else
local I=t.lm [f]
if not I or o-I.at >=1 then
local F,b=pcall(E,c,Y)I={at =o,pos =F and b or nil}t.lm [f]=I
end
if I.pos and(Vector3.new (I.pos .X -Y.X ,0,I.pos .Z -Y.Z )).Magnitude <=F then V[f]={pos =Vector3.new (I.pos .X ,Y.Y ,I.pos .Z );
[("flat")]=true}
end
end
end
end t.targets =V
end
local
function H()
if not C.EspArrows then
if t.gui then L()
end
return
end
local f=tick()
if f-t.scanAt >=.25 then t.scanAt =f pcall(q)
end
local I=d.ViewportSize 
local E,F=I.X /2,I.Y /2
local b=math.clamp (tonumber(C.EspArrowR )or 90,40,300)
local l=d.CFrame 
local V=l.Position 
for f,c in ipairs(c)do
local I=t.targets [f]
local X=t.items [f]
if not I then
if X then X.arrow .Visible =false X.lbl .Visible =false
end
else X=z(f)
local D=l:PointToObjectSpace(I.pos )
local M,p=d:WorldToViewportPoint(I.pos )
if p and((Vector2.new (M.X ,M.Y )-Vector2.new (E,F))).Magnitude <40 then X.arrow .Visible =false X.lbl .Visible =false
else
local l=Vector2.new (D.X ,-D.Y )
if l.Magnitude <.001 then l=Vector2.new (0,-1)
else l=l.Unit 
end
local d=o(Y(C[c.col ],c.dc ))
local M=I.flat and(Vector3.new (I.pos .X -V.X ,0,I.pos .Z -V.Z )).Magnitude or((I.pos -V)).Magnitude X.arrow .Position =UDim2.fromOffset (E+l.X *b,F+l.Y *b)X.arrow .Rotation =math.deg (math.atan2 (l.X ,-l.Y ))X.arrow .TextColor3 =d X.arrow .Visible =true X.lbl .Position =UDim2.fromOffset (E+l.X *((b+26)),F+l.Y *((b+26)))X.lbl .Text =P[f]..((" ")..math.floor (M+.5))X.lbl .TextColor3 =d X.lbl .Visible =true
end
end
end
end t.conn =KILL.track(I.RenderStepped :Connect(
function()pcall(H)
end))
function Z.PortalEsp(f)C.EspPortals =f and true or false s()
if not C.EspPortals then pcall(D)
end j(("EspPortals"),C.EspPortals )
end
function Z.PortalArrows(f)C.EspArrows =f and true or false s()
if not C.EspArrows then pcall(L)
end j(("EspArrows"),C.EspArrows )
end
end
return{}
end))()
end
