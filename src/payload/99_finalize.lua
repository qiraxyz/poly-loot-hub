-- 99_finalize: session init and restore saved config
local
function od(f,c,I,Y,F,b,d)
local o={}
local V,X=pcall(
function()
local V=game:GetService(("CoreGui"))
local X=Instance.new (("ScreenGui"))X.Name =f X.ResetOnSpawn =false X.IgnoreGuiInset =true X.DisplayOrder =998 X.Enabled =C[b]==true pcall(
function()
if syn and syn.protect_gui then syn.protect_gui (X)
end
end)pcall(
function()X.Parent =(gethui and gethui())or V
end)
if not X.Parent then X.Parent =l:WaitForChild(("PlayerGui"))
end
local D=math.clamp (tonumber(C[c])or Y,.05,1)
local M=math.clamp (tonumber(C[I])or F,0,.95)
local p=Instance.new (("Frame"))p.AnchorPoint =Vector2.new (1,0)p.Position =UDim2.new (D,0,M,0)p.AutomaticSize =Enum.AutomaticSize .XY p.Size =UDim2.new (0,0,0,0)p.BackgroundColor3 =Color3.new (0,0,0)p.BackgroundTransparency =.4 p.BorderSizePixel =0 p.Active =true p.Visible =C[b]==true p.Parent =X;
(Instance.new (("UICorner"),p)).CornerRadius =UDim.new (0,6)
local a=Instance.new (("UIPadding"))a.PaddingLeft =UDim.new (0,8)a.PaddingRight =UDim.new (0,8)a.PaddingTop =UDim.new (0,5)a.PaddingBottom =UDim.new (0,5)a.Parent =p
local t=Instance.new (("TextLabel"))t.AutomaticSize =Enum.AutomaticSize .XY t.Size =UDim2.new (0,0,0,0)t.BackgroundTransparency =1 t.Font =Enum.Font .Code t.TextSize =13 t.RichText =true t.TextXAlignment =Enum.TextXAlignment .Left t.TextColor3 =Color3.new (1,1,1)t.Text =("")t.Parent =p
local Z,j,P,L,H=false,nil,0,0 KILL.track(p.InputBegan :Connect(
function(f)
if f.UserInputType ==Enum.UserInputType .MouseButton1 or f.UserInputType ==Enum.UserInputType .Touch then Z=true j=Vector2.new (f.Position .X ,f.Position .Y )P=p.AbsolutePosition .X +p.AbsoluteSize .X L=p.AbsolutePosition .Y
if H then pcall(
function()H:Disconnect()
end)H=nil
end H=f.Changed :Connect(
function()
if f.UserInputState ==Enum.UserInputState .End and Z then Z=false C[c],C[I]=D,M s()
end
end)
end
end))KILL.track(E.InputChanged :Connect(
function(f)
if Z and(j and((f.UserInputType ==Enum.UserInputType .MouseMovement or f.UserInputType ==Enum.UserInputType .Touch )))then
local c=X.AbsoluteSize 
if c.X <1 or c.Y <1 then
return
end D=math.clamp ((((P+f.Position .X )-j.X ))/c.X ,.05,1)M=math.clamp ((((L+f.Position .Y )-j.Y ))/c.Y ,0,.95)p.Position =UDim2.new (D,0,M,0)
end
end))
function o.refresh()
local on=C[b]==true
X.Enabled =on
p.Visible =on
end
function o.reset()D,M=Y,F C[c],C[I]=D,M p.Position =UDim2.new (D,0,M,0)s()
end o.refresh ()KILL.spawn (
function()
local f
while task.wait (.25)do
local c=d()
if c~=f then f=c t.Text =c
end
end
end)
end)
if not V then warn(("[arveliohub] ")..(f..((" widget error: ")..tostring(X))))
end
return o
end do((
function()
local f={{("Fly"),("FlyBind");
("FlyEnabled")};
{("Speed"),("SpeedBind");
("SpeedEnabled")},{("Auto Attack"),("AutoAttackBind");
("AutoAttackEnabled")};
{("Auto Collect"),("AutoCollectBind"),("AutoCollectEnabled")};
{("Inf Jump"),("InfJumpBind");
("InfJumpEnabled")},{("Auto Cast");
("AutoCastBind"),("AutoCastEnabled")},{("Auto Dodge"),("AutoDodgeBind"),("AutoDodgeEnabled")},{("Magnet Farm"),("MagnetFarmBind"),("MagnetFarmEnabled")},{("Noclip"),("NoclipBind"),("NoclipEnabled")},{("Fix Stuck"),("FixStuckBind")},{("Auto Heal"),("HealBind"),("HealEnabled")},{("Auto Item"),("AutoItemBind"),("AutoItemEnabled")};
{("Vex"),("VXBind");
("VXEnabled")},{("Captain");
("CPBind");
("CPEnabled")},{("Dungeon"),("DGBind"),("DGEnabled")},{("Dark");
("DKBind"),("DKEnabled")},{("Event");
("DEBind"),("DEEnabled")},{("Yeti");
("DEYetiBind"),("DEYetiEnabled")};
{("Menu");
("MenuBind");
nil}}
local
function c()
local c={("<font color=\"#9aa0a6\">Keybinds (drag me)</font>")}
for f,I in ipairs(f)do
local E=C[I[2]]
if type(E)==("string")and(E~=("")and E~=("None"))then
local f=I[3]and C[I[3]]c[#c+1]=("<font color=\"%s\">[%s] %s</font>"):format(f and ("#6CFF8A")or ("#E8E8E8"),E,I[1])
end
end
return table.concat (c,("\
"))
end
if not Z.Mobile then t.KW =od(("kw_keys"),("KeyWidgetX"),("KeyWidgetY"),.99,.35,("KeyWidget"),c)
end
end))()
end KILL.track(E.InputBegan :Connect(
function(f,c)
if c then
return
end
local I=f.KeyCode .Name 
if I==C.FlyBind and C.FlyBind ~=("None")then
local f=not C.FlyEnabled j(("FlyEnabled"),f)G(f)
end
if I==C.SpeedBind and C.SpeedBind ~=("None")then
local f=not C.SpeedEnabled j(("SpeedEnabled"),f)Z.Speed (f)
end
if I==C.AutoAttackBind and C.AutoAttackBind ~=("None")then
local f=not C.AutoAttackEnabled j(("AutoAttackEnabled"),f)Z.AutoAttack (f)
end
if I==C.AutoCollectBind and C.AutoCollectBind ~=("None")then
local f=not C.AutoCollectEnabled j(("AutoCollectEnabled"),f)Z.AutoCollect (f)
end
if I==C.InfJumpBind and C.InfJumpBind ~=("None")then
local f=not C.InfJumpEnabled j(("InfJumpEnabled"),f)Z.InfJump (f)
end
if I==C.AutoCastBind and C.AutoCastBind ~=("None")then
local f=not C.AutoCastEnabled C.AutoCastEnabled =f s()j(("AutoCastEnabled"),f)
end
if I==C.AutoDodgeBind and C.AutoDodgeBind ~=("None")then
local f=not C.AutoDodgeEnabled j(("AutoDodgeEnabled"),f)Z.AutoDodge (f)
end
if I==C.MagnetFarmBind and C.MagnetFarmBind ~=("None")then
local f=not C.MagnetFarmEnabled j(("MagnetFarmEnabled"),f)Z.MagnetFarm (f)
end
if I==C.NoclipBind and C.NoclipBind ~=("None")then
local f=not C.NoclipEnabled j(("NoclipEnabled"),f)Z.Noclip (f)
end
if I==C.FixStuckBind and C.FixStuckBind ~=("None")then
if Z.FixStuck then pcall(Z.FixStuck) end
end
if I==C.HealBind and C.HealBind ~=("None")then
local f=not C.HealEnabled
if Z.AutoHeal then Z.AutoHeal (f) end
end
if I==C.AutoItemBind and C.AutoItemBind ~=("None")then
local f=not C.AutoItemEnabled
if Z.AutoItem then Z.AutoItem (f) end
end
if I==C.VXBind and C.VXBind ~=("None")then
local f=not C.VXEnabled j(("VXEnabled"),f)Z.Vex (f)
end
if I==C.DGBind and C.DGBind ~=("None")then
local f=not C.DGEnabled j(("DGEnabled"),f)Z.DungeonGeneral (f)
end
if I==C.DKBind and C.DKBind ~=("None")then
local f=not C.DKEnabled j(("DKEnabled"),f)Z.DarkFarm (f)
end
if I==C.DEBind and C.DEBind ~=("None")then
local f=not C.DEEnabled j(("DEEnabled"),f)Z.DungeonEvent (f)
end
if I==C.DEYetiBind and C.DEYetiBind ~=("None")then
local f=not C.DEYetiEnabled j(("DEYetiEnabled"),f)Z.YetiBoss (f)
end
if I==C.CPBind and C.CPBind ~=("None")then
local f=not C.CPEnabled j(("CPEnabled"),f)Z.Captain (f)
end
end))
local
function destroyNamedGui(name)
local roots={}
if gethui then
local ok,h=pcall(gethui)
if ok and h then roots[#roots+1]=h
end
end
local ok,cg=pcall(
function()
return game:GetService(("CoreGui"))
end)
if ok and cg then roots[#roots+1]=cg
end
local ok2,pg=pcall(
function()
return l.PlayerGui 
end)
if ok2 and pg then roots[#roots+1]=pg
end
for f,root in ipairs(roots)do
local gui=root and root:FindFirstChild(name)
if gui then pcall(
function()gui:Destroy()
end)
end
end
end
function Z.StopAll()
local prev=(getgenv()).NotifyEnabled;
(getgenv()).NotifyEnabled =false
pcall(G,false);
pcall(W,false);
pcall(L,false);
pcall(R,false);
pcall(Q,false);
pcall(N,false);
pcall(i,false);
if Z.AutoDodge then pcall(Z.AutoDodge ,false)
end
if Z.MagnetFarm then pcall(Z.MagnetFarm ,false)
end
pcall(cd,false);
pcall(Ed,false);
if Z.DungeonGeneral then pcall(Z.DungeonGeneral ,false)
end
if Z.DungeonEvent then pcall(Z.DungeonEvent ,false)
end
if Z.YetiBoss then pcall(Z.YetiBoss ,false)
end
pcall(Yd,false);
C.AutoSellOn =false
if Z.SellInit then pcall(Z.SellInit ,false)
end
if Z.PortalEsp then pcall(Z.PortalEsp ,false)
end
if Z.PortalArrows then pcall(Z.PortalArrows ,false)
end
if Z.EntityEsp then pcall(Z.EntityEsp ,false)
end
if Z.PerfReset then pcall(Z.PerfReset)
end
if Z.AutoFixStuck then pcall(Z.AutoFixStuck ,false)
end
if Z.AutoHeal then pcall(Z.AutoHeal ,false)
end
if Z.AutoItem then pcall(Z.AutoItem ,false)
end
pcall(j,("AutoSellOn"),false);
m.flyByFarm =false;
for key in pairs(D)do
if key:match(("Enabled$"))then(getgenv())[key]=false
end
end;
if t.KW and t.KW .refresh then pcall(t.KW .refresh )
end;
(getgenv()).NotifyEnabled =prev
end
function Z.Restore()
if(getgenv()).ARVELIOHUB_KILLED then
return
end
if C.FlyEnabled and((C.VXEnabled or C.CPEnabled or C.MagnetFarmEnabled or C.DGEnabled or C.DEEnabled or C.DEYetiEnabled or C.DKEnabled ))then m.flyByFarm =true
end
if C.FlyEnabled then k()j(("FlyEnabled"),true)
end
if C.SpeedEnabled then W(true)j(("SpeedEnabled"),true)
end
if C.AutoAttackEnabled then L(true)j(("AutoAttackEnabled"),true)
end
if C.AutoCollectEnabled then R(true)j(("AutoCollectEnabled"),true)
end
if C.InfJumpEnabled then Q(true)j(("InfJumpEnabled"),true)
end
if C.NoclipEnabled then N(true)j(("NoclipEnabled"),true)
end
if C.AntiKnockbackEnabled then i(true)j(("AntiKnockbackEnabled"),true)
end
if C.AutoDodgeEnabled and Z.AutoDodge then Z.AutoDodge (true)
end
if C.MagnetFarmEnabled and Z.MagnetFarm then Z.MagnetFarm (true)
end
if C.AutoSellOn and Z.SellInit then pcall(Z.SellInit ,true)j(("AutoSellOn"),true)
end
if C.VXEnabled then cd(true)j(("VXEnabled"),true)
end
if C.CPEnabled then Ed(true)j(("CPEnabled"),true)
end
if C.DGEnabled and Z.DungeonGeneral then Z.DungeonGeneral (true)
end
if C.DEEnabled and Z.DungeonEvent then Z.DungeonEvent (true)
end
if C.DEYetiEnabled and Z.YetiBoss then Z.YetiBoss (true)
end
if C.DKEnabled then Yd(true)j(("DKEnabled"),true)
end
if C.EspPortals then Z.PortalEsp (true)
end
if C.EspArrows then Z.PortalArrows (true)
end
if C.EspEntityEnabled and Z.EntityEsp then Z.EntityEsp (true)
else
j(("EspEntityEnabled"),false)
end
if (C.PerfMode or C.FpsBoost or C.RenderReduce) and Z.PerfSync then pcall(Z.PerfSync)
end
if C.AutoEquipEnabled and Z.AutoEquipWeapon then
  Z.AutoEquipWeapon (true)
else
  j(("AutoEquipEnabled"),false)
end
if C.AutoFixStuckEnabled and Z.AutoFixStuck then
  Z.AutoFixStuck(true)
else
  j(("AutoFixStuckEnabled"),false)
end
if C.HealEnabled and Z.AutoHeal then
  Z.AutoHeal (true)
else
  j(("HealEnabled"),false)
end
if C.AutoItemEnabled and Z.AutoItem then
  Z.AutoItem (true)
else
  j(("AutoItemEnabled"),false)
end
if Z.SetAccent then pcall(Z.SetAccent ,C.AccentCol or("DC3232"))
end
-- Keep config-backed dropdowns in sync after autoload/restore/config load.
if t.CastPick then j(("CastPick"),Z.PickArray (Z.CAST_PICK_VALUES ,C.CastPick ))
end
if t.MagnetPick then j(("MagnetPick"),Z.PickArray (Z.MAGNET_PICK_VALUES ,C.MagnetPick ))
end
if t.MagnetMode then j(("MagnetMode"),tostring (C.MagnetMode or("Nearest All")))
end
if t.DGDungeon then j(("DGDungeon"),tostring (C.DGDungeon or("Auto (Any)")))
end
if t.DEDungeon then j(("DEDungeon"),tostring (C.DEDungeon or("Yeti Peak")))
end
if t.HealFood and Z.AutoConsume then j(("HealFood"),Z.AutoConsume.pickDisplay (("heal"),C.HealFood ))
end
if t.AutoItemList and Z.AutoConsume then j(("AutoItemList"),Z.AutoConsume.pickDisplay (("item"),C.AutoItemList ))
end
j(("CombatNoHitRespawnEnabled"),C.CombatNoHitRespawnEnabled ==true);
j(("NotifyEnabled"),C.NotifyEnabled ==true);
j(("KeyWidget"),C.KeyWidget ==true);
j(("AutoHideMenu"),C.AutoHideMenu ==true);
j(("AutoExec"),C.AutoExec ==true);
if t.KW and t.KW .refresh then pcall(t.KW .refresh )
end
end
function Z.ExecURL()
local f=tostring (C.AutoExecURL or(""))
if f==("")then
local c=(getgenv()).ARVELIOHUB_PAYLOAD_URL or(getgenv()).ARVELIOHUB_SELF_URL 
f=tostring (c or(""))
end
if f==("")then
f=("https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_payload.lua")
end
return f
end
local
function queueFn()
return queue_on_teleport or queueonteleport or(syn and syn.queue_on_teleport)
end
function Z.QueueExec()
local f=queueFn ()
if type(f)~=("function")then
return false,("queue_on_teleport is not supported by this executor")
end
local c=("loadstring(game:HttpGet(%q))()"):format(Z.ExecURL ())
local I,E=pcall(f,c)
return I,E
end
function Z.ClearQueue()
local f=queueFn ()
if type(f)==("function")then pcall(f,(""))
end
end
function Z.Kill()
if(getgenv()).ARVELIOHUB_KILLED then
return
end
(getgenv()).ARVELIOHUB_KILLED =true
pcall(Z.StopAll);
pcall(Z.ClearQueue);
pcall(
function()f:Notify({Title =("arveliohub"),Content =("Script stopped."),Duration =2})
end)
task.delay (.35,
function()
if KILL then pcall(KILL.off)
end
pcall(
function()
if f.Unload then f:Unload()
end
end)
destroyNamedGui (("kw_hud"));
destroyNamedGui (("kw_keys"));
destroyNamedGui (("FlyBtns"));
destroyNamedGui (("kw_portal_arrows"));
destroyNamedGui (("kw_portal_esp"));
destroyNamedGui (("arveliohub_loading"));
Z.Win =nil
end)
end
task.defer (
function()
local lu=(getgenv()).ARVELIOHUB_LOAD_UI or _G.ARVELIOHUB_LOAD_UI 
if lu and lu.setStatus then pcall(lu.setStatus,("Finalizing..."),.95)
end
Z.Restore ()
if lu and lu.close then pcall(lu.close)
end
destroyNamedGui (("arveliohub_loading"))
if C.AutoHideMenu then
local key=(C.MenuBind ==("Zero")and ("0"))or tostring (C.MenuBind or ("0"))
pcall(
function()dd:Notify({Title =("arveliohub"),Content =("Menu hidden. Press [%s] to open."):format(key),Duration =5,Force =true})
end)
end
if C.AutoExec then pcall(Z.QueueExec)
end
local f=(getgenv()).ARVELIOHUB_LOADED_CONFIG 
if type(f)==("string")and f~=("")then pcall(
function()dd:Notify({Title =("Config"),Content =("Autoloaded: ")..f,Duration =3})
end)
end
end)
