-- 20_hud: AFK timer + FPS overlay and anti-idle
local d=workspace.CurrentCamera do
local f=("BottomLeft")
local c,E=pcall(
function()
local c=game:GetService(("VirtualUser"))
local E=game:GetService(("CoreGui"))KILL.track(l.Idled :Connect(
function()pcall(
function()c:CaptureController()c:ClickButton2(Vector2.new (0,0))
end)
end))
local Y={TopLeft ={Vector2.new (0,0);
UDim2.new (0,8,0,8)},TopRight ={Vector2.new (1,0),UDim2.new (1,-8,0,8)};
[("BottomLeft")]={Vector2.new (0,1),UDim2.new (0,8,1,-8)},BottomRight ={Vector2.new (1,1);
UDim2.new (1,-8,1,-8)}}
local F=Y[f]or Y.BottomLeft 
local b=Instance.new (("ScreenGui"))b.Name =("kw_hud")b.ResetOnSpawn =false b.IgnoreGuiInset =true b.DisplayOrder =999 pcall(
function()
if syn and syn.protect_gui then syn.protect_gui (b)
end
end)pcall(
function()b.Parent =(gethui and gethui())or E
end)
if not b.Parent then b.Parent =l:WaitForChild(("PlayerGui"))
end
local d=Instance.new (("Frame"))d.AnchorPoint =F[1]d.Position =F[2]d.AutomaticSize =Enum.AutomaticSize .XY d.Size =UDim2.new (0,0,0,0)d.BackgroundColor3 =Color3.new (0,0,0)d.BackgroundTransparency =.55 d.BorderSizePixel =0 d.Active =false d.Parent =b
local o=Instance.new (("UICorner"))o.CornerRadius =UDim.new (0,6)o.Parent =d
local V=Instance.new (("UIPadding"))V.PaddingLeft =UDim.new (0,8)V.PaddingRight =UDim.new (0,8)V.PaddingTop =UDim.new (0,4)V.PaddingBottom =UDim.new (0,4)V.Parent =d
local X=Instance.new (("TextLabel"))X.AutomaticSize =Enum.AutomaticSize .XY X.Size =UDim2.new (0,0,0,0)X.BackgroundTransparency =1 X.Font =Enum.Font .Code X.TextSize =13 X.TextColor3 =Color3.new (1,1,1)X.TextTransparency =.1 X.Text =("AFK 00:00:00  |  -- FPS")X.Parent =d
local D=os.clock ()
local M,p=0,0 KILL.track(I.Heartbeat :Connect(
function(f)M=M+1 p=p+f
if p>=.5 then
local f=math.floor (M/p+.5)M,p=0,0
local c=math.floor (os.clock ()-D)X.Text =string.format (("AFK %02d:%02d:%02d  |  %d FPS"),math.floor (c/3600),math.floor (((c%3600))/60),c%60,f)
end
end))
end)
if not c then warn(("[kw] hud/afk error: ")..tostring(E))
end
end
