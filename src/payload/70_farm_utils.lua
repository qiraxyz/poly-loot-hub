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
-- Auto Dodge: threat-driven escape solver.
-- Threats: (1) the game's own AttackBoxTelegraph parts (exact box, ~0.4 s before
-- impact), (2) mob _State combat transitions predicted from Animal_Engine.Config
-- (AttackHitbox / AttackRange / AttackWindupSeconds / TongueRange), (3) red or
-- telegraph-named FX parts as a fallback. The solver samples a ring of directions
-- and picks the one outside every live box, unblocked and with ground under it.
-- Motion is a velocity burst (routed through Z.DodgeStep while Fly is active).
local adGen=0
local adDashId=0
local adLast=0
-- Precomputed escape azimuths (12 is enough: 30 deg apart still clears a box
-- edge, and every extra sample costs a raycast).
local adDirs={}
for i=0,11 do
local a=i*(math.pi/6)
adDirs[#adDirs+1]=Vector3.new(math.cos(a),0,math.sin(a))
end
local
function adDashTo(ch,hrp,dest,lookPos,snap,holdDur)
adDashId=adDashId+1
local myId=adDashId
local p0=hrp.Position
local delta=dest-p0
local total=delta.Magnitude
if total<=1 then
return false
end
local dur=math.clamp(total/160,.04,.10)
local cap=math.clamp(total/dur,120,220)
local look=Vector3.new((lookPos or dest).X ,dest.Y ,(lookPos or dest).Z )
local flying=C.FlyEnabled or hrp:FindFirstChildOfClass(("BodyVelocity"))~=nil
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if snap then
-- Set the CFrame right here, in the caller's frame, so the box never sees us
-- inside it. Deferring to task.spawn would let one physics step land first.
-- PlatformStand hands the root over, otherwise the Humanoid state machine drags
-- us back to where it thinks we should be. Fly already sets it, so leave it.
if hum and not flying then pcall(
function()hum.PlatformStand =true
end)
end
hrp.CFrame =CFrame.lookAt(dest,look)
hrp.AssemblyLinearVelocity =Vector3.zero
if flying then
-- Keep Fly's step function pointed at the destination for a moment so its
-- BodyVelocity does not immediately pull us back toward the enemy, and let it
-- use snap speed: 60-110 studs/s would not clear a box within a 0.1 s window.
Z._adDashDest =dest
Z._adDashLook =lookPos
Z._adDashUntil =os.clock()+math.max(dur,.05)
Z._adDashSnap =true
end
KILL.spawn(
function()
-- Hold the root until the attack window is over. Letting go after two
-- Heartbeats drops us straight back into the live box (gravity does the rest
-- when the escape was upward).
local hold=math.clamp(holdDur or .1,.05,1.2)
local t=0
while t<hold do
local dt=I.Heartbeat :Wait()
t=t+dt
if adDashId~=myId or not C.AutoDodgeEnabled or not hrp.Parent or not ch.Parent or(hum and hum.Health <=0)then
break
end
hrp.CFrame =CFrame.lookAt(dest,look)
hrp.AssemblyLinearVelocity =Vector3.zero
end
if adDashId==myId and hrp.Parent then
hrp.AssemblyLinearVelocity =Vector3.zero
if hum and not flying then pcall(
function()hum.PlatformStand =false
end)
end
end
end)
return true
end
if flying then
Z._adDashDest =dest
Z._adDashLook =lookPos
Z._adDashUntil =os.clock()+dur
Z._adDashSnap =false
return true
end
KILL.spawn(
function()
local elapsed=0
-- Kick the velocity in this frame so the first physics step already moves.
local dx0,dz0=dest.X -p0.X ,dest.Z -p0.Z
local rem0=math.sqrt(dx0*dx0+dz0*dz0)
if rem0>1 then
hrp.AssemblyLinearVelocity =Vector3.new((dx0/rem0)*cap,hrp.AssemblyLinearVelocity .Y ,(dz0/rem0)*cap)
end
while elapsed<dur do
if adDashId~=myId or not C.AutoDodgeEnabled or not hrp.Parent or not ch.Parent or(hum and hum.Health <=0)then
return
end
local dt=I.Heartbeat :Wait()
elapsed=elapsed+dt
local p=hrp.Position
local dx,dz=dest.X -p.X ,dest.Z -p.Z
local rem=math.sqrt(dx*dx+dz*dz)
if rem<=1 then break
end
local v=math.clamp(rem/math.max(dur-elapsed,.05),cap*.5,cap)
hrp.AssemblyLinearVelocity =Vector3.new((dx/rem)*v,hrp.AssemblyLinearVelocity .Y ,(dz/rem)*v)
end
if adDashId==myId and hrp.Parent then
hrp.AssemblyLinearVelocity =Vector3.new(0,hrp.AssemblyLinearVelocity .Y ,0)
if lookPos then
local p=hrp.Position
hrp.CFrame =CFrame.lookAt(p,Vector3.new(lookPos.X ,p.Y ,lookPos.Z ))
end
end
end)
return true
end
function Z.DodgeStep(hrp)
local dest=Z._adDashDest
if not dest or os.clock()>=(Z._adDashUntil or 0)or not hrp or not hrp.Parent then
return nil
end
local p=hrp.Position
local look=Z._adDashLook
local lookCF=look and CFrame.lookAt(p,Vector3.new(look.X ,p.Y ,look.Z ))or nil
local dx,dz=dest.X -p.X ,dest.Z -p.Z
local rem=math.sqrt(dx*dx+dz*dz)
if rem<=1 then
Z._adDashUntil =0
Z._adDashSnap =false
return Vector3.zero,lookCF
end
local spd
if Z._adDashSnap then
-- Snap speed in Fly mode: the burst is a single physics step, so it has to
-- cover the whole remaining gap at once.
spd=math.clamp(rem*60,200,600)
else
spd=math.clamp(rem*20,60,110)
end
-- Keep the vertical component: replacing it with 0 would drop a flying player
-- out of the air for the length of the burst.
local vy=hrp.AssemblyLinearVelocity .Y
return Vector3.new((dx/rem)*spd,vy,(dz/rem)*spd),lookCF
end
do
local adConns={}
local adThreats={}
-- Substring match, not exact names: the real values are like "Attack1" or
-- "CAST_Tongue", and a whitelist of exact guesses silently never fires.
local adCombatKw={"attack","leap","dash","knock","charge","slam","cast","spit","windup","wind_up","stomp","swipe","tongue","roar","bite","claw","shoot","throw","barrage","channel"}
local
function adIsCombat(st)
if type(st)~=("string")or st==("")then
return false
end
local k=string.lower(st)
for _,kw in ipairs(adCombatKw)do
if string.find(k,kw,1,true)then
return true
end
end
return false
end
local adVfx={("telegraph"),("aoe"),("danger"),("warning"),("hitbox"),("slam"),("shockwave"),("meteor"),("strike"),("laser"),("beam"),("circle"),("ring"),("slash"),("blast")}
local adCfgMod=nil
local adCfgAt=0
local adRows={}
local adTry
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
function adRow(sp)
if type(sp)~=("string")or sp==("")then
return nil
end
local row=adRows[sp]
if row~=nil then
return row or nil
end
if adCfgMod==nil or(adCfgMod==false and os.clock()-adCfgAt>2)then
local ok,mod=pcall(
function()
local ae=F:FindFirstChild(("Animal_Engine"))
local cfg=ae and ae:FindFirstChild(("Config"))
if cfg and cfg:IsA(("ModuleScript"))then
return require(cfg)
end
return nil
end)
adCfgMod=ok and mod or false
adCfgAt=os.clock()
end
if not adCfgMod then
return nil
end
row=false
if adCfgMod then
local ok,res=pcall(
function()return adCfgMod.Get and adCfgMod.Get(sp)
end)
if ok and type(res)==("table")then row=res
end
end
adRows[sp]=row
return row or nil
end
local
function adInBox(pos,cf,size,pad)
local r=cf:PointToObjectSpace(pos)
return math.abs(r.X)<=size.X *.5+pad and math.abs(r.Y)<=size.Y *.5+pad and math.abs(r.Z)<=size.Z *.5+pad
end
local
function adRadius()
return math.clamp(tonumber(C.AutoDodgeRadius)or 18,6,40)
end
-- Trigger margin around a box: the player's own body radius plus a little slack.
-- Reaction is one Heartbeat (~16 ms), so the margin only needs to cover size.
local adLead=2.5
local
function adThreat(inst,t)
local old=adThreats[inst]
if old then
t.dodgedAt=old.dodgedAt
end
adThreats[inst]=t
end
local
function adMobThreat(mob)
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
if not hrp or not mob.Parent or mob==ch then
return
end
local ok,piv=pcall(mob.GetPivot,mob)
if not ok or typeof(piv)~=("CFrame")then
return
end
local p0=piv.Position
local away=Vector3.new(p0.X -hrp.Position .X ,0,p0.Z -hrp.Position .Z )
if away.Magnitude >adRadius()*2 then
return
end
local row=adRow(mob:GetAttribute(("Animal"))or mob:GetAttribute(("CharacterId")))
local width,length,windup
if row then
windup=tonumber(row.AttackWindupSeconds)or .35
local hb=row.AttackHitbox
if type(hb)==("table")then
width=tonumber(hb.Width)
length=tonumber(hb.Length)
end
if not width and row.AttackType==("Tongue")and tonumber(row.TongueRange)then
width=tonumber(row.TongueWidth)or 1.2
length=tonumber(row.TongueRange)
end
if not width then
local rng=tonumber(row.AttackRange)or 8
length=rng
width=math.max(2,rng*.4)
end
end
if not width or not length then
local rng=tonumber(mob:GetAttribute(("AttackRange")))or 8
length=rng
width=math.max(2,rng*.4)
windup=.35
end
local depth=math.max(2,length-width*.5)
local face=mob:GetAttribute(("_FaceTargetPos"))
local flat
if typeof(face)==("Vector3")then
flat=Vector3.new(face.X -p0.X ,0,face.Z -p0.Z )
end
if not flat or flat.Magnitude <.01 then
local lv=piv.LookVector
flat=Vector3.new(lv.X ,0,lv.Z )
end
if flat.Magnitude <.01 then
return
end
flat=flat.Unit
local ok2,ext=pcall(mob.GetExtentsSize,mob)
local h=ok2 and typeof(ext)==("Vector3")and ext.Y or 8
local center=p0+flat*(depth*.5+2)
adThreat(mob,{inst =mob;kind =("mob");cf =CFrame.lookAt(center,center+flat);size =Vector3.new(width,math.max(h,4),depth);expire =os.clock()+windup+.2})end
local adScanAt=0
local adFullAt=0
local
function adScanMobs()
local now=os.clock()
if now-adScanAt<.05 then
return
end
adScanAt=now
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local pp=hrp and hrp.Position
if not pp then
return
end
-- Keep live mob windups tracking their mob; drop ones that walked away or
-- left their combat state (a stale box would make us dodge forever).
for inst,t in pairs(adThreats)do
if t.kind==("mob")then
local ok,piv=pcall(inst.GetPivot,inst)
if not ok or typeof(piv)~=("CFrame")or not adIsCombat(inst:GetAttribute(("_State")))then
adThreats[inst]=nil
else
local d=piv.Position -pp
if d.X *d.X +d.Z *d.Z >adRadius()*adRadius()*2 then
adThreats[inst]=nil
else
adMobThreat(inst)
end
end
end
end
-- Discovery is throttled harder: only mobs already in a combat state count.
if now-adFullAt<.4 then
return
end
adFullAt=now
for _,tag in ipairs({("Mob"),("Combatant")})do
for _,m in ipairs(b:GetTagged(tag))do
if m and m~=ch and not adThreats[m]and not c:GetPlayerFromCharacter(m)then
local st=m:GetAttribute(("_State"))
if adIsCombat(st)then
local ok,piv=pcall(m.GetPivot,m)
if ok and typeof(piv)==("CFrame")then
local d=piv.Position -pp
if d.X *d.X +d.Z *d.Z <=adRadius()*adRadius()*2 then adMobThreat(m)
end
end
end
end
end
end
end
local
function adTelegraph(part)
if not part or not part:IsA(("BasePart"))then
return
end
adThreat(part,{inst =part;kind =("box");cf =part.CFrame;size =part.Size;prev =part.Size;expire =os.clock()+3})
adScanMobs()
if adTry then adTry()
end
end
local
function adFallback(part)
if not part or not part:IsA(("BasePart"))or adThreats[part]then
return
end
if part.Transparency >=.95 then
return
end
local ch=l.Character
if ch and part:IsDescendantOf(ch)then
return
end
local col=part.Color
local hit=col.R >.55 and col.G <.45 and col.B <.45 and not part.CanCollide
if not hit then
local nm=string.lower(part.Name)
for _,kw in ipairs(adVfx)do
if string.find(nm,kw,1,true)then hit=true break
end
end
end
if not hit then
return
end
adThreat(part,{inst =part;kind =("box");cf =part.CFrame;size =part.Size;prev =part.Size;expire =os.clock()+.5})
if adTry then adTry()
end
end
local
function adEscape(hrp,threats,dist,excl)
local p=hrp.Position
local origin=p+Vector3.new(0,.5,0)
-- When Auto Attack is on, prefer a sidestep that stays inside attack range over
-- a full retreat: dodging out of range stops the farm and the magnet drags the
-- player straight back into the same box.
local keepR=0
if C.AutoAttackEnabled then
keepR=math.clamp(tonumber(C.AutoAttackRadius)or 15,4,40)
end
-- How far up we would have to go to be clear of every box we are standing in.
-- Most attack boxes are short and flat, so going straight up is both the
-- shortest move and the one no horizontal box can follow.
local upNeed=0
for _,t in ipairs(threats)do
local r=t.cf:PointToObjectSpace(p)
if math.abs(r.X)<=t.size.X *.5+3 and math.abs(r.Z)<=t.size.Z *.5+3 then
local need=t.size.Y *.5+4-r.Y
if need>upNeed then upNeed=need
end
end
end
-- Pass 1 is pure math (no raycasts): reject anything inside a box and rank by
-- distance from every threat. Pass 2 raycasts only the best few candidates, so
-- a typical dodge costs 2 raycasts instead of one per sample.
local cands={}
if upNeed>0 and upNeed<=60 then
-- Pure vertical escape gets a big score bonus: it clears every flat box at once
-- and cannot be tracked horizontally.
cands[#cands+1]={pos=p+Vector3.new(0,upNeed,0),mult=1,up=true,bonus=400}
end
for _,dir in ipairs(adDirs)do
cands[#cands+1]={pos=p+dir*dist,mult=1}
end
for i=1,#adDirs,3 do
cands[#cands+1]={pos=p+adDirs[i]*(dist*1.7),mult=1.7}
end
for _,c in ipairs(cands)do
local safe=true
for _,t in ipairs(threats)do
if adInBox(c.pos,t.cf,t.size,3)then safe=false break
end
end
local score=(safe and 1e6 or 0)+(c.bonus or 0)
for _,t in ipairs(threats)do
-- Full 3D distance, not just XZ: otherwise a vertical escape scores as if it
-- were standing on top of the box.
local d=c.pos-t.cf.Position
score=score+math.min(d.Magnitude,50)
if keepR>0 and t.kind==("mob")then
local r=t.inst
local root=r and(r:FindFirstChild(("HumanoidRootPart"))or(r:IsA(("Model"))and r.PrimaryPart))
local rp2=root and root.Position
if rp2 then
local d2=Vector3.new(c.pos.X -rp2.X ,0,c.pos.Z -rp2.Z ).Magnitude
if d2>keepR then
score=score-(d2-keepR)*4
else
score=score+30
end
end
end
end
c.score=score-c.mult*dist*.35
c.safe=safe
end
table.sort(cands,function(a,b)return a.score>b.score end)
local rp=RaycastParams.new()
rp.FilterType =Enum.RaycastFilterType .Exclude
rp.FilterDescendantsInstances =excl
for _,c in ipairs(cands)do
local cand=c.pos
local delta=cand-p
local flat=Vector3.new(delta.X,0,delta.Z)
local blocked=false
if flat.Magnitude >.5 then
local res=workspace:Raycast(origin,flat,rp)
if res and(res.Position -origin).Magnitude <flat.Magnitude -1.5 then blocked=true
end
end
if not blocked then
if c.up then
-- Upward escape: check the ceiling instead of the ground.
local res=workspace:Raycast(origin,Vector3.new(0,delta.Y +3,0),rp)
if not(res and(res.Position -origin).Magnitude <delta.Y)then
return cand
end
else
local down=workspace:Raycast(cand+Vector3.new(0,6,0),Vector3.new(0,-40,0),rp)
local gy=down and down.Position .Y
if gy and math.abs(gy-p.Y )<16 then
return cand
end
end
end
end
return nil
end
local
function adDodge(threats,lookAt,snap)
if not C.AutoDodgeEnabled then
return false
end
local now=os.clock()
-- One burst at a time. A snap finishes in two Heartbeats, so 30 ms is enough to
-- keep two overlapping dodges from fighting each other.
if now-adLast<.03 then
return false
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if not hrp or not hum or hum.Health <=0 then
return false
end
local dist=math.clamp(tonumber(C.AutoDodgeDist)or 12,4,40)
if snap then
-- Teleporting the full dodge distance is a big position delta the server can
-- rubber-band. Snap only as far as the box actually needs.
local need=0
for _,t in ipairs(threats)do
if adInBox(hrp.Position,t.cf,t.size,adLead)then
local ext=math.max(t.size.X,t.size.Z)*.5+3
if ext>need then need=ext
end
end
end
if need>0 then dist=math.clamp(math.min(dist,need),4,40)
end
end
local excl={ch}
for _,t in ipairs(threats)do
if t.kind==("mob")or(t.inst and t.inst.Parent)then excl[#excl+1]=t.inst
end
end
local dest=adEscape(hrp,threats,dist,excl)
if not dest then
return false
end
-- Hold until the latest-expiring box that we are standing in is gone. Leaving
-- early drops us back inside a live box, which is what "still takes damage"
-- looked like: the snap worked, then gravity and the Humanoid put us back.
local holdDur=.1
if snap then
for _,t in ipairs(threats)do
if adInBox(dest,t.cf,t.size,3)or adInBox(hrp.Position,t.cf,t.size,adLead)then
local rem=(t.expire or 0)-os.clock()
if rem>holdDur then holdDur=rem
end
end
end
-- Never freeze longer than an attack window: the player is standing still.
holdDur=math.min(holdDur,.6)
end
if adDashTo(ch,hrp,dest,lookAt,snap,holdDur)then
adLast=os.clock()
Z._adLast =adLast
return true
end
return false
end
-- React on the frame a threat appears instead of waiting for the next tick.
function adTry()
if not C.AutoDodgeEnabled then
return
end
local ch=l.Character
local hrp=ch and ch:FindFirstChild(("HumanoidRootPart"))
local hum=ch and ch:FindFirstChildOfClass(("Humanoid"))
if not hrp or not hum or hum.Health <=0 then
return
end
local p=hrp.Position
local now=os.clock()
local threats={}
local urgent=nil
for inst,t in pairs(adThreats)do
if inst.Parent and now<=t.expire then
if t.kind~=("mob")and inst:IsA(("BasePart"))then
local raw=inst.Size
local sz=raw
if t.prev then
local grow=raw-t.prev
local cap=Vector3.new(raw.X *.5,raw.Y *.5,raw.Z *.5)
sz=raw+Vector3.new(math.clamp(grow.X,-cap.X,cap.X),math.clamp(grow.Y,-cap.Y,cap.Y),math.clamp(grow.Z,-cap.Z,cap.Z))
end
t.prev=raw
t.cf=inst.CFrame
t.size=sz
end
threats[#threats+1]=t
local inside=adInBox(p,t.cf,t.size,adLead)
if inside and(not urgent or t.expire<urgent.expire)then urgent=t
end
if not inside then
-- Clear of this box: let the next attack from the same source fire a burst
-- without waiting out the cooldown from the last one we dodged.
t.dodgedAt=nil
end
end
end
if not urgent then
return
end
local cd=math.clamp(tonumber(C.AutoDodgeCooldown)or .8,.2,3)
if now-(urgent.dodgedAt or -1e9)>=cd then
-- The box is already on top of us: snap out this frame. A velocity burst would
-- spend the whole windup accelerating and still eat the hit.
if adDodge(threats,urgent.cf.Position,true)then
local np=hrp.Position
-- Still inside (box moved with us, or the snap landed in a wider box): leave
-- the cooldown unset so the next tick can snap again instead of standing there.
if not adInBox(np,urgent.cf,urgent.size,adLead)then urgent.dodgedAt=now
end
end
end
end
local
function adMonitor(myGen)
local lastChar=nil
while C.AutoDodgeEnabled and adGen==myGen do
I.Heartbeat :Wait()
local now=os.clock()
local ch=l.Character
if ch~=lastChar then
lastChar=ch
Z._adDashUntil =0
end
for inst,t in pairs(adThreats)do
if not inst.Parent or now>t.expire then
adThreats[inst]=nil
end
end
adScanMobs()
adTry()
end
end
local
function adSet(v)
adGen=adGen+1
adClearConns()
adThreats={}
Z._adDashUntil =0
Z._adDashSnap =false
C.AutoDodgeEnabled =v and true or false
s()
if C.AutoDodgeEnabled then
for _,part in ipairs(b:GetTagged(("AttackBoxTelegraph")))do adTelegraph(part)
end
adTrack(b:GetInstanceAddedSignal(("AttackBoxTelegraph")):Connect(adTelegraph))
local
function mobHook(m)
if not m or m==l.Character or c:GetPlayerFromCharacter(m)then
return
end
adTrack(m:GetAttributeChangedSignal(("_State")):Connect(
function()
local st=m:GetAttribute(("_State"))
if C.AutoDodgeEnabled and adIsCombat(st)then
adMobThreat(m)
adTry()
end
end))
local st=m:GetAttribute(("_State"))
if adIsCombat(st)then adMobThreat(m)
end
end
for _,m in ipairs(b:GetTagged(("Mob")))do mobHook(m)
end
for _,m in ipairs(b:GetTagged(("Combatant")))do mobHook(m)
end
adTrack(b:GetInstanceAddedSignal(("Mob")):Connect(mobHook))
adTrack(b:GetInstanceAddedSignal(("Combatant")):Connect(mobHook))
adTrack(workspace.DescendantAdded :Connect(
function(obj)
if C.AutoDodgeEnabled and obj:IsA(("BasePart"))then adFallback(obj)
end
end))
KILL.spawn(adMonitor,adGen)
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
