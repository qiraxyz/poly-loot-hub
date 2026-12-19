-- 80_movement: fly / speed / noclip / infinite jump
local A={Active =false}
local S={Active =false}
local w={Active =false}
local e={Active =false;
[("WF")]={Active =false}}
local v={Active =false}
local x={active =false;
[("bg")]=nil;
[("bv")]=nil;
[("up")]=nil;
[("down")]=nil,vertical =0,btn =0,gui =nil}
local
function n()
if x.gui then pcall(
function()x.gui :Destroy()
end)x.gui =nil
end x.btn =0
if x.bg then pcall(
function()x.bg :Destroy()
end)x.bg =nil
end
if x.bv then pcall(
function()x.bv :Destroy()
end)x.bv =nil
end
if x.up then x.up :Disconnect()x.up =nil
end
if x.down then x.down :Disconnect()x.down =nil
end x.vertical =0 x.active =false x.walking =false
end
function x.mkButtons()
if x.gui then pcall(
function()x.gui :Destroy()
end)x.gui =nil
end x.btn =0
if not C.FlyBtns then
return
end
local f=Instance.new (("ScreenGui"))f.Name =("FlyBtns")f.ResetOnSpawn =false f.DisplayOrder =50 pcall(
function()f.Parent =(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not f.Parent then f:Destroy()
return
end
local
function c(c,I,E)
local Y=Instance.new (("TextButton"))Y.Size =UDim2.fromOffset (64,64)Y.Position =UDim2.new (1,-90,.5,I)Y.BackgroundColor3 =Color3.fromRGB (30,30,36)Y.BackgroundTransparency =.25 Y.TextColor3 =Color3.new (1,1,1)Y.TextSize =30 Y.Font =Enum.Font .GothamBold Y.Text =c Y.AutoButtonColor =true Y.Parent =f
local F=Instance.new (("UICorner"))F.CornerRadius =UDim.new (0,14)F.Parent =Y KILL.track(Y.InputBegan :Connect(
function(f)
if f.UserInputType ==Enum.UserInputType .Touch or f.UserInputType ==Enum.UserInputType .MouseButton1 then x.btn =E
end
end))KILL.track(Y.InputEnded :Connect(
function(f)
if((f.UserInputType ==Enum.UserInputType .Touch or f.UserInputType ==Enum.UserInputType .MouseButton1 ))and x.btn ==E then x.btn =0
end
end))
end c(("▲"),-72,1)c(("▼"),8,-1)x.gui =f
end
local
function k()
local c=l.Character 
if not c then
return
end
local Y=c:FindFirstChild(("HumanoidRootPart"))
local F=c:FindFirstChildOfClass(("Humanoid"))
if not Y or not F then
return
end n()x.active =true
if C.AntiKnockbackEnabled then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end pcall(
function()F.PlatformStand =true
end)x.bg =Instance.new (("BodyGyro"),Y)x.bg .P =90000 x.bg .MaxTorque =Vector3.new (9000000000,9000000000,9000000000)x.bg .CFrame =Y.CFrame x.bv =Instance.new (("BodyVelocity"),Y)x.bv .Velocity =Vector3.zero x.bv .MaxForce =Vector3.new (9000000000,9000000000,9000000000)x.mkButtons ()x.up =KILL.track(E.InputBegan :Connect(
function(f,c)
if c then
return
end
if f.KeyCode ==Enum.KeyCode .E then x.vertical =1
end
if f.KeyCode ==Enum.KeyCode .Q then x.vertical =-1
end
end))x.down =KILL.track(E.InputEnded :Connect(
function(f)
if f.KeyCode ==Enum.KeyCode .E and x.vertical ==1 then x.vertical =0
end
if f.KeyCode ==Enum.KeyCode .Q and x.vertical ==-1 then x.vertical =0
end
end))KILL.spawn(
function()
while x.active do I.RenderStepped :Wait()
local f=l.Character 
local c=f and f:FindFirstChild(("HumanoidRootPart"))
if not c then x.active =false break
end
local Y=math.clamp (tonumber(C.FlySpeed )or 40,5,40)
local F=((((x.vertical ~=0 and x.vertical or x.btn ))*Y)*math.clamp (tonumber(C.FlyVert )or 6,1,11))/10
local b=d.CFrame 
local o=Vector3.zero 
if not E:GetFocusedTextBox()then
local f=E:IsKeyDown(Enum.KeyCode .W )
local c=E:IsKeyDown(Enum.KeyCode .A )
local I=E:IsKeyDown(Enum.KeyCode .S )
local l=E:IsKeyDown(Enum.KeyCode .D )
local d=((l and 1 or 0))-((c and 1 or 0))
local V=((I and 1 or 0))-((f and 1 or 0))
local X=Vector3.new (d,0,V)
if X.Magnitude >0 then X=X.Unit 
end
local D=(b.RightVector *X.X )+(b.LookVector *-X.Z )o=D*Y+Vector3.new (0,F,0)
else o=Vector3.new (0,F,0)
end
local V=false
-- Auto Heal retreat (58_auto_consume): fly to a spot outside the enemy area
-- before eating. Takes priority over the farm/magnet step so the retreat is
-- not dragged straight back into the mob.
if Z._healGoal and os.clock ()<(Z._healUntil or 0)then
local g=Z._healGoal
local d2=Vector3.new (g.X -c.Position .X ,0,g.Z -c.Position .Z )
local mag=d2.Magnitude
if mag<=1.5 then
Z._healGoal =nil
else
local spd=math.min (mag*8,Y)
o=Vector3.new ((d2.Unit .X)*spd,(g.Y -c.Position .Y)*6,(d2.Unit .Z)*spd)
b=CFrame.lookAt (c.Position ,c.Position +d2.Unit )
end
elseif Z._healActive and os.clock ()<(Z._healHoldUntil or 0)then
-- Drinking / waiting for HP to rise: hold still and skip every farm step so
-- the magnet, dungeon path and dodge cannot drag the player back into the mob.
o=Vector3.zero
elseif A.Active and A.Step then
local f,I,g=A.Step (c,Y)
if g then V=true
elseif f then o=f
if I then b=I
end
end
elseif w.Active and w.Step then
local f,I=w.Step (c,Y)
if f then o=f
if I then b=I
end
end
elseif S.Active and S.Step then
local f,I=S.Step (c,Y)
if f then o=f
if I then b=I
end
end
elseif e.Active and e.Step then
local f,I,g=e.Step (c,Y)
if g then V=true
elseif f then o=f
if I then b=I
end
end
elseif e.WF .Active and e.WF .Step then
local f,I=e.WF .Step (c,Y)
if f then o=f
if I then b=I
end
end
elseif v.Active and v.Step then
local f,I=v.Step (c,Y)
if f then o=f
if I then b=I
end
end
elseif C.MagnetFarmEnabled and Z.MagnetStep then
local f,I=Z.MagnetStep (c,Y)
if f then o=f
if I then b=I
end
end
end
if Z._adDashUntil and os.clock()<Z._adDashUntil and Z.DodgeStep and not(Z._healActive and os.clock ()<(Z._healHoldUntil or 0))then
local df,dl=Z.DodgeStep (c)
if df then o=df
if dl then b=dl
end
end
end
if V~=x.walking then x.walking =V pcall(
function()
local c=f:FindFirstChildOfClass(("Humanoid"))
local I=V and Vector3.zero or Vector3.new (9000000000,9000000000,9000000000)x.bv .MaxForce =I x.bg .MaxTorque =I
if c then c.PlatformStand =not V
end
end)
end
if not V then x.bv .Velocity =o x.bg .CFrame =b
end
end
end)f:Notify({Title =("Fly"),Content =("Activated (E=Up, Q=Down)");
[("Duration")]=2})
end
local
function B()n()
local c=l.Character 
if c then
local f=c:FindFirstChildOfClass(("Humanoid"))
if f then pcall(
function()f.PlatformStand =false
end)
end
end f:Notify({Title =("Fly"),Content =("Deactivated"),Duration =2})
end
local
function G(f)C.FlyEnabled =f s()
if f and C.AntiKnockbackEnabled then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end
if f then k()
else B()
end
end KILL.track(l.CharacterAdded :Connect(
function(f)task.wait (.5)
if C.FlyEnabled then k()
end
if C.SpeedEnabled then
local c=f:WaitForChild(("Humanoid"),5)
if c then c.WalkSpeed =C.WalkSpeed 
end
end
if C.AntiKnockbackEnabled then T()
end
end))
local
function W(c)
if K.speed then K.speed :Disconnect()K.speed =nil
end C.SpeedEnabled =c s()
local E=l.Character 
local Y=E and E:FindFirstChildOfClass(("Humanoid"))
if c then
if Y then Y.WalkSpeed =C.WalkSpeed 
end K.speed =KILL.track(I.Stepped :Connect(
function()
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c and c.WalkSpeed ~=C.WalkSpeed then c.WalkSpeed =C.WalkSpeed 
end
end))f:Notify({Title =("Speed"),Content =("Walk speed: %d"):format(C.WalkSpeed );
[("Duration")]=2})
else
if Y then Y.WalkSpeed =16
end f:Notify({Title =("Speed"),Content =("Deactivated"),Duration =2})
end
end
function Z.Speed(f)W(f)j(("SpeedEnabled"),f)
end
