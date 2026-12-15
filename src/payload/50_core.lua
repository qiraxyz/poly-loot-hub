-- 50_core: core state, getgenv proxy and notify/keybind helpers
local C=setmetatable({},{__index =
function(f,c)
return(getgenv())[c]
end;
[("__newindex")]=
function(f,c,I)(getgenv())[c]=I
end})
local t={}
local Z={}Z.Mobile =E.TouchEnabled and not E.KeyboardEnabled 
function Z.Kb(f,c)
if Z.Mobile then
return nil
end
return f:Keybind(c)
end
local
function j(f,c)
local I=t[f]
if I then pcall(
function()
if I.Set then I:Set(c,false)
elseif I.SetValue then I:SetValue(c)
end
end)
end
end
local
function P(f)
local I=l.Character 
local E=I and I:FindFirstChild(("HumanoidRootPart"))
local H=I and I:FindFirstChildOfClass(("Humanoid"))
if not E or(H and H.Health <=0)then
return false
end
local Y=E.Position 
local rx,rz,r2=Y.X ,Y.Z ,f*f
for c,I in ipairs(b:GetTagged(("Mob")))do
local E=I.PrimaryPart 
local Y=E and E.Position 
if not Y and I:IsA(("Model"))then Y=(I:GetPivot()).Position 
end
if Y and(I.Parent and(((I:GetAttribute(("Health"))or 0))>0 and not I:GetAttribute(("_Dying"))))then
local dx,dz=Y.X -rx,Y.Z -rz
if dx*dx+dz*dz<=r2 then
return true
end
end
end
for E,Y in ipairs(b:GetTagged(("Combatant")))do
if Y:IsA(("Humanoid"))and Y.Health >0 then
local E=Y.Parent 
if E and(E~=I and not c:GetPlayerFromCharacter(E))then
local c=E:FindFirstChild(("HumanoidRootPart"))or E.PrimaryPart 
if c then
local p=c.Position 
local dx,dz=p.X -rx,p.Z -rz
if dx*dx+dz*dz<=r2 then
return true
end
end
end
end
end
return false
end
local
function L(c)C.AutoAttackEnabled =c s()
if Z.AtkInit then pcall(Z.AtkInit ,c)
end f:Notify({Title =("Auto Attack");
[("Content")]=c and ("Activated (radius: %d)"):format(tonumber(C.AutoAttackRadius )or 15)or ("Deactivated");
[("Duration")]=2})
end
function Z.AutoAttack(f)L(f)j(("AutoAttackEnabled"),f)
end KILL.spawn(
function()
while task.wait (.1)do
if C.AutoAttackEnabled and not(getgenv()).kw_atk_on then pcall(
function()
if not Z._atkTried and Z.AtkInit then Z._atkTried =true pcall(Z.AtkInit ,true)
end
if P(tonumber(C.AutoAttackRadius )or 15)then o:FireServer(1)
end
end)
end
end
end)
