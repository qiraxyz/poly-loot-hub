-- 70_farm_utils: dungeon lock checks and farm noclip
local K={}
function K.locked()
return l:GetAttribute(("DungeonRun"))~=nil or l:GetAttribute(("HDRun"))~=nil or l:GetAttribute(("DraculaCastleRun"))~=nil
end K.fo ={}
function K.farmNoclip(f,c)K.fo [f]=c and true or false
local E=false
for f,c in pairs(K.fo )do
if c then E=true break
end
end
if E and not K.fnc then K.fnc =I.Stepped :Connect(
function()
local f=l.Character 
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c.CanCollide then c.CanCollide =false
end
end
end
end)
elseif not E and K.fnc then K.fnc :Disconnect()K.fnc =nil
end
end
function K.deny(c,I)C[I]=false pcall(j,I,false)
if os.clock ()-((K.denyAt or 0))>3 then K.denyAt =os.clock ()f:Notify({Title =c;
[("Content")]=("Not available inside a dungeon (full version only)"),Duration =3})
end
end
local
function T()
local f=l.Character 
if not f then
return
end
local c=f:FindFirstChild(("HumanoidRootPart"))
if not c then
return
end
if C.AntiKnockbackEnabled and(not K.locked ()and not C.FlyEnabled )then
local f=PhysicalProperties.new (C.AntiKnockbackDensity ,.3,.5,1,1)c.CustomPhysicalProperties =f
else c.CustomPhysicalProperties =nil
end
end
local
function akClear(hrp)
if not hrp then
return
end
for f,c in ipairs(hrp:GetChildren())do
if c:IsA(("BodyMover"))or c:IsA(("BodyVelocity"))or c:IsA(("BodyForce"))or c:IsA(("VectorForce"))or c:IsA(("LinearVelocity"))then pcall(c.Destroy,c)
end
end
end
local
function akHook(ch)
if K.ak then K.ak :Disconnect()K.ak =nil
end
local hrp=ch and(ch:FindFirstChild(("HumanoidRootPart"))or ch:WaitForChild(("HumanoidRootPart"),3))
if not hrp or not C.AntiKnockbackEnabled then
return
end
akClear(hrp)
K.ak =KILL.track(hrp.ChildAdded :Connect(
function(c)
if C.AntiKnockbackEnabled and not C.FlyEnabled and(c:IsA(("BodyMover"))or c:IsA(("BodyVelocity"))or c:IsA(("BodyForce"))or c:IsA(("VectorForce"))or c:IsA(("LinearVelocity")))then task.defer(pcall,c.Destroy,c)
end
end))
end
local
function i(c)
if c and K.locked ()then K.deny (("Anti Knockback"),("AntiKnockbackEnabled"))c=false
end
if c and C.FlyEnabled then c=false f:Notify({Title =("Anti Knockback");
[("Content")]=("Off while Fly is on"),Duration =2})task.defer (
function()j(("AntiKnockbackEnabled"),false)
end)
end C.AntiKnockbackEnabled =c s()T()
if c then
akHook(l.Character)
if not K.akChar then K.akChar =KILL.track(l.CharacterAdded :Connect(
function(ch)
if C.AntiKnockbackEnabled then task.defer(T)akHook(ch)
end
end))
end f:Notify({Title =("Anti Knockback"),Content =("Activated"),Duration =2})
else
if K.ak then K.ak :Disconnect()K.ak =nil
end
if K.akChar then K.akChar :Disconnect()K.akChar =nil
end f:Notify({Title =("Anti Knockback");
[("Content")]=("Deactivated");
[("Duration")]=2})
end
end
do
local adConns={}
local adLast=0
local adVfx={("telegraph"),("aoe"),("danger"),("warning"),("hitbox"),("slam"),("shockwave"),("meteor"),("strike"),("laser"),("beam"),("circle"),("ring"),("slash"),("blast")}
local
function adClearConns()
for _,cn in ipairs(adConns)do pcall(
function()cn:Disconnect()
end)
end
adConns={}
if not C.MagnetFarmEnabled then adClearPad()
end
end
local
function adTrack(cn)
if cn then adConns[#adConns+1]=KILL.track(cn)
end
return cn
end
local
function adIsRedHitbox(obj)
if not obj or not obj:IsA(("BasePart"))then
return false
end
if obj.Transparency >=.95 or obj.Size .Magnitude <1.5 then
return false
end
local ch=l.Character
if ch and obj:IsDescendantOf(ch)then
return false
end
local col=obj.Color
local isRed=col.R >.55 and col.G <.45 and col.B <.45
if isRed and not obj.CanCollide then
return true
end
if obj:GetAttribute(("CobraVFXKind"))~=nil or obj:GetAttribute(("Hitbox"))~=nil or obj:GetAttribute(("Damage"))~=nil then
return true
end
local nm=string.lower(obj.Name)
for _,kw in ipairs(adVfx)do
if string.find(nm,kw,1,true)then
return true
end
end
return false
end
local
function adGetRoot(model)
if not model then
return nil,nil
end
local hum=model:IsA(("Humanoid"))and model or model:FindFirstChildOfClass(("Humanoid"))
local m=hum and hum.Parent or model
local root=(m and(m:FindFirstChild(("HumanoidRootPart"))or(m:IsA(("Model"))and m.PrimaryPart)))or nil
return m,root,hum
end
local
function adIsAlive(m,hum)
if not m or not m.Parent or m==l.Character then
return false
end
if c:GetPlayerFromCharacter(m)then
return false
end
local hp=tonumber(m:GetAttribute(("Health")))
if(hp and hp<=0)or m:GetAttribute(("_Dying"))or(hum and hum.Health <=0)then
return false
end
return true
end
local
function adFindEnemyForHitbox(obj)
local cur=obj.Parent
while cur and cur~=workspace do
if b:HasTag(cur,("Mob"))or b:HasTag(cur,("Combatant"))then
local m,root,hum=adGetRoot(cur)
if root and adIsAlive(m,hum)then
return m,root
end
end
cur=cur.Parent
end
local pos=obj.Position
local bestRoot,bestM,bestD2=nil,nil,25*25
for _,tag in ipairs({("Mob"),("Combatant")})do
for _,item in ipairs(b:GetTagged(tag))do
local m,root,hum=adGetRoot(item)
if root and adIsAlive(m,hum)then
local d=root.Position -pos
local d2=d.X *d.X +d.Z *d.Z
if d2<bestD2 then bestD2=d2 bestRoot=root bestM=m
end
end
end
end
return bestM,bestRoot
end
local
function adGetHitboxDist(model,root,hitboxPart)
local half=root and(math.max(root.Size .X ,root.Size .Z )*.5)or 2
if model and model:IsA(("Model"))then
local ok,ext=pcall(model.GetExtentsSize,model)
if ok and typeof(ext)==("Vector3")then half=math.max(half,math.max(ext.X ,ext.Z )*.5)
end
end
local hbR=hitboxPart and(tonumber(hitboxPart:GetAttribute(("Radius")))or(math.max(hitboxPart.Size .X ,hitboxPart.Size .Z )*.5))or 0
local detectR=math.max(tonumber(C.AutoDodgeRadius)or 18,hbR+4,half+6)
local behindD=math.max(tonumber(C.AutoDodgeDist)or 12,half+hbR+3)
return detectR,math.clamp(behindD,4,40),hbR
end
local
function adTryStep(hrp,p,targetPos,excl)
local delta=Vector3.new(targetPos.X -p.X ,0,targetPos.Z -p.Z )
local mag=delta.Magnitude
if mag<=1 then
return nil
end
local dir=delta/mag
local rp=RaycastParams.new()
rp.FilterType =Enum.RaycastFilterType .Exclude
rp.FilterDescendantsInstances =excl
local res=workspace:Raycast(p,dir*mag,rp)
local step=res and math.max(0,(res.Position -p).Magnitude -2)or mag
return p+dir*step,step,mag
end
local adDashId=0
local adPad=nil
local
function adClearPad()
if adPad then pcall(adPad.Destroy,adPad)adPad=nil
end
end
local
function adUpdatePad(hrp,hum)
if not hrp or not hrp.Parent then adClearPad()
return
end
if not adPad or not adPad.Parent then
local p=Instance.new(("Part"))
p.Name =("arvelio_pad")
p.Size =Vector3.new(10,1.2,10)
p.Anchored =true
p.CanCollide =true
p.CanTouch =false
p.CanQuery =true
p.Transparency =1
p.Parent =workspace
adPad=p
end
local pos=hrp.Position
local hip=(hum and hum.HipHeight or 2)+(hrp.Size .Y *.5)+.6
adPad.CFrame =CFrame.new(pos.X ,pos.Y -hip,pos.Z )
if K.fo [("magnet")]or C.NoclipEnabled then
local v=hrp.AssemblyLinearVelocity
if v.Y <0 then hrp.AssemblyLinearVelocity =Vector3.new(v.X ,0,v.Z )
end
end
end
local
function adDashTo(ch,hrp,dest,lookPos)
adDashId=adDashId+1
local myId=adDashId
local p0=hrp.Position
local total=Vector3.new(dest.X -p0.X ,0,dest.Z -p0.Z ).Magnitude
if total<=1 then
return
end
local dur=math.clamp(total/65,.08,.22)
KILL.spawn(
function()
local elapsed=0
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
while elapsed<dur do
if adDashId~=myId or(not C.AutoDodgeEnabled and not C.MagnetFarmEnabled)or not hrp.Parent or not ch.Parent then
break
end
local dt=I.Heartbeat :Wait()
elapsed=elapsed+dt
local p=hrp.Position
local dx,dz=dest.X -p.X ,dest.Z -p.Z
local rem=math.sqrt(dx*dx+dz*dz)
if rem<=.8 then
break
end
local dir=Vector3.new(dx/rem,0,dz/rem)
local spd=rem/math.max(dur-elapsed+dt,.03)
local step=math.min(rem,spd*dt)
hrp.AssemblyLinearVelocity =Vector3.new(dir.X *spd,0,dir.Z *spd)
local np=Vector3.new(p.X +dir.X *step,p.Y ,p.Z +dir.Z *step)
if lookPos then hrp.CFrame =CFrame.lookAt(np,Vector3.new(lookPos.X ,np.Y ,lookPos.Z ))
else hrp.CFrame =CFrame.new(np)*(hrp.CFrame -hrp.CFrame .Position)
end
adUpdatePad(hrp,hum)
end
if adDashId==myId and hrp.Parent then
hrp.AssemblyLinearVelocity =Vector3.new(0,0,0)
if lookPos then
local p=hrp.Position
hrp.CFrame =CFrame.lookAt(p,Vector3.new(lookPos.X ,p.Y ,lookPos.Z ))
end
end
if not C.MagnetFarmEnabled and adDashId==myId then adClearPad()
end
end)
end
local
function adDodgeFrom(threatPos,threatPart,detectOverride,distOverride)
if not C.AutoDodgeEnabled then
return
end
local now=os.clock()
local cd=math.clamp(tonumber(C.AutoDodgeCooldown)or .8,.2,3)
if now-adLast<cd then
return
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if not hrp or not hum or hum.Health <=0 then
return
end
local p=hrp.Position
local dx,dz=p.X -threatPos.X ,p.Z -threatPos.Z
local d2=dx*dx+dz*dz
local r=detectOverride or tonumber(C.AutoDodgeRadius)or 18
if d2>r*r then
return
end
adLast=now
Z._adLast =now
local dist=math.clamp(distOverride or tonumber(C.AutoDodgeDist)or 12,4,40)
local excl={ch}
if threatPart and threatPart.Parent then excl[2]=threatPart.Parent
end
if threatPart and threatPart.Parent then
local lv=threatPart.CFrame .LookVector
local flat=Vector3.new(lv.X ,0,lv.Z )
if flat.Magnitude >.01 then
local back=flat.Unit
local right=Vector3.new(-back.Z ,0,back.X )
local candidates={
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )-back*dist,
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )-(back*.75-right*.65)*dist,
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )-(back*.75+right*.65)*dist,
}
for _,cand in ipairs(candidates)do
local dest,step,mag=adTryStep(hrp,p,cand,excl)
if dest and step>=math.min(4,mag*.5)then
adDashTo(ch,hrp,dest,threatPos)
return
end
end
end
end
local dir=(d2<.01)and hrp.CFrame .RightVector or(Vector3.new(dx,0,dz)).Unit
local dest,step=adTryStep(hrp,p,p+dir*dist,excl)
if dest and step>1 then adDashTo(ch,hrp,dest,nil)
end
end
local
function adOnHitbox(obj)
if not C.AutoDodgeEnabled or not adIsRedHitbox(obj)then
return
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if not hrp then
return
end
local em,eroot=adFindEnemyForHitbox(obj)
local detectR,behindD,hbR=adGetHitboxDist(em,eroot,obj)
local dObj=obj.Position -hrp.Position
local inHb=(dObj.X *dObj.X +dObj.Z *dObj.Z )<=math.max(detectR,hbR+5)^2
if not inHb then
return
end
if eroot and eroot.Parent then
adDodgeFrom(eroot.Position,eroot,detectR,behindD)
else
adDodgeFrom(obj.Position,nil,detectR,math.max(tonumber(C.AutoDodgeDist)or 12,hbR+5))
end
end
local
function adWatchPart(obj)
if not obj:IsA(("BasePart"))then
return
end
if adIsRedHitbox(obj)then adOnHitbox(obj)
end
adTrack(obj:GetPropertyChangedSignal(("Transparency")):Connect(
function()
if C.AutoDodgeEnabled and obj.Transparency <.95 then adOnHitbox(obj)
end
end))
end
local
function adHookMob(model)
if not C.AutoDodgeEnabled or not model or model==l.Character then
return
end
if c:GetPlayerFromCharacter(model)then
return
end
for _,d in ipairs(model:GetDescendants())do
if d:IsA(("BasePart"))then
local nm=string.lower(d.Name)
local col=d.Color
if(col.R >.55 and col.G <.45 and col.B <.45)or string.find(nm,("hitbox"),1,true)or string.find(nm,("telegraph"),1,true)or string.find(nm,("aoe"),1,true)then adWatchPart(d)
end
end
end
adTrack(model.DescendantAdded :Connect(
function(d)
if C.AutoDodgeEnabled and d:IsA(("BasePart"))then adWatchPart(d)
end
end))
end
local
function adSet(v)
adClearConns()
C.AutoDodgeEnabled =v and true or false
s()
if C.AutoDodgeEnabled then
for _,m in ipairs(b:GetTagged(("Mob")))do adHookMob(m)
end
for _,m in ipairs(b:GetTagged(("Combatant")))do adHookMob(m)
end
adTrack(b:GetInstanceAddedSignal(("Mob")):Connect(adHookMob))
adTrack(b:GetInstanceAddedSignal(("Combatant")):Connect(adHookMob))
adTrack(workspace.DescendantAdded :Connect(
function(obj)
if C.AutoDodgeEnabled and obj:IsA(("BasePart"))then adOnHitbox(obj)
end
end))
f:Notify({Title =("Auto Dodge"),Content =("Activated"),Duration =2})
else
f:Notify({Title =("Auto Dodge"),Content =("Deactivated"),Duration =2})
end
end
Z.AutoDodge =function(v)adSet(v)j(("AutoDodgeEnabled"),C.AutoDodgeEnabled )
end
end
do
local mfConn
local mfSkip={}
local mfTarget=nil
local mfTargetAt=0
local mfLastGood=nil
local mfProgPos=nil
local mfProgAt=0
local mfStuckCount=0
local mfNoclipUntil=0
local
function mfResolveMob(m,ch,rm,now)
if not m or not m.Parent or m==ch or c:GetPlayerFromCharacter(m)then
return nil
end
if rm and m:IsDescendantOf(rm)then
return nil
end
local hum=m:FindFirstChildOfClass(("Humanoid"))
local hp=tonumber(m:GetAttribute(("Health")))
if(hp and hp<=0)or m:GetAttribute(("_Dying"))or(hum and hum.Health <=0)then
return nil
end
if Z.MagnetFilter and not Z.MagnetFilter(m)then
return nil
end
local root=m:FindFirstChild(("HumanoidRootPart"))or(m:IsA(("Model"))and m.PrimaryPart)
local key=root or m
if mfSkip[key]and now<mfSkip[key]then
return nil
end
mfSkip[key]=nil
local pos=root and root.Position or(m:IsA(("Model"))and m:GetPivot().Position)
if not pos then
return nil
end
return root,pos,key
end
local
function mfFindTarget()
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if not hrp then
return nil
end
local now=os.clock()
local p=hrp.Position
local maxR=tonumber(C.MagnetRadius)or 2000
local bestR2=maxR*maxR
local rm=workspace:FindFirstChild(("RuntimeMounts"))
local curRoot,curPos,curKey,curD2=nil,nil,nil,nil
if mfTarget then
local r,pos,k=mfResolveMob(mfTarget,ch,rm,now)
if pos then
local d=pos-p
local d2=d.X *d.X +d.Z *d.Z
if d2<=bestR2 then
curRoot,curPos,curKey,curD2=r,pos,k,d2
if now-mfTargetAt<.6 then
return curRoot,curPos,curKey
end
end
else
mfTarget=nil
end
end
mfTargetAt=now
local bestM,bestRoot,bestPos,bestKey=nil,nil,nil,nil
for _,tag in ipairs({("Mob"),("Combatant")})do
for _,item in ipairs(b:GetTagged(tag))do
local hum=item:IsA(("Humanoid"))and item or item:FindFirstChildOfClass(("Humanoid"))
local m=hum and hum.Parent or item
local root,pos,key=mfResolveMob(m,ch,rm,now)
if pos then
local d=pos-p
local d2=d.X *d.X +d.Z *d.Z
if d2<=bestR2 then
bestR2=d2
bestM=m
bestRoot=root
bestPos=pos
bestKey=key
end
end
end
end
if curKey and bestKey and curKey~=bestKey and math.sqrt(curD2)-math.sqrt(bestR2)<12 then
return curRoot,curPos,curKey
end
mfTarget=bestM
return bestRoot,bestPos,bestKey
end
local
function mfGroundY(ch,x,z,refY,targetY)
local rp=RaycastParams.new()
rp.FilterType =Enum.RaycastFilterType .Exclude
rp.FilterDescendantsInstances =adPad and{ch,adPad}or{ch}
local topY=math.max(refY,targetY)+14
local res=workspace:Raycast(Vector3.new(x,topY,z),Vector3.new(0,-120,0),rp)
return res and res.Position .Y or nil
end
local
function mfSet(v)
if mfConn then mfConn:Disconnect()mfConn=nil
end
K.farmNoclip(("magnet"),false)
adClearPad()
mfSkip={}
mfTarget=nil
mfTargetAt=0
mfLastGood=nil
mfProgPos=nil
mfProgAt=0
mfStuckCount=0
mfNoclipUntil=0
C.MagnetFarmEnabled =v and true or false
s()
if C.MagnetFarmEnabled then
if not C.AutoDodgeEnabled and Z.AutoDodge then Z.AutoDodge(true)
end
if not C.AutoAttackEnabled and Z.AutoAttack then Z.AutoAttack(true)
end
mfConn=KILL.track(I.Heartbeat :Connect(
function(dt)
if not C.MagnetFarmEnabled then
return
end
local now=os.clock()
if K.fo [("magnet")]and now>=mfNoclipUntil then K.farmNoclip(("magnet"),false)
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if not hrp or not hum or hum.Health <=0 then adClearPad()
return
end
adUpdatePad(hrp,hum)
if now-((Z._adLast or 0))<.6 then
return
end
local tRoot,tPos,tKey=mfFindTarget()
if not tPos then
mfProgPos=nil
mfStuckCount=0
return
end
local hold=math.clamp(tonumber(C.MagnetDist)or 8,2,25)
local flat=tRoot and Vector3.new(tRoot.CFrame .LookVector .X ,0,tRoot.CFrame .LookVector .Z )or Vector3.zero
local goal=flat.Magnitude >.01 and(tPos-flat.Unit *hold)or tPos
local p=hrp.Position
local dx,dz=goal.X -p.X ,goal.Z -p.Z
local distXZ=math.sqrt(dx*dx+dz*dz)
hrp.CFrame =CFrame.lookAt(p,Vector3.new(tPos.X ,p.Y ,tPos.Z ))
if distXZ>1.8 then
if not mfProgPos then
mfProgPos=p
mfProgAt=now
mfLastGood=mfLastGood or p
elseif now-mfProgAt>=.45 then
local moved=Vector3.new(p.X -mfProgPos.X ,0,p.Z -mfProgPos.Z ).Magnitude
mfProgPos=p
mfProgAt=now
if moved<1.5 then
mfStuckCount=mfStuckCount+1
mfNoclipUntil=now+.65
K.farmNoclip(("magnet"),true)
hum.Jump =true
if mfStuckCount>=2 then
if tKey then mfSkip[tKey]=now+6
end
mfTarget=nil
mfStuckCount=0
if mfLastGood then
local backD=Vector3.new(mfLastGood.X -p.X ,0,mfLastGood.Z -p.Z ).Magnitude
if backD>1.5 and backD<80 then adDashTo(ch,hrp,mfLastGood,nil)
end
end
return
end
else
mfStuckCount=0
mfLastGood=p
end
end
local dir=Vector3.new(dx/distXZ,0,dz/distXZ)
local spd=math.clamp(tonumber(C.MagnetSpeed)or 45,15,120)
local step=math.min(distXZ,spd*math.min(dt,.1))
local nx,nz=p.X +dir.X *step,p.Z +dir.Z *step
local gy=mfGroundY(ch,nx,nz,p.Y ,tPos.Y )
local ny=p.Y
if gy then
local wantY=gy+(hum.HipHeight or 2)+(hrp.Size .Y *.5)
local dy=math.clamp(wantY-p.Y ,-step,step)
ny=p.Y +dy
elseif math.abs(tPos.Y -p.Y )<=35 then
ny=p.Y +math.clamp(tPos.Y -p.Y ,-step*.5,step*.5)
end
local np=Vector3.new(nx,ny,nz)
hrp.AssemblyLinearVelocity =Vector3.new(dir.X *spd,0,dir.Z *spd)
hrp.CFrame =CFrame.lookAt(np,Vector3.new(tPos.X ,np.Y ,tPos.Z ))
adUpdatePad(hrp,hum)
else
mfProgPos=nil
mfStuckCount=0
mfLastGood=p
hum:MoveTo(p)
local vy=(K.fo [("magnet")]or C.NoclipEnabled )and 0 or math.max(0,hrp.AssemblyLinearVelocity .Y )
hrp.AssemblyLinearVelocity =Vector3.new(0,vy,0)
adUpdatePad(hrp,hum)
end
end))
f:Notify({Title =("Magnet Farm"),Content =("Activated"),Duration =2})
else
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if hum and hrp then hum:MoveTo(hrp.Position)hrp.AssemblyLinearVelocity =Vector3.new(0,hrp.AssemblyLinearVelocity .Y ,0)
end
f:Notify({Title =("Magnet Farm"),Content =("Deactivated"),Duration =2})
end
end
Z.MagnetFarm =function(v)mfSet(v)j(("MagnetFarmEnabled"),C.MagnetFarmEnabled )
end
end
local
function Q(c)
if K.inf then K.inf :Disconnect()K.inf =nil
end C.InfJumpEnabled =c s()
if c then K.inf =E.JumpRequest :Connect(
function()
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c then c:ChangeState(Enum.HumanoidStateType .Jumping )
end
end)f:Notify({Title =("Inf Jump"),Content =("Activated");
[("Duration")]=2})
else f:Notify({Title =("Inf Jump");
[("Content")]=("Deactivated");
[("Duration")]=2})
end
end
function Z.InfJump(f)Q(f)j(("InfJumpEnabled"),f)
end
local
function N(c,E)
if K.noclip then K.noclip :Disconnect()K.noclip =nil
end
if c and(not E and K.locked ())then K.deny (("Noclip"),("NoclipEnabled"))c=false
end C.NoclipEnabled =c s()
if c then K.noclip =I.Stepped :Connect(
function()
local f=l.Character 
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c.CanCollide then c.CanCollide =false
end
end
end
end)f:Notify({Title =("Noclip");
[("Content")]=("Activated");
[("Duration")]=2})
else f:Notify({Title =("Noclip");
[("Content")]=("Deactivated"),Duration =2})
end
end
function Z.Noclip(f)N(f)j(("NoclipEnabled"),C.NoclipEnabled )
end KILL.spawn(
function()
while task.wait (.25)do
if K.locked ()then
if C.NoclipEnabled then pcall(N,false)pcall(j,("NoclipEnabled"),false)
end
if C.AntiKnockbackEnabled then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end
end
end
end)
