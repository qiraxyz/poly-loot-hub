-- 99_finalize: session init and restore saved config
local
function od(f,c,I,Y,F,b,d)
local o={}
local V,X=pcall(
function()
local V=game:GetService(("CoreGui"))
local X=Instance.new (("ScreenGui"))X.Name =f X.ResetOnSpawn =false X.IgnoreGuiInset =true X.DisplayOrder =998 pcall(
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
local p=Instance.new (("Frame"))p.AnchorPoint =Vector2.new (1,0)p.Position =UDim2.new (D,0,M,0)p.AutomaticSize =Enum.AutomaticSize .XY p.Size =UDim2.new (0,0,0,0)p.BackgroundColor3 =Color3.new (0,0,0)p.BackgroundTransparency =.4 p.BorderSizePixel =0 p.Active =true p.Parent =X;
(Instance.new (("UICorner"),p)).CornerRadius =UDim.new (0,6)
local a=Instance.new (("UIPadding"))a.PaddingLeft =UDim.new (0,8)a.PaddingRight =UDim.new (0,8)a.PaddingTop =UDim.new (0,5)a.PaddingBottom =UDim.new (0,5)a.Parent =p
local t=Instance.new (("TextLabel"))t.AutomaticSize =Enum.AutomaticSize .XY t.Size =UDim2.new (0,0,0,0)t.BackgroundTransparency =1 t.Font =Enum.Font .Code t.TextSize =13 t.RichText =true t.TextXAlignment =Enum.TextXAlignment .Left t.TextColor3 =Color3.new (1,1,1)t.Text =("")t.Parent =p
local Z,j,P,L=false,nil,0,0 p.InputBegan :Connect(
function(f)
if f.UserInputType ==Enum.UserInputType .MouseButton1 or f.UserInputType ==Enum.UserInputType .Touch then Z=true j=Vector2.new (f.Position .X ,f.Position .Y )P=p.AbsolutePosition .X +p.AbsoluteSize .X L=p.AbsolutePosition .Y f.Changed :Connect(
function()
if f.UserInputState ==Enum.UserInputState .End and Z then Z=false C[c],C[I]=D,M s()
end
end)
end
end)E.InputChanged :Connect(
function(f)
if Z and(j and((f.UserInputType ==Enum.UserInputType .MouseMovement or f.UserInputType ==Enum.UserInputType .Touch )))then
local c=X.AbsoluteSize 
if c.X <1 or c.Y <1 then
return
end D=math.clamp ((((P+f.Position .X )-j.X ))/c.X ,.05,1)M=math.clamp ((((L+f.Position .Y )-j.Y ))/c.Y ,0,.95)p.Position =UDim2.new (D,0,M,0)
end
end)
function o.refresh()X.Enabled =C[b]~=false
end
function o.reset()D,M=Y,F C[c],C[I]=D,M p.Position =UDim2.new (D,0,M,0)s()
end o.refresh ()task.spawn (
function()
local f
while task.wait (.25)do
local c=d()
if c~=f then f=c t.Text =c
end
end
end)
end)
if not V then warn(("[kw] ")..(f..((" widget error: ")..tostring(X))))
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
("AutoCastBind"),("AutoCastEnabled")},{("Noclip"),("NoclipBind"),("NoclipEnabled")};
{("Vex"),("VXBind");
("VXEnabled")},{("Captain");
("CPBind");
("CPEnabled")},{("Dungeon");
("DFBind"),("DFEnabled")},{("Dark");
("DKBind"),("DKEnabled")};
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
end E.InputBegan :Connect(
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
if I==C.NoclipBind and C.NoclipBind ~=("None")then
local f=not C.NoclipEnabled j(("NoclipEnabled"),f)Z.Noclip (f)
end
if I==C.VXBind and C.VXBind ~=("None")then
local f=not C.VXEnabled j(("VXEnabled"),f)Z.Vex (f)
end
if I==C.DFBind and C.DFBind ~=("None")then
local f=not C.DFEnabled j(("DFEnabled"),f)Z.DungeonFarm (f)
end
if I==C.DKBind and C.DKBind ~=("None")then
local f=not C.DKEnabled j(("DKEnabled"),f)Z.DarkFarm (f)
end
if I==C.CPBind and C.CPBind ~=("None")then
local f=not C.CPEnabled j(("CPEnabled"),f)Z.Captain (f)
end
end)task.defer (
function()
if C.FlyEnabled and((C.VXEnabled or C.CPEnabled ))then m.flyByFarm =true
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
if C.WinOn ~=false and Z.GentianInit then pcall(Z.GentianInit ,true)j(("WinOn"),true)
end
if C.AutoSellOn and Z.SellInit then pcall(Z.SellInit ,true)j(("AutoSellOn"),true)
end
if C.VXEnabled then cd(true)j(("VXEnabled"),true)
end
if C.CPEnabled then Ed(true)j(("CPEnabled"),true)
end
if C.DFEnabled then bd(true)j(("DFEnabled"),true)
end
if C.DKEnabled then Yd(true)j(("DKEnabled"),true)
end
if C.EspPortals then Z.PortalEsp (true)
end
if C.EspArrows then Z.PortalArrows (true)
end
end)
