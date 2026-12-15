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
local adSkip={["idle"]=true,["walk"]=true,["run"]=true,["move"]=true,["jump"]=true,["fall"]=true,["swim"]=true,["climb"]=true,["sit"]=true,["death"]=true,["die"]=true,["hurt"]=true,["hit"]=true,["stun"]=true,["spawn"]=true,["stand"]=true,["breathe"]=true,["turn"]=true,["emote"]=true,["equip"]=true,["sheathe"]=true,["stagger"]=true,["knockback"]=true,["flee"]=true}
local adAtkKw={("attack"),("swing"),("slash"),("bite"),("claw"),("cast"),("strike"),("slam"),("shoot"),("lunge"),("swipe"),("combo"),("skill"),("ability"),("punch"),("kick"),("smash"),("roar"),("charge")}
local adVfx={("telegraph"),("aoe"),("danger"),("warning"),("hitbox"),("slam"),("shockwave"),("meteor"),("strike"),("laser"),("beam"),("circle"),("ring"),("slash"),("blast")}
local
function adClearConns()
for _,cn in ipairs(adConns)do pcall(
function()cn:Disconnect()
end)
end
adConns={}
end
local
function adTrack(cn)
if cn then adConns[#adConns+1]=KILL.track(cn)
end
return cn
end
local
function adGetHitboxInfo(model,root)
local half=root and(math.max(root.Size .X ,root.Size .Z )*.5)or 2
local atkRange=tonumber(model:GetAttribute(("AttackRange"))or model:GetAttribute(("Range"))or model:GetAttribute(("Radius"))or model:GetAttribute(("Reach")))
if model:IsA(("Model"))then
local ok,ext=pcall(model.GetExtentsSize,model)
if ok and typeof(ext)==("Vector3")then half=math.max(half,math.max(ext.X ,ext.Z )*.5)
end
for _,d in ipairs(model:GetDescendants())do
if d:IsA(("BasePart"))then
local n=string.lower(d.Name)
if string.find(n,("hitbox"),1,true)or string.find(n,("attack"),1,true)or string.find(n,("hurtbox"),1,true)then half=math.max(half,math.max(d.Size .X ,d.Size .Z )*.5)
end
end
end
end
local detectR=math.max(tonumber(C.AutoDodgeRadius)or 18,atkRange or(half+8))
local behindD=math.max(tonumber(C.AutoDodgeDist)or 12,half+4.5)
return detectR,math.clamp(behindD,4,35)
end
local
function adTryStep(ch,hrp,p,targetPos,excl)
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
local dist=math.clamp(distOverride or tonumber(C.AutoDodgeDist)or 12,4,35)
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
local dest,step,mag=adTryStep(ch,hrp,p,cand,excl)
if dest and step>=math.min(4,mag*.5)then
hrp.AssemblyLinearVelocity =Vector3.zero
hrp.CFrame =CFrame.lookAt(dest,Vector3.new(threatPos.X ,dest.Y ,threatPos.Z ))
return
end
end
end
end
local dir=(d2<.01)and hrp.CFrame .RightVector or(Vector3.new(dx,0,dz)).Unit
local dest,step=adTryStep(ch,hrp,p,p+dir*dist,excl)
if dest and step>1 then
hrp.AssemblyLinearVelocity =Vector3.zero
hrp.CFrame =CFrame.new(dest)*(hrp.CFrame -hrp.CFrame .Position)
end
end
local
function adIsAttackAnim(track)
if not track then
return false
end
local anim=track.Animation
local nm=string.lower(tostring((anim and anim.Name)or track.Name or ("")))
for k in pairs(adSkip)do
if string.find(nm,k,1,true)then
return false
end
end
local prio=track.Priority
if prio==Enum.AnimationPriority .Action or prio==Enum.AnimationPriority .Action2 or prio==Enum.AnimationPriority .Action3 or prio==Enum.AnimationPriority .Action4 then
return true
end
for _,kw in ipairs(adAtkKw)do
if string.find(nm,kw,1,true)then
return true
end
end
return prio~=Enum.AnimationPriority .Core and prio~=Enum.AnimationPriority .Idle and prio~=Enum.AnimationPriority .Movement
end
local
function adHookMob(model)
if not C.AutoDodgeEnabled or not model or model==l.Character then
return
end
if c:GetPlayerFromCharacter(model)then
return
end
local hum=model:IsA(("Humanoid"))and model or model:FindFirstChildOfClass(("Humanoid"))
local root=hum and(hum.Parent and(hum.Parent :FindFirstChild(("HumanoidRootPart"))or hum.Parent .PrimaryPart))or(model:IsA(("Model"))and model.PrimaryPart)
local anim=hum and(hum:FindFirstChildOfClass(("Animator"))or hum)
if anim and anim.AnimationPlayed then
adTrack(anim.AnimationPlayed :Connect(
function(track)
if C.AutoDodgeEnabled and root and root.Parent and adIsAttackAnim(track)then
local hp=tonumber(model:GetAttribute(("Health")))
if(hp and hp<=0)or model:GetAttribute(("_Dying"))or(hum and hum.Health <=0)then
return
end
local detectR,behindD=adGetHitboxInfo(hum and hum.Parent or model,root)
adDodgeFrom(root.Position,root,detectR,behindD)
end
end))
end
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
if not C.AutoDodgeEnabled or not obj:IsA(("BasePart"))then
return
end
if obj.Size .Magnitude <2 then
return
end
local ch=l.Character
if ch and obj:IsDescendantOf(ch)then
return
end
local nm=string.lower(obj.Name)
local hit=obj:GetAttribute(("CobraVFXKind"))~=nil or obj:GetAttribute(("Hitbox"))~=nil or obj:GetAttribute(("Damage"))~=nil
if not hit then
for _,kw in ipairs(adVfx)do
if string.find(nm,kw,1,true)then hit=true break
end
end
end
if not hit and not obj.CanCollide and obj.Material ==Enum.Material .Neon and obj.Transparency >=.15 and obj.Transparency <.95 then
local col=obj.Color
if col.R >.65 and col.G <.45 then hit=true
end
end
if hit then
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if hrp then
local pad=tonumber(obj:GetAttribute(("Radius")))or(math.max(obj.Size .X ,obj.Size .Z )*.5)
local detectR=math.max(tonumber(C.AutoDodgeRadius)or 18,pad+4)
local d=obj.Position -hrp.Position
if d.X *d.X +d.Z *d.Z <=detectR*detectR then adDodgeFrom(obj.Position,nil,detectR,math.max(tonumber(C.AutoDodgeDist)or 12,pad+5))
end
end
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
