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
