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
if E and not K.fnc then K.fnc =KILL.track(I.Stepped :Connect(
function()
local f=l.Character 
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c.CanCollide then c.CanCollide =false
end
end
end
end))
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
-- Auto Dodge motion: tween HumanoidRootPart CFrame out of reach, then tween back
-- toward the enemy. Manual CFrame lerp instead of TweenService because the HRP is
-- unanchored and TweenService fights character physics (ponytail: swap to
-- TweenService if we ever anchor the root during the dodge).
local adTwId=0
local adIsRedHitbox
local adPsRestore,adPsHum,adPsBase
-- nearest red hitbox around a point (used by dodge escape + hold)
function adRedNear(pos,radius)
if not radius or radius<=0 then
return nil
end
local op=OverlapParams.new()
op.FilterType =Enum.RaycastFilterType .Exclude
local ex={}
if l.Character then ex[1]=l.Character
end
op.FilterDescendantsInstances =ex
local ok,parts=pcall(
function()return workspace:GetPartBoundsInRadius(pos,radius,op)
end)
if not ok or not parts then
return nil
end
local best,bd=nil,nil
for _,obj in ipairs(parts)do
if adIsRedHitbox(obj)then
local d=(obj.Position -pos).Magnitude
if not bd or d<bd then best,bd=obj,d
end
end
end
return best,bd
end
local
function adCancelTween()
adTwId=adTwId+1
Z._adDashUntil =0
adPsRestore()
end
local
function adCFAt(base,dest,lookPos)
if not lookPos then
return base -base.Position +dest
end
return CFrame.lookAt(dest,Vector3.new(lookPos.X ,dest.Y ,lookPos.Z ))
end
local
function adTweenTo(ch,hrp,fromCF,dest,lookPos,dur)
local myId=adTwId
local hum=ch:FindFirstChildOfClass(("Humanoid"))
local destCF=adCFAt(fromCF,dest,lookPos)
local t=0
local a=0
repeat
if adTwId~=myId or not C.AutoDodgeEnabled or not hrp.Parent or not ch.Parent or(hum and hum.Health <=0)then
return false
end
hrp.CFrame =fromCF:Lerp(destCF,a)
hrp.AssemblyLinearVelocity =Vector3.zero
local dt=I.RenderStepped :Wait()
t=t+dt
a=math.min(t/dur,1)
a=a*a*(3-2*a)
until a>=1
if adTwId==myId and hrp.Parent then
hrp.CFrame =destCF
end
return true
end
local adPsHum,adPsBase=nil,nil
function adPsRestore()
if adPsHum then pcall(
function()
if adPsHum.Parent then adPsHum.PlatformStand =adPsBase and true or false
end
end)
adPsHum,adPsBase=nil,nil
end
end
local
function adTweenDodge(ch,hrp,awayPos,lookPos,minHold)
local p0=hrp.CFrame
local total=Vector3.new(awayPos.X -p0.Position.X ,0,awayPos.Z -p0.Position.Z ).Magnitude
if total<=1 then
return
end
adPsRestore()
adTwId=adTwId+1
local myId=adTwId
-- snap out of reach in the same frame so the hitbox never touches us
local awayCF=adCFAt(p0,awayPos,lookPos)
hrp.CFrame =awayCF
hrp.AssemblyLinearVelocity =Vector3.zero
local backPos
if lookPos then
local flat=Vector3.new(p0.Position.X -lookPos.X ,0,p0.Position.Z -lookPos.Z )
local backDist=math.clamp((tonumber(C.AutoDodgeDist)or 12)*.5,4,10)
backPos=flat.Magnitude >.5 and(Vector3.new(lookPos.X ,awayPos.Y ,lookPos.Z )+flat.Unit *backDist)or awayPos
else
backPos=p0.Position
end
local backDur=math.clamp((awayPos -backPos).Magnitude/90,.06,.16)
Z._adDashLook =lookPos
Z._adDashUntil =os.clock()+backDur+1
KILL.spawn(
function()
local hum=ch:FindFirstChildOfClass(("Humanoid"))
-- on foot the Humanoid state machine rewrites the root every step, which is why
-- a bare CFrame snap looked like it "never dodged". PlatformStand hands the root
-- to us; Fly already does this itself, so only touch it when not flying.
local flying=C.FlyEnabled or hrp:FindFirstChildOfClass(("BodyVelocity"))~=nil
local ps=hum and hum.PlatformStand
if hum and not flying then
adPsHum,adPsBase=hum,ps
pcall(
function()hum.PlatformStand =true
end)
end
-- keep escaping while a red hitbox is live or expanding, then tween back in.
-- Holding still is not enough: AoE hitboxes grow over us.
local t=0
while t<1.2 do
if adTwId~=myId or not C.AutoDodgeEnabled or not hrp.Parent or not ch.Parent or(hum and hum.Health <=0)then break end
local red=adRedNear(hrp.Position,16)
if red then
local cp=red.Position
local flat=Vector3.new(hrp.Position.X -cp.X ,0,hrp.Position.Z -cp.Z )
local dir=flat.Magnitude >.2 and flat.Unit or Vector3.new(1,0,0)
local need=math.max(tonumber(red:GetAttribute(("Radius")))or(math.max(red.Size .X ,red.Size .Z )*.5)+4,10)
local dest=Vector3.new(cp.X ,hrp.Position.Y ,cp.Z )+dir*need
local rp=RaycastParams.new()
rp.FilterType =Enum.RaycastFilterType .Exclude
rp.FilterDescendantsInstances ={ch,red.Parent}
local res=workspace:Raycast(hrp.Position,Vector3.new(dest.X -hrp.Position.X ,0,dest.Z -hrp.Position.Z ),rp)
if res then
local gap=(res.Position -hrp.Position).Magnitude-2
if gap>2 then dest=hrp.Position+Vector3.new(dest.X -hrp.Position.X ,0,dest.Z -hrp.Position.Z ).Unit*gap
else dest=nil
end
end
if dest then
hrp.CFrame =adCFAt(hrp.CFrame,dest,lookPos)
hrp.AssemblyLinearVelocity =Vector3.zero
end
elseif t>=minHold then
break
end
t=t+I.Heartbeat :Wait()
end
if adTwId==myId then
adTweenTo(ch,hrp,hrp.CFrame ,backPos,lookPos,backDur)
end
adPsRestore()
if adTwId==myId then Z._adDashUntil =0 end
end)
end
function Z.DodgeStep(hrp)
if not hrp or not hrp.Parent or os.clock()>=(Z._adDashUntil or 0)then
return nil
end
local look=Z._adDashLook
if not look then
return Vector3.zero,nil
end
local p=hrp.Position
return Vector3.zero,CFrame.lookAt(p,Vector3.new(look.X ,p.Y ,look.Z ))
end
do
local adConns={}
local adLast=0
local adLastPart=nil
local adScanning=false
local adVfx={("telegraph"),("aoe"),("danger"),("warning"),("hitbox"),("slam"),("shockwave"),("meteor"),("strike"),("laser"),("beam"),("circle"),("ring"),("slash"),("blast"),("slam"),("attack"),("windup"),("impact"),("indicator")}
-- animation names that are NOT attacks; anything else on a mob counts as a windup
local adAnimSkip={idle=true,walk=true,run=true,move=true,jump=true,fall=true,swim=true,climb=true,sit=true,death=true,die=true,hurt=true,hit=true,stun=true,spawn=true,stand=true,breathe=true,turn=true,emote=true,equip=true,sheathe=true,stagger=true,knockback=true,flee=true}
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
if obj:GetAttribute(("CobraVFXKind"))~=nil or obj:GetAttribute(("Hitbox"))~=nil or obj:GetAttribute(("Damage"))~=nil then
return true
end
local nm=string.lower(obj.Name)
local named=false
for _,kw in ipairs(adVfx)do
if string.find(nm,kw,1,true)then
named=true break
end
end
if named then
return true
end
local col=obj.Color
if col.R >.55 and col.G <.45 and col.B <.45 then
-- red + non-colliding is a hitbox; red + colliding only counts inside a mob
-- model, otherwise red map decoration would make us dodge forever
if not obj.CanCollide then
return true
end
local cur=obj.Parent
while cur and cur~=workspace do
if b:HasTag(cur,("Mob"))or b:HasTag(cur,("Combatant"))or b:HasTag(cur,("Boss"))or b:HasTag(cur,("DungeonBoss"))then
return true
end
cur=cur.Parent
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
local
function adDodgeFrom(threatPos,threatPart,detectOverride,distOverride,hbR,lookPos)
if not C.AutoDodgeEnabled then
return
end
local now=os.clock()
local cd=math.clamp(tonumber(C.AutoDodgeCooldown)or .8,.2,3)
-- a different hitbox means a new attack: never let the cooldown eat it
if threatPart~=adLastPart and now-adLast<cd then
cd=0
end
if now-adLast<cd then
return
end
if threatPart==adLastPart and adTwId~=0 and now<(Z._adDashUntil or 0)then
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
adLastPart=threatPart
Z._adLast =now
-- always clear the hitbox itself, plus the configured stand-off distance
local hb=math.max(tonumber(hbR)or 0,0)
local dist=math.clamp(math.max(distOverride or tonumber(C.AutoDodgeDist)or 12,hb+4),4,60)
local excl={ch}
if threatPart and threatPart.Parent then excl[2]=threatPart.Parent
end
local dir=(d2<.01)and hrp.CFrame .RightVector or(Vector3.new(dx,0,dz)).Unit
local side=Vector3.new(-dir.Z ,0,dir.X )
local candidates={
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )+dir*dist,
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )+(dir*.75+side*.65)*dist,
Vector3.new(threatPos.X ,p.Y ,threatPos.Z )+(dir*.75-side*.65)*dist,
}
local face=lookPos or threatPos
for _,cand in ipairs(candidates)do
local dest,step,mag=adTryStep(hrp,p,cand,excl)
if dest and step>=math.min(4,mag*.5)then
adTweenDodge(ch,hrp,dest,face,.3)
return
end
end
local dest,step=adTryStep(hrp,p,p+dir*dist,excl)
if dest and step>1 then adTweenDodge(ch,hrp,dest,nil,.3)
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
-- gate on the hitbox itself, not the enemy root: ranged/AoE attacks (gorilla slam)
-- drop a hitbox on us while the caster stands far outside AutoDodgeRadius
local dObj=obj.Position -hrp.Position
local gate=math.max(detectR,hbR+5)
if(dObj.X *dObj.X +dObj.Z *dObj.Z)>gate*gate then
return
end
local face=eroot and eroot.Parent and eroot.Position or nil
adDodgeFrom(obj.Position,obj,detectR,behindD,hbR,face)
end
-- watchdog: red hitbox can be pooled/resized/recolored/hidden before we hook it,
-- so scan nearby parts every tick and dodge the moment one turns red.
local
function adScanNearby()
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if not hrp or not hrp.Parent then
return
end
local r=math.max(tonumber(C.AutoDodgeRadius)or 18,18)+12
local op=OverlapParams.new()
op.FilterType =Enum.RaycastFilterType .Exclude
op.FilterDescendantsInstances ={ch}
local ok,parts=pcall(
function()return workspace:GetPartBoundsInRadius(hrp.Position,r,op)
end)
if not ok or not parts then
return
end
local p=hrp.Position
local best,bestD2=nil,nil
for _,obj in ipairs(parts)do
if adIsRedHitbox(obj)then
local d=obj.Position -p
local d2=d.X *d.X +d.Z *d.Z
if not bestD2 or d2<bestD2 then best,bestD2=obj,d2
end
end
end
if best then adOnHitbox(best)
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
function adIsAttackAnim(track)
if not track then
return false
end
local anim=track.Animation
local nm=string.lower(tostring((anim and anim.Name)or track.Name or ("")))
for k in pairs(adAnimSkip)do
if string.find(nm,k,1,true)then
return false
end
end
local prio=track.Priority
if prio==Enum.AnimationPriority .Action or prio==Enum.AnimationPriority .Action2 or prio==Enum.AnimationPriority .Action3 or prio==Enum.AnimationPriority .Action4 then
return true
end
for _,kw in ipairs(adVfx)do
if string.find(nm,kw,1,true)then
return true
end
end
return false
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
-- windup trigger: dodge when the attack animation starts, long before the hitbox
-- (this is how the dungeon-boss farm survives boss hits)
local hum=model:FindFirstChildOfClass(("Humanoid"))
local animator=hum and(hum:FindFirstChildOfClass(("Animator"))or hum)
if animator and animator.AnimationPlayed then
adTrack(animator.AnimationPlayed :Connect(
function(track)
if not C.AutoDodgeEnabled or not adIsAttackAnim(track)then
return
end
local root=model:FindFirstChild(("HumanoidRootPart"))or model.PrimaryPart
if not root or not root.Parent then
return
end
if not adIsAlive(model,hum)then
return
end
local detectR,behindD=adGetHitboxDist(model,root,nil)
adDodgeFrom(root.Position,root,detectR,behindD,0,root.Position)
end))
end
end
local
function adSet(v)
adClearConns()
adCancelTween()
adLast=0
adLastPart=nil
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
if not adScanning then
adScanning=true
KILL.spawn(
function()
while C.AutoDodgeEnabled do
I.Heartbeat :Wait()
if C.AutoDodgeEnabled then pcall(adScanNearby)
end
end
adScanning=false
end)
end
f:Notify({Title =("Auto Dodge"),Content =("Activated"),Duration =2})
else
f:Notify({Title =("Auto Dodge"),Content =("Deactivated"),Duration =2})
end
end
Z.AutoDodge =function(v)adSet(v)j(("AutoDodgeEnabled"),C.AutoDodgeEnabled )
end
end
do
local mfSkip={}
local mfTarget=nil
local mfTargetAt=0
local mfBossKw={("boss"),("king"),("mageboss"),("archmage"),("vex"),("piratecaptain"),("blackpowder"),("kraken"),("abyssor"),("horseman"),("golem"),("livingpumpkin"),("triplecobra"),("guardian"),("warden"),("infernorex"),("infernodragon"),("demonlord"),("magmaserpent"),("tanukitroll"),("sandworm"),("scarabgod"),("ancientelephant"),("steelrhino"),("titanscorpion"),("yulemammoth"),("nutcracker"),("presentboss"),("yulecat"),("grinch"),("yeti"),("dracula")}
local
function mfIsBoss(m,hum)
if b:HasTag(m,("Boss"))or b:HasTag(m,("WorldBoss"))or b:HasTag(m,("DungeonBoss"))or b:HasTag(m,("Combatant"))or(hum and b:HasTag(hum,("Combatant")))then
return true
end
if m:GetAttribute(("IsBoss"))==true or m:GetAttribute(("Boss"))==true or m:GetAttribute(("_Boss"))==true then
return true
end
local nm=string.lower(tostring(m:GetAttribute(("CharacterId"))or m:GetAttribute(("Animal"))or m.Name or (""))):gsub("[%s_%-]","")
for _,kw in ipairs(mfBossKw)do
if string.find(nm,kw,1,true)then
return true
end
end
return false
end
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
local mode=C.MagnetMode or ("Nearest All")
if mode==("Nearest Mob")and mfIsBoss(m,hum)then
return nil
end
if mode==("Nearest Boss")and not mfIsBoss(m,hum)then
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
local mfGen=0
function Z.MagnetStep(hrp,flySpd)
if not C.MagnetFarmEnabled or not hrp or not hrp.Parent then
return nil
end
local p=hrp.Position
local tRoot,tPos=mfFindTarget()
if not tPos then
return Vector3.zero,nil
end
local spd=math.clamp(tonumber(C.MagnetSpeed)or 35,15,40)
local hold=math.clamp(tonumber(C.MagnetDist)or 5,2,25)
local flat=tRoot and Vector3.new(tRoot.CFrame .LookVector .X ,0,tRoot.CFrame .LookVector .Z )or Vector3.zero
local goal=flat.Magnitude >.01 and(tPos-flat.Unit *hold)or tPos
local dx,dz=goal.X -p.X ,goal.Z -p.Z
local distXZ=math.sqrt(dx*dx+dz*dz)
local horiz=distXZ>.8 and(Vector3.new(dx/distXZ,0,dz/distXZ)*math.min(spd,distXZ*8))or Vector3.zero
local vy=math.clamp((tPos.Y -p.Y )*6,-spd,spd)
local vel=horiz+Vector3.new(0,vy,0)
if vel.Magnitude >spd then vel=vel.Unit *spd
end
local toEnemy=Vector3.new(tPos.X -p.X ,0,tPos.Z -p.Z )
local lookCF=toEnemy.Magnitude >.2 and CFrame.lookAt(p,p+toEnemy.Unit )or nil
return vel,lookCF
end
local
function mfSet(v)
mfGen=mfGen+1
local myGen=mfGen
mfSkip={}
mfTarget=nil
mfTargetAt=0
Z._adDashUntil =0
C.MagnetFarmEnabled =v and true or false
s()
if C.MagnetFarmEnabled then
K.farmNoclip(("magnet"),true)
if Z._farmFlyOn then Z._farmFlyOn()
end
if not C.AutoDodgeEnabled and Z.AutoDodge then Z.AutoDodge(true)
end
if not C.AutoAttackEnabled and Z.AutoAttack then Z.AutoAttack(true)
end
KILL.spawn(
function()
while C.MagnetFarmEnabled and mfGen==myGen do
if Z._farmFlyOn then pcall(Z._farmFlyOn)
end
task.wait(.25)
end
end)
f:Notify({Title =("Magnet Farm"),Content =("Activated"),Duration =2})
else
K.farmNoclip(("magnet"),false)
if Z._farmFlyOff then Z._farmFlyOff()
end
f:Notify({Title =("Magnet Farm"),Content =("Deactivated"),Duration =2})
end
end
Z.MagnetFarm =function(v)mfSet(v)j(("MagnetFarmEnabled"),C.MagnetFarmEnabled )
end
Z.MagnetReset =function()mfTarget=nil mfTargetAt=0
end
end
local
function Q(c)
if K.inf then K.inf :Disconnect()K.inf =nil
end C.InfJumpEnabled =c s()
if c then K.inf =KILL.track(E.JumpRequest :Connect(
function()
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c then c:ChangeState(Enum.HumanoidStateType .Jumping )
end
end))f:Notify({Title =("Inf Jump"),Content =("Activated");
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
if c then K.noclip =KILL.track(I.Stepped :Connect(
function()
local f=l.Character 
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c.CanCollide then c.CanCollide =false
end
end
end
end))f:Notify({Title =("Noclip");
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
