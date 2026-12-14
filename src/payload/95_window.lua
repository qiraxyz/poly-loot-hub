-- 95_window: WindUI window creation
local dd=((
function()
local c=tonumber(f.UIScale )or 1
local I=(workspace.CurrentCamera and workspace.CurrentCamera .ViewportSize )or Vector2.new (1280,720)
local E=math.max (300,math.floor (I.X /c-20))
local Y=math.max (220,math.floor (I.Y /c-60))
return f:CreateWindow({Title =("arveliohub");
[("Icon")]=("crosshair"),Theme =("Dark");
[("Folder")]=V;
[("Size")]=UDim2.fromOffset ((((tonumber(C.MenuW )or 0))>=300)and math.min (C.MenuW ,E)or math.min (480,E),(((tonumber(C.MenuH )or 0))>=200)and math.min (C.MenuH ,Y)or math.min (420,Y));
[("MinSize")]=Vector2.new (math.min (340,E),52);
[("MaxSize")]=Vector2.new (E,Y),OpenButton ={Title =("Menu"),Enabled =true;
[("Draggable")]=true}})
end))()
do
local ok,themes=pcall(
function()
return f:GetThemes()
end)
local base=ok and type(themes)==("table")and themes.Dark or nil
if type(base)==("table")then
local theme={}
for c,I in pairs(base)do theme[c]=I
end theme.Name =("arveliohub")theme.Background =Color3.fromRGB(0,0,0)theme.Dialog =Color3.fromRGB(10,10,10)theme.Button =Color3.fromRGB(30,30,30)theme.Outline =Color3.fromRGB(45,45,45)theme.Accent =Color3.fromRGB(125,85,255)theme.Icon =Color3.fromRGB(125,85,255)theme.Toggle =Color3.fromRGB(125,85,255)theme.Slider =Color3.fromRGB(125,85,255)theme.Checkbox =Color3.fromRGB(125,85,255)theme.Primary =Color3.fromRGB(125,85,255)pcall(
function()
f:AddTheme(theme)f:SetTheme(("arveliohub"))
end)
end
end Z.Win =dd Z.TABS_OPT ={("Combat");
("Movement");
("Other");
("Inventory");
("Collect"),("Dungeon Pumpkin");
("Dungeon Dark"),("Heroes")}Z.LAZY ={Inventory =true;
[("Collect")]=true,[("Dungeon Pumpkin")]=true,[("Dungeon Dark")]=true;
[("Heroes")]=true}Z._stub =nil Z._stub =setmetatable({},{__index =
function()
return
function()
return Z._stub 
end
end,__call =
function()
return Z._stub 
end})Z._lazyList ={}do
local f=table.unpack or unpack
local c={Section =true,Group =true;
[("Toggle")]=true;
[("Slider")]=true;
[("Button")]=true;
[("Keybind")]=true,Input =true;
[("Dropdown")]=true,Paragraph =true;
[("Space")]=true;
[("Divider")]=true;
[("Colorpicker")]=true;
[("Tab")]=true}
local I={}
local
function E(f,c)
return setmetatable({__m =f;
[("__a")]=c,__kids ={},__acts ={};
[("__real")]=nil},I)
end I.__index =
function(f,I)
return
function(Y,...)
if Y~=f then
return nil
end
local F=rawget(f,("__real"))
if F then
local f=F[I]
if type(f)==("function")then
return f(F,...)
end
return f
end
local b={...}
if c[I]then
local c=E(I,b)
local Y=rawget(f,("__kids"))Y[#Y+1]=c
return c
end
local l=(rawget(f,("__a")))[1]
local d=rawget(f,("__m"))
if type(l)==("table")and((I==("Set")or I==("SetValue")or I==("SetDesc")or I==("SetTitle")))then
if I==("SetDesc")then l.Desc =b[1]
elseif I==("SetTitle")then l.Title =b[1]
elseif d==("Slider")then
if type(l.Value )==("table")then l.Value .Default =b[1]
end
elseif d==("Colorpicker")then l.Default =b[1]
else l.Value =b[1]
end
return nil
end
local o=rawget(f,("__acts"))o[#o+1]={I;
b}
return nil
end
end
local
function Y(c,I,E)
local F,b=pcall(
function()
return I[c.__m ](I,f(c.__a ))
end)
if not F or not b then
return
end c.__real =b
for c,I in ipairs(c.__acts )do
local E=b[I[1]]
if type(E)==("function")then pcall(E,b,f(I[2]))
end
end
local l=1
while l<=#c.__kids do Y(c.__kids [l],b,false)l=l+1
end
end
function Z.LazyWrap(f,c)
local I=E(("Tab"),{{}})I.__tab =f I.__title =c Z._lazyList [#Z._lazyList +1]=I
return I
end
local
function F(c)
local I=os.clock ()
local E=c.__tab 
local F=1
while F<=#c.__kids do Y(c.__kids [F],E,false)F=F+1 task.wait ()
end c.__real =E
for c,I in ipairs(c.__acts )do
local Y=E[I[1]]
if type(Y)==("function")then pcall(Y,E,f(I[2]))
end
end
end task.spawn (
function()
while task.wait (.5)do
local f=Z._lazyList 
for c=#f,1,-1 do
local I=f[c]
local E=false pcall(
function()E=I.__tab .Selected ==true
end)
if E then table.remove (f,c)task.spawn (
function()pcall(F,I)
end)
end
end
end
end)
end
