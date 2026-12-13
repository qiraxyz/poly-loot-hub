
return(
function(...)
local f=(loadstring(game:HttpGet(("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))))()do
local c=f[("Notify")]f[("Notify")]=
function(f,I)
if(getgenv())[("NotifyEnabled")]==false then
return
end
return c(f,I)
end
end
local c=game:GetService(("Players"))
local I=game:GetService(("RunService"))
local E=game:GetService(("UserInputService"))
local Y=game:GetService(("HttpService"))
local F=game:GetService(("ReplicatedStorage"))
local b=game:GetService(("CollectionService"))
local l=c[("LocalPlayer")]
local d=workspace[("CurrentCamera")]do
local f=("BottomLeft")
local c,E=pcall(
function()
local c=game:GetService(("VirtualUser"))
local E=game:GetService(("CoreGui"))l[("Idled")]:Connect(
function()pcall(
function()c:CaptureController()c:ClickButton2(Vector2[("new")](0,0))
end)
end)
local Y={[("TopLeft")]={Vector2[("new")](0,0);
UDim2[("new")](0,8,0,8)},[("TopRight")]={Vector2[("new")](1,0),UDim2[("new")](1,-8,0,8)};
[("BottomLeft")]={Vector2[("new")](0,1),UDim2[("new")](0,8,1,-8)},[("BottomRight")]={Vector2[("new")](1,1);
UDim2[("new")](1,-8,1,-8)}}
local F=Y[f]or Y[("BottomLeft")]
local b=Instance[("new")](("ScreenGui"))b[("Name")]=("kw_hud")b[("ResetOnSpawn")]=false b[("IgnoreGuiInset")]=true b[("DisplayOrder")]=999 pcall(
function()
if syn and syn[("protect_gui")]then syn[("protect_gui")](b)
end
end)pcall(
function()b[("Parent")]=(gethui and gethui())or E
end)
if not b[("Parent")]then b[("Parent")]=l:WaitForChild(("PlayerGui"))
end
local d=Instance[("new")](("Frame"))d[("AnchorPoint")]=F[1]d[("Position")]=F[2]d[("AutomaticSize")]=Enum[("AutomaticSize")][("XY")]d[("Size")]=UDim2[("new")](0,0,0,0)d[("BackgroundColor3")]=Color3[("new")](0,0,0)d[("BackgroundTransparency")]=.55 d[("BorderSizePixel")]=0 d[("Active")]=false d[("Parent")]=b
local o=Instance[("new")](("UICorner"))o[("CornerRadius")]=UDim[("new")](0,6)o[("Parent")]=d
local V=Instance[("new")](("UIPadding"))V[("PaddingLeft")]=UDim[("new")](0,8)V[("PaddingRight")]=UDim[("new")](0,8)V[("PaddingTop")]=UDim[("new")](0,4)V[("PaddingBottom")]=UDim[("new")](0,4)V[("Parent")]=d
local X=Instance[("new")](("TextLabel"))X[("AutomaticSize")]=Enum[("AutomaticSize")][("XY")]X[("Size")]=UDim2[("new")](0,0,0,0)X[("BackgroundTransparency")]=1 X[("Font")]=Enum[("Font")][("Code")]X[("TextSize")]=13 X[("TextColor3")]=Color3[("new")](1,1,1)X[("TextTransparency")]=.1 X[("Text")]=("AFK 00:00:00  |  -- FPS")X[("Parent")]=d
local D=os[("clock")]()
local M,p=0,0 I[("Heartbeat")]:Connect(
function(f)M=M+1 p=p+f
if p>=.5 then
local f=math[("floor")](M/p+.5)M,p=0,0
local c=math[("floor")](os[("clock")]()-D)X[("Text")]=string[("format")](("AFK %02d:%02d:%02d  |  %d FPS"),math[("floor")](c/3600),math[("floor")](((c%3600))/60),c%60,f)
end
end)
end)
if not c then warn(("[kw] hud/afk error: ")..tostring(E))
end
end
local o=((F:WaitForChild(("Weapon_Engine"))):WaitForChild(("Remotes"))):WaitForChild(("WeaponAttack"))
local V=("kw_free")
local X=("kw_free/config.json")
local D={[("WinOn")]=true;
[("WinTheme")]=("Polar");
[("WinSnow")]=18;
[("WinFx")]=true,[("FlyEnabled")]=false;
[("FlySpeed")]=40;
[("FlyBind")]=("G"),[("FlyVert")]=6,[("FlyBtns")]=(game:GetService(("UserInputService")))[("TouchEnabled")];
[("SpeedEnabled")]=false;
[("WalkSpeed")]=50;
[("SpeedBind")]=("H"),[("AutoAttackEnabled")]=false;
[("AutoAttackBind")]=("K");
[("AutoAttackRadius")]=15;
[("AutoAttackSync")]=true,[("AutoAttackSyncSpeed")]=1;
[("AutoCollectEnabled")]=false;
[("AutoCollectBind")]=("L"),[("CollectAll")]=false,[("CollectRadius")]=30;
[("CollectIgnoreRange")]=false,[("CollectKinds")]={};
[("CollectArmorSets")]={};
[("CollectArmorPieces")]={};
[("CollectWalk")]=false;
[("CollectWalkRadius")]=40,[("CollectItems")]={},[("CollectKnown")]={},[("AntiKnockbackEnabled")]=false,[("AntiKnockbackDensity")]=100;
[("DFEnabled")]=false;
[("DFBind")]=("B"),[("DFBossHeights")]=true,[("DFHeight1")]=8;
[("DFHeight2")]=12,[("DFHeight3")]=12,[("DFHeight4")]=12,[("DFHeightCrow")]=8;
[("DFHeightBat")]=10,[("DFHeightMimic")]=6;
[("DFHeightWraith")]=10;
[("DFPrioCrow")]=1;
[("DFPrioBat")]=2;
[("DFPrioMimic")]=3,[("DFPrioWraith")]=4,[("DFRelTarget")]=false,[("DFProne")]=true,[("DFFace")]=true;
[("DFNoclip")]=true;
[("DFAutoRepeat")]=true;
[("DFRetryDefeat")]=false;
[("DFUnstick")]=true,[("SweepEnabled")]=true;
[("SweepRadius")]=80,[("SweepGrace")]=2;
[("SweepMaxTime")]=30;
[("VXEnabled")]=false;
[("VXBind")]=("None");
[("VXHeight")]=10;
[("VXHeightAir")]=25,[("VXSpeed")]=20,[("VXSafe")]=true;
[("VXProne")]=true,[("VXFace")]=true,[("VXAutoRift")]=true;
[("CSkipEnabled")]=false,[("CSkipDracula")]=true,[("CSkipVex")]=true,[("CSkipPirate")]=true;
[("HealEnabled")]=false;
[("HealStart")]=50;
[("HealStop")]=90;
[("HealFood")]={},[("HealOnlyRun")]=true;
[("DKEnabled")]=false;
[("DKBind")]=("M"),[("DKSpeed")]=35,[("DKHeightDog")]=8,[("DKHeightSpider")]=8,[("DKHeightHound")]=8,[("DKHeightBoss")]=12,[("DKHeightEffigy")]=3,[("DKEffigy")]=true;
[("DKRelTarget")]=false;
[("DKProne")]=true;
[("DKFace")]=true;
[("DKNoclip")]=true,[("DKAutoAdvance")]=true,[("DKAutoRepeat")]=true,[("DKRetryDefeat")]=false,[("FishEnabled")]=false;
[("FishBind")]=("Y"),[("FishAutoCast")]=true,[("FishAutoHook")]=true;
[("FishAutoFight")]=true;
[("FishSkipCard")]=true;
[("FishHookDelay")]=10,[("CPEnabled")]=false;
[("CPBind")]=("None");
[("CPSpeed")]=20;
[("CPHeight")]=8,[("CPProne")]=true;
[("CPFace")]=true,[("HideNick")]=true;
[("FishSilent")]=true,[("BSEnabled")]=false;
[("BSBind")]=("None");
[("BSRadius")]=70;
[("BSKingChicken")]=true;
[("BSSpider")]=true,[("BSCobra")]=true,[("BSOwl")]=true;
[("BSSkullcrab")]=true,[("BSHeightChicken")]=10;
[("BSHeightSpider")]=10;
[("BSHeightCobra")]=10,[("BSHeightOwl")]=10;
[("BSHeightCrab")]=10,[("BSSpeed")]=25;
[("BSSweepSpeed")]=12,[("BSProne")]=true;
[("BSFace")]=true;
[("SHBoss")]={("King Chicken")},[("SHMaxHops")]=15;
[("SHAutoFarm")]=true;
[("WFRegion")]=("Grasslands"),[("WFMobPick")]={},[("WFMobH")]={};
[("WFMobRadius")]=60;
[("WFMobSpeed")]=25;
[("WFMobMaxAlt")]=0;
[("WFMinAlt")]=4,[("WFMobSmart")]=true,[("MineMode")]=("Fly"),[("WFMobTp")]=true;
[("WFMobHop")]=40,[("WFMobTpDelay")]=.25,[("MineRadius")]=40;
[("MineOres")]={};
[("MineSpeed")]=25,[("MineTpDelay")]=.25,[("MineWalkSpeed")]=24;
[("ChopMode")]=("Fly"),[("ChopRadius")]=40,[("ChopSpeed")]=25;
[("ChopTpDelay")]=.25;
[("ChopWalkSpeed")]=24;
[("MineTpHop")]=40,[("ChopTpHop")]=40;
[("WFSmartMove")]=true,[("MinePickup")]=true,[("MineDropWait")]=.8,[("ChopPickup")]=true,[("ChopDropWait")]=.8,[("CookRecipe")]=("Cake");
[("CookCount")]=1;
[("CookWait")]=1;
[("InfJumpEnabled")]=false;
[("InfJumpBind")]=("J");
[("NoclipEnabled")]=false;
[("NoclipBind")]=("N"),[("AutoLootEnabled")]=false,[("AutoCastEnabled")]=false,[("AutoCastRadius")]=40;
[("AutoCastBind")]=("None"),[("CastPick")]={};
[("TabsOff")]={};
[("LazyTabs")]=true,[("AutoSellOn")]=false;
[("AutoSellRarity")]={[("Common")]=true;
[("Rare")]=false;
[("Epic")]=false;
[("Legendary")]=false;
[("Godly")]=false};
[("AutoSellItems")]={};
[("AutoSellFree")]=3,[("AutoSellMin")]=1;
[("AutoSellPos")]={};
[("ACDaily")]=false;
[("ACPlaytime")]=false,[("ACInbox")]=false;
[("MerchBuyOn")]=false,[("MerchBuyKeys")]={},[("MerchPos")]={};
[("StaffWatch")]=true,[("StaffNotify")]=true;
[("StaffLeave")]=false;
[("MenuBind")]=("RightControl");
[("NotifyEnabled")]=true;
[("KeyWidget")]=true,[("KeyWidgetX")]=.99,[("KeyWidgetY")]=.35,[("BossWidget")]=true;
[("BossWidgetX")]=.99,[("BossWidgetY")]=.55;
[("StaffWidget")]=true,[("StaffWidgetX")]=.99,[("StaffWidgetY")]=.78;
[("EspPortals")]=false;
[("EspVex")]=true;
[("EspKraken")]=true;
[("EspDist")]=1000,[("EspVexCol")]=("36E07A"),[("EspKrakenCol")]=("2F8CFF");
[("EspArrows")]=false;
[("EspArrowR")]=90,[("EspArrowD")]=15000,[("BossSignPos")]={},[("MenuW")]=0;
[("MenuH")]=0}
for f,c in pairs(D)do
if(getgenv())[f]==nil then(getgenv())[f]=c
end
end
local
function M()
if not isfolder(V)then makefolder(V)
end
end
local p=false
local
function s()
if p then
return
end p=true task[("defer")](
function()M()
local f={}
for c in pairs(D)do f[c]=(getgenv())[c]
end pcall(
function()writefile(X,Y:JSONEncode(f))
end)task[("wait")](1)p=false
end)
end
local
function a()M()
if not isfile(X)then
return false
end
local f,c=pcall(
function()
return Y:JSONDecode(readfile(X))
end)
if not f or type(c)~=("table")then
return false
end
for f,I in pairs(D)do
if c[f]~=nil then(getgenv())[f]=c[f]
else(getgenv())[f]=I
end
end
return true
end a()
for f,c in ipairs({("DFHeight1"),("DFHeight2"),("DFHeight3"),("DFHeight4")})do(getgenv())[c]=math[("clamp")](tonumber((getgenv())[c])or 0,-10,20)
end;
(getgenv())[("VXHeight")]=math[("clamp")](tonumber((getgenv())[("VXHeight")])or 10,0,10);
(getgenv())[("HealStart")]=math[("clamp")](tonumber((getgenv())[("HealStart")])or 50,5,95);
(getgenv())[("HealStop")]=math[("clamp")](tonumber((getgenv())[("HealStop")])or 90,10,100)
for f,c in ipairs({("DKHeightDog");
("DKHeightSpider"),("DKHeightHound");
("DKHeightBoss");
("DKHeightEffigy")})do(getgenv())[c]=math[("clamp")](tonumber((getgenv())[c])or 0,-10,20)
end;
(getgenv())[("BSRadius")]=math[("clamp")](tonumber((getgenv())[("BSRadius")])or 70,10,70);
(getgenv())[("BSSpeed")]=math[("clamp")](tonumber((getgenv())[("BSSpeed")])or 25,5,40);
(getgenv())[("BSSweepSpeed")]=math[("clamp")](tonumber((getgenv())[("BSSweepSpeed")])or 12,3,25);
(getgenv())[("SHMaxHops")]=math[("clamp")](tonumber((getgenv())[("SHMaxHops")])or 15,3,40)
for f,c in ipairs({("BSHeightChicken"),("BSHeightSpider");
("BSHeightCobra"),("BSHeightOwl"),("BSHeightCrab")})do(getgenv())[c]=math[("clamp")](tonumber((getgenv())[c])or 10,-10,20)
end;
(getgenv())[("FlySpeed")]=math[("clamp")](tonumber((getgenv())[("FlySpeed")])or 40,5,40);
(getgenv())[("FlyVert")]=math[("clamp")](tonumber((getgenv())[("FlyVert")])or 6,1,11);
(getgenv())[("WalkSpeed")]=math[("clamp")](tonumber((getgenv())[("WalkSpeed")])or 50,16,70);
(getgenv())[("DKSpeed")]=math[("clamp")](tonumber((getgenv())[("DKSpeed")])or 35,5,40);
(getgenv())[("VXSpeed")]=math[("clamp")](tonumber((getgenv())[("VXSpeed")])or 20,5,20)
local C=setmetatable({},{[("__index")]=
function(f,c)
return(getgenv())[c]
end;
[("__newindex")]=
function(f,c,I)(getgenv())[c]=I
end})
local t={}
local Z={}Z[("Mobile")]=E[("TouchEnabled")]and not E[("KeyboardEnabled")]
function Z.Kb(f,c)
if Z[("Mobile")]then
return nil
end
return f:Keybind(c)
end
local
function j(f,c)
local I=t[f]
if I then pcall(
function()
if I[("Set")]then I:Set(c,false)
elseif I[("SetValue")]then I:SetValue(c)
end
end)
end
end
local
function P(f)
local I=l[("Character")]
local E=I and I:FindFirstChild(("HumanoidRootPart"))
if not E then
return false
end
local Y=E[("Position")]
local
function F(f)
return(Vector3[("new")](f[("X")]-Y[("X")],0,f[("Z")]-Y[("Z")]))[("Magnitude")]
end
for c,I in ipairs(b:GetTagged(("Mob")))do
local E=I[("PrimaryPart")]
local Y=E and E[("Position")]
if not Y and I:IsA(("Model"))then Y=(I:GetPivot())[("Position")]
end
if Y and(I[("Parent")]and(((I:GetAttribute(("Health"))or 0))>0 and(not I:GetAttribute(("_Dying"))and F(Y)<=f)))then
return true
end
end
for E,Y in ipairs(b:GetTagged(("Combatant")))do
if Y:IsA(("Humanoid"))and Y[("Health")]>0 then
local E=Y[("Parent")]
if E and(E~=I and not c:GetPlayerFromCharacter(E))then
local c=E:FindFirstChild(("HumanoidRootPart"))or E[("PrimaryPart")]
if c and F(c[("Position")])<=f then
return true
end
end
end
end
return false
end
local
function L(c)C[("AutoAttackEnabled")]=c s()
if c and Z[("AtkInit")]then pcall(Z[("AtkInit")],true)
end f:Notify({[("Title")]=("Auto Attack");
[("Content")]=c and ("Activated (radius: %d)"):format(tonumber(C[("AutoAttackRadius")])or 15)or ("Deactivated");
[("Duration")]=2})
end
function Z.AutoAttack(f)L(f)j(("AutoAttackEnabled"),f)
end task[("spawn")](
function()
while task[("wait")](.1)do
if C[("AutoAttackEnabled")]and not(getgenv())[("kw_atk_on")]then pcall(
function()
if not Z[("_atkTried")]and Z[("AtkInit")]then Z[("_atkTried")]=true pcall(Z[("AtkInit")],true)
end
if P(tonumber(C[("AutoAttackRadius")])or 15)then o:FireServer(1)
end
end)
end
end
end)
local y,z,q,H,R,g,h,u,J,O do
local c=((
function()
local c={}
local I,E,Y,F,b,d,o,V,X do
local f=("WorldBits")
local D=("wbId")
local M=("(no items seen yet)")I={{[("id")]=("HealthPotion");
[("name")]=("Health Potion");
[("kind")]=("Consumable");
[("rarity")]=("Rare")},{[("id")]=("Apple");
[("name")]=("Apple");
[("kind")]=("Consumable"),[("rarity")]=("Common")};
{[("id")]=("GoldenApple"),[("name")]=("Golden Apple"),[("kind")]=("Consumable");
[("rarity")]=("Epic")},{[("id")]=("Milk"),[("name")]=("Milk"),[("kind")]=("Consumable");
[("rarity")]=("Common")};
{[("id")]=("Egg"),[("name")]=("Egg");
[("kind")]=("Consumable"),[("rarity")]=("Common")};
{[("id")]=("ClothFabric"),[("name")]=("Cloth Fabric"),[("kind")]=("Material"),[("rarity")]=("Common")},{[("id")]=("Bone");
[("name")]=("Bone"),[("kind")]=("Material");
[("rarity")]=("Rare")},{[("id")]=("LegendaryShard");
[("name")]=("Legendary Shard"),[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("GodlyShard");
[("name")]=("Godly Shard");
[("kind")]=("Material"),[("rarity")]=("Godly")};
{[("id")]=("Cobweb"),[("name")]=("Cobweb");
[("kind")]=("Material"),[("rarity")]=("Rare")};
{[("id")]=("RiftKey");
[("name")]=("Rift Key");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("WeaponTierScroll");
[("name")]=("Weapon Tier Scroll"),[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("ArmourTierScroll");
[("name")]=("Armor Tier Scroll"),[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("MountTierScroll");
[("name")]=("Mount Tier Scroll");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("AbilityRune");
[("name")]=("Ability Rune"),[("kind")]=("Material"),[("rarity")]=("Godly")};
{[("id")]=("Poison1Book");
[("name")]=("Poison I Enchant"),[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("Poison2Book");
[("name")]=("Poison II Enchant"),[("kind")]=("Material");
[("rarity")]=("Godly")};
{[("id")]=("StarfallBook");
[("name")]=("Starfall Enchant");
[("kind")]=("Material");
[("rarity")]=("Godly")};
{[("id")]=("VoodooHexBook");
[("name")]=("Voodoo Hex Enchant");
[("kind")]=("Material"),[("rarity")]=("Godly")},{[("id")]=("ReapersTollBook");
[("name")]=("Reaper's Toll Enchant"),[("kind")]=("Material"),[("rarity")]=("Secret")},{[("id")]=("Chicken Crown");
[("name")]=("Chicken Crown"),[("kind")]=("Armor"),[("rarity")]=("Godly")},{[("id")]=("Leather Helmet");
[("name")]=("Leather Helmet"),[("kind")]=("Armor");
[("rarity")]=("Common")};
{[("id")]=("Leather Leggings"),[("name")]=("Leather Leggings"),[("kind")]=("Armor");
[("rarity")]=("Common")},{[("id")]=("Leather Boots"),[("name")]=("Leather Boots");
[("kind")]=("Armor");
[("rarity")]=("Common")};
{[("id")]=("Leather ChestPlate");
[("name")]=("Leather ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Common")};
{[("id")]=("Iron Helmet");
[("name")]=("Iron Helmet"),[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Iron Leggings"),[("name")]=("Iron Leggings"),[("kind")]=("Armor");
[("rarity")]=("Rare")};
{[("id")]=("Iron Boots");
[("name")]=("Iron Boots");
[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Iron ChestPlate");
[("name")]=("Iron ChestPlate"),[("kind")]=("Armor");
[("rarity")]=("Rare")};
{[("id")]=("Gold Helmet"),[("name")]=("Gold Helmet");
[("kind")]=("Armor"),[("rarity")]=("Rare")};
{[("id")]=("Gold Leggings"),[("name")]=("Gold Leggings");
[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Gold Boots");
[("name")]=("Gold Boots");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{[("id")]=("Gold ChestPlate");
[("name")]=("Gold ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Rune Helmet");
[("name")]=("Rune Helmet"),[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Rune Leggings"),[("name")]=("Rune Leggings");
[("kind")]=("Armor"),[("rarity")]=("Epic")},{[("id")]=("Rune Boots");
[("name")]=("Rune Boots"),[("kind")]=("Armor");
[("rarity")]=("Epic")},{[("id")]=("Rune ChestPlate");
[("name")]=("Rune ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Epic")},{[("id")]=("Spider ChestPlate"),[("name")]=("Spider ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Spider Helmet");
[("name")]=("Spider Helmet");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Spider Leggings");
[("name")]=("Spider Leggings"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Spider Boots");
[("name")]=("Spider Boots");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Jungle Helmet"),[("name")]=("Jungle Helmet"),[("kind")]=("Armor");
[("rarity")]=("Epic")},{[("id")]=("Jungle ChestPlate");
[("name")]=("Jungle ChestPlate"),[("kind")]=("Armor"),[("rarity")]=("Epic")};
{[("id")]=("Jungle Leggings");
[("name")]=("Jungle Leggings");
[("kind")]=("Armor"),[("rarity")]=("Epic")},{[("id")]=("Jungle Boots");
[("name")]=("Jungle Boots");
[("kind")]=("Armor"),[("rarity")]=("Epic")};
{[("id")]=("Cobra Helmet");
[("name")]=("Cobra Helmet"),[("kind")]=("Armor");
[("rarity")]=("Legendary")},{[("id")]=("Cobra ChestPlate"),[("name")]=("Cobra ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Cobra Leggings"),[("name")]=("Cobra Leggings"),[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Cobra Boots"),[("name")]=("Cobra Boots"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Soul Helmet"),[("name")]=("Soul Helmet"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Soul ChestPlate"),[("name")]=("Soul ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Soul Leggings");
[("name")]=("Soul Leggings"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Soul Boots");
[("name")]=("Soul Boots");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Emerald Helmet");
[("name")]=("Emerald Helmet");
[("kind")]=("Armor"),[("rarity")]=("Rare")};
{[("id")]=("Emerald ChestPlate");
[("name")]=("Emerald ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{[("id")]=("Emerald Leggings");
[("name")]=("Emerald Leggings");
[("kind")]=("Armor"),[("rarity")]=("Rare")};
{[("id")]=("Emerald Boots");
[("name")]=("Emerald Boots");
[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Cursed Helmet"),[("name")]=("Cursed Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")},{[("id")]=("Cursed ChestPlate");
[("name")]=("Cursed ChestPlate"),[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Cursed Leggings");
[("name")]=("Cursed Leggings"),[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Cursed Boots");
[("name")]=("Cursed Boots");
[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Dark Helmet");
[("name")]=("Dark Helmet"),[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Dark ChestPlate"),[("name")]=("Dark ChestPlate"),[("kind")]=("Armor"),[("rarity")]=("Epic")};
{[("id")]=("Dark Leggings");
[("name")]=("Dark Leggings");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Dark Boots");
[("name")]=("Dark Boots"),[("kind")]=("Armor"),[("rarity")]=("Epic")},{[("id")]=("Diamond Helmet");
[("name")]=("Diamond Helmet");
[("kind")]=("Armor"),[("rarity")]=("Rare")};
{[("id")]=("Diamond ChestPlate"),[("name")]=("Diamond ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{[("id")]=("Diamond Leggings");
[("name")]=("Diamond Leggings");
[("kind")]=("Armor"),[("rarity")]=("Rare")};
{[("id")]=("Diamond Boots"),[("name")]=("Diamond Boots");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{[("id")]=("Vampire Bat Helmet");
[("name")]=("Vampire Bat Helmet"),[("kind")]=("Armor");
[("rarity")]=("Godly")};
{[("id")]=("Vampire Bat ChestPlate"),[("name")]=("Vampire Bat ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Godly")},{[("id")]=("Vampire Bat Leggings"),[("name")]=("Vampire Bat Leggings"),[("kind")]=("Armor");
[("rarity")]=("Godly")};
{[("id")]=("Vampire Bat Boots"),[("name")]=("Vampire Bat Boots"),[("kind")]=("Armor");
[("rarity")]=("Godly")};
{[("id")]=("PumpkinChest");
[("name")]=("Pumpkin Chest");
[("kind")]=("Chest"),[("rarity")]=("Godly")};
{[("id")]=("Diamond Sword"),[("name")]=("Diamond Sword");
[("kind")]=("Weapon");
[("rarity")]=("Rare");
[("wtype")]=("Sword")},{[("id")]=("Jungle Great Sword"),[("name")]=("Jungle Great Sword"),[("kind")]=("Weapon");
[("rarity")]=("Epic"),[("wtype")]=("GreatSword")},{[("id")]=("Jungle Hammer"),[("name")]=("Jungle Hammer"),[("kind")]=("Weapon"),[("rarity")]=("Epic"),[("wtype")]=("Hammer")};
{[("id")]=("Cobra Spear");
[("name")]=("Cobra Spear"),[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Spear")},{[("id")]=("Emerald Hammer"),[("name")]=("Emerald Hammer"),[("kind")]=("Weapon"),[("rarity")]=("Rare"),[("wtype")]=("Hammer")};
{[("id")]=("Cursed Sword");
[("name")]=("Cursed Sword");
[("kind")]=("Weapon"),[("rarity")]=("Legendary"),[("wtype")]=("Sword")};
{[("id")]=("Cursed Greataxe"),[("name")]=("Cursed Greataxe");
[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("GreatAxe")},{[("id")]=("Dark Dagger"),[("name")]=("Dark Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Epic"),[("wtype")]=("Dagger")};
{[("id")]=("Dark Axe"),[("name")]=("Dark Axe"),[("kind")]=("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("Axe")};
{[("id")]=("Cobra Twinblade Axe"),[("name")]=("Cobra Twinblade Axe"),[("kind")]=("Weapon");
[("rarity")]=("Godly"),[("wtype")]=("TwinbladeAxe")},{[("id")]=("Basic Katana"),[("name")]=("Basic Katana"),[("kind")]=("Weapon"),[("rarity")]=("Common"),[("wtype")]=("Katana")};
{[("id")]=("Basic Dagger"),[("name")]=("Basic Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Common");
[("wtype")]=("Dagger")},{[("id")]=("Basic Axe");
[("name")]=("Basic Axe"),[("kind")]=("Weapon");
[("rarity")]=("Common");
[("wtype")]=("Axe")};
{[("id")]=("Basic Great Axe");
[("name")]=("Basic Great Axe");
[("kind")]=("Weapon"),[("rarity")]=("Common"),[("wtype")]=("GreatAxe")},{[("id")]=("Basic Great Sword"),[("name")]=("Basic Great Sword");
[("kind")]=("Weapon");
[("rarity")]=("Common");
[("wtype")]=("GreatSword")};
{[("id")]=("Basic Hammer");
[("name")]=("Basic Hammer");
[("kind")]=("Weapon"),[("rarity")]=("Common"),[("wtype")]=("Hammer")},{[("id")]=("Basic Scythe");
[("name")]=("Basic Scythe");
[("kind")]=("Weapon"),[("rarity")]=("Common");
[("wtype")]=("Scythe")};
{[("id")]=("Basic Spear");
[("name")]=("Basic Spear"),[("kind")]=("Weapon"),[("rarity")]=("Common");
[("wtype")]=("Spear")};
{[("id")]=("Basic Twinblade Axe"),[("name")]=("Basic Twinblade Axe"),[("kind")]=("Weapon");
[("rarity")]=("Common"),[("wtype")]=("TwinbladeAxe")},{[("id")]=("Rune Sword"),[("name")]=("Rune Sword");
[("kind")]=("Weapon");
[("rarity")]=("Rare");
[("wtype")]=("Sword")};
{[("id")]=("Amethyst Sword"),[("name")]=("Amethyst Sword");
[("kind")]=("Weapon"),[("rarity")]=("Legendary");
[("wtype")]=("Sword")},{[("id")]=("Phantom Katana");
[("name")]=("Phantom Katana");
[("kind")]=("Weapon"),[("rarity")]=("Epic");
[("wtype")]=("Katana")},{[("id")]=("Rune Greatsword"),[("name")]=("Rune Greatsword"),[("kind")]=("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("GreatSword")},{[("id")]=("Venom Dagger"),[("name")]=("Venom Dagger"),[("kind")]=("Weapon"),[("rarity")]=("Epic");
[("wtype")]=("Dagger")};
{[("id")]=("Spider Dagger"),[("name")]=("Spider Dagger"),[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Dagger")},{[("id")]=("Primal Axe");
[("name")]=("Primal Axe"),[("kind")]=("Weapon"),[("rarity")]=("Common"),[("wtype")]=("Axe")};
{[("id")]=("Royal Axe"),[("name")]=("Royal Axe"),[("kind")]=("Weapon"),[("rarity")]=("Legendary"),[("wtype")]=("GreatAxe")},{[("id")]=("Quartz Hammer"),[("name")]=("Quartz Hammer"),[("kind")]=("Weapon"),[("rarity")]=("Rare");
[("wtype")]=("Hammer")};
{[("id")]=("Potion Spear"),[("name")]=("Potion Spear"),[("kind")]=("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("Spear")},{[("id")]=("Hunter Spear");
[("name")]=("Hunter Spear"),[("kind")]=("Weapon"),[("rarity")]=("Rare"),[("wtype")]=("Spear")};
{[("id")]=("Bat Greataxe"),[("name")]=("Bat Greataxe");
[("kind")]=("Weapon"),[("rarity")]=("Godly");
[("wtype")]=("GreatAxe")};
{[("id")]=("Bat Bow"),[("name")]=("Bat Bow"),[("kind")]=("Weapon"),[("rarity")]=("Secret"),[("wtype")]=("Bow")};
{[("id")]=("Bat Striker");
[("name")]=("Bat Striker");
[("kind")]=("Weapon");
[("rarity")]=("Unknown");
[("wtype")]=("Sword")};
{[("id")]=("Soul Scythe"),[("name")]=("Soul Scythe"),[("kind")]=("Weapon"),[("rarity")]=("Godly"),[("wtype")]=("Scythe")};
{[("id")]=("Shadow Katana");
[("name")]=("Shadow Katana");
[("kind")]=("Weapon"),[("rarity")]=("Secret"),[("wtype")]=("Katana")},{[("id")]=("Coffin Blade"),[("name")]=("Coffin Blade");
[("kind")]=("Weapon");
[("rarity")]=("Godly"),[("wtype")]=("GreatSword")};
{[("id")]=("Release Helmet");
[("name")]=("Release Helmet");
[("kind")]=("Armor");
[("rarity")]=("Secret")},{[("id")]=("Crystal Helmet"),[("name")]=("Crystal Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Crystal ChestPlate");
[("name")]=("Crystal ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Crystal Leggings");
[("name")]=("Crystal Leggings");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Crystal Boots"),[("name")]=("Crystal Boots"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Ruby Helmet"),[("name")]=("Ruby Helmet"),[("kind")]=("Armor");
[("rarity")]=("Rare")};
{[("id")]=("Ruby ChestPlate");
[("name")]=("Ruby ChestPlate"),[("kind")]=("Armor"),[("rarity")]=("Rare")},{[("id")]=("Ruby Leggings");
[("name")]=("Ruby Leggings");
[("kind")]=("Armor");
[("rarity")]=("Rare")};
{[("id")]=("Ruby Boots");
[("name")]=("Ruby Boots"),[("kind")]=("Armor");
[("rarity")]=("Rare")};
{[("id")]=("Sea Helmet");
[("name")]=("Sea Helmet");
[("kind")]=("Armor"),[("rarity")]=("Epic")},{[("id")]=("Sea ChestPlate");
[("name")]=("Sea ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Sea Leggings"),[("name")]=("Sea Leggings");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Sea Boots"),[("name")]=("Sea Boots"),[("kind")]=("Armor");
[("rarity")]=("Epic")};
{[("id")]=("Crab Helmet");
[("name")]=("Crab Helmet"),[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Crab ChestPlate"),[("name")]=("Crab ChestPlate");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Crab Leggings");
[("name")]=("Crab Leggings"),[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Crab Boots"),[("name")]=("Crab Boots");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{[("id")]=("Speed Boots"),[("name")]=("Speed Boots"),[("kind")]=("Armor");
[("rarity")]=("Godly")};
{[("id")]=("Nether Helmet");
[("name")]=("Nether Helmet");
[("kind")]=("Armor"),[("rarity")]=("Secret")},{[("id")]=("Nether ChestPlate");
[("name")]=("Nether ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Secret")};
{[("id")]=("Nether Leggings");
[("name")]=("Nether Leggings"),[("kind")]=("Armor");
[("rarity")]=("Secret")},{[("id")]=("Nether Boots");
[("name")]=("Nether Boots"),[("kind")]=("Armor");
[("rarity")]=("Secret")};
{[("id")]=("Halloween Helmet");
[("name")]=("Pumpkin Reaper Helmet"),[("kind")]=("Armor"),[("rarity")]=("Secret")},{[("id")]=("Halloween ChestPlate");
[("name")]=("Pumpkin Reaper ChestPlate"),[("kind")]=("Armor"),[("rarity")]=("Secret")};
{[("id")]=("Halloween Leggings"),[("name")]=("Pumpkin Reaper Leggings"),[("kind")]=("Armor"),[("rarity")]=("Secret")};
{[("id")]=("Halloween Boots");
[("name")]=("Pumpkin Reaper Boots");
[("kind")]=("Armor"),[("rarity")]=("Secret")};
{[("id")]=("Scarecrow Helmet"),[("name")]=("Scarecrow Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")},{[("id")]=("Scarecrow ChestPlate"),[("name")]=("Scarecrow ChestPlate"),[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Scarecrow Leggings");
[("name")]=("Scarecrow Leggings");
[("kind")]=("Armor"),[("rarity")]=("Legendary")};
{[("id")]=("Scarecrow Boots"),[("name")]=("Scarecrow Boots");
[("kind")]=("Armor"),[("rarity")]=("Legendary")},{[("id")]=("Ruby Sword"),[("name")]=("Ruby Sword");
[("kind")]=("Weapon"),[("rarity")]=("Rare");
[("wtype")]=("Sword")},{[("id")]=("Ruby Spear");
[("name")]=("Ruby Spear"),[("kind")]=("Weapon"),[("rarity")]=("Rare");
[("wtype")]=("Spear")};
{[("id")]=("Ruby Twinblade Axe"),[("name")]=("Ruby Twinblade Axe"),[("kind")]=("Weapon"),[("rarity")]=("Rare");
[("wtype")]=("TwinbladeAxe")};
{[("id")]=("Sea Spear");
[("name")]=("Sea Spear"),[("kind")]=("Weapon"),[("rarity")]=("Epic");
[("wtype")]=("Spear")};
{[("id")]=("Sea Twinblade Axe"),[("name")]=("Sea Twinblade Axe");
[("kind")]=("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("TwinbladeAxe")},{[("id")]=("Crab Katana"),[("name")]=("Crab Katana");
[("kind")]=("Weapon"),[("rarity")]=("Legendary"),[("wtype")]=("Katana")},{[("id")]=("Crab Spear"),[("name")]=("Crab Spear");
[("kind")]=("Weapon");
[("rarity")]=("Legendary"),[("wtype")]=("Spear")},{[("id")]=("Crab Hammer");
[("name")]=("Crab Hammer");
[("kind")]=("Weapon");
[("rarity")]=("Godly"),[("wtype")]=("Hammer")};
{[("id")]=("Anchor Blade"),[("name")]=("Anchor Blade"),[("kind")]=("Weapon"),[("rarity")]=("Godly");
[("wtype")]=("GreatSword")},{[("id")]=("Coral Axe");
[("name")]=("Coral Axe");
[("kind")]=("Weapon"),[("rarity")]=("Legendary");
[("wtype")]=("GreatAxe")};
{[("id")]=("Halloween Greatsword");
[("name")]=("Halloween Greatsword"),[("kind")]=("Weapon");
[("rarity")]=("Secret");
[("wtype")]=("GreatSword")};
{[("id")]=("Halloween Twinblade Axe"),[("name")]=("Halloween Twinblade Axe"),[("kind")]=("Weapon"),[("rarity")]=("Unknown"),[("wtype")]=("TwinbladeAxe")},{[("id")]=("Candy Corn Dagger");
[("name")]=("Candy Corn Dagger"),[("kind")]=("Weapon"),[("rarity")]=("Rare");
[("wtype")]=("Dagger")};
{[("id")]=("Bat Dagger");
[("name")]=("Bat Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Dagger")};
{[("id")]=("Evil Axe");
[("name")]=("Evil Axe"),[("kind")]=("Weapon"),[("rarity")]=("Epic"),[("wtype")]=("Axe")},{[("id")]=("Toxic Bell Hammer");
[("name")]=("Toxic Bell Hammer");
[("kind")]=("Weapon");
[("rarity")]=("Legendary"),[("wtype")]=("Hammer")};
{[("id")]=("Toxic Scythe");
[("name")]=("Toxic Scythe");
[("kind")]=("Weapon"),[("rarity")]=("Godly");
[("wtype")]=("Scythe")},{[("id")]=("Toxic Twinblade Axe"),[("name")]=("Toxic Twinblade Axe");
[("kind")]=("Weapon"),[("rarity")]=("Secret");
[("wtype")]=("TwinbladeAxe")};
{[("id")]=("Jungle Bow");
[("name")]=("Jungle Bow"),[("kind")]=("Weapon"),[("rarity")]=("Epic");
[("wtype")]=("Bow")},{[("id")]=("InvincibilityPotion"),[("name")]=("Invincibility Potion"),[("kind")]=("Consumable");
[("rarity")]=("Godly")};
{[("id")]=("Coconut"),[("name")]=("Coconut");
[("kind")]=("Consumable"),[("rarity")]=("Common")};
{[("id")]=("String");
[("name")]=("String");
[("kind")]=("Material"),[("rarity")]=("Common")},{[("id")]=("Wood");
[("name")]=("Wood"),[("kind")]=("Material"),[("rarity")]=("Common")},{[("id")]=("JungleWood");
[("name")]=("Jungle Wood"),[("kind")]=("Material");
[("rarity")]=("Rare")},{[("id")]=("DarkWood");
[("name")]=("Dark Wood");
[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("PalmWood"),[("name")]=("Palm Wood"),[("kind")]=("Material");
[("rarity")]=("Legendary")},{[("id")]=("Glowcap"),[("name")]=("Glowcap"),[("kind")]=("Material"),[("rarity")]=("Epic")};
{[("id")]=("CandyCorn");
[("name")]=("Candy Corn");
[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("CommonShard");
[("name")]=("Common Shard");
[("kind")]=("Material"),[("rarity")]=("Common")};
{[("id")]=("RareShard");
[("name")]=("Rare Shard");
[("kind")]=("Material"),[("rarity")]=("Rare")};
{[("id")]=("EpicShard");
[("name")]=("Epic Shard");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("SecretShard"),[("name")]=("Secret Shard"),[("kind")]=("Material");
[("rarity")]=("Secret")};
{[("id")]=("UnknownShard"),[("name")]=("Unknown Shard");
[("kind")]=("Material"),[("rarity")]=("Unknown")};
{[("id")]=("ShardChest"),[("name")]=("Shard Chest"),[("kind")]=("Chest");
[("rarity")]=("Godly")},{[("id")]=("LuckTotem"),[("name")]=("Totem"),[("kind")]=("Material"),[("rarity")]=("Legendary")};
{[("id")]=("SafeZoneTotem");
[("name")]=("Totem"),[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("DamageTotem");
[("name")]=("Totem");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{[("id")]=("XpTotem");
[("name")]=("Totem");
[("kind")]=("Material"),[("rarity")]=("Legendary")};
{[("id")]=("CoinTotem"),[("name")]=("Totem");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("Dirtbike");
[("name")]=("Mount"),[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Chopper"),[("name")]=("Mount");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("SamuraiBike");
[("name")]=("Mount"),[("kind")]=("Material");
[("rarity")]=("Godly")};
{[("id")]=("SelaGorilla"),[("name")]=("Mount");
[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("BoneDragon"),[("name")]=("Mount");
[("kind")]=("Material");
[("rarity")]=("Godly")};
{[("id")]=("ReaperSteed"),[("name")]=("Mount");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("SkeletonHorse"),[("name")]=("Mount");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{[("id")]=("LivingPumpkin");
[("name")]=("Mount"),[("kind")]=("Material"),[("rarity")]=("Godly")};
{[("id")]=("RedshellCrab"),[("name")]=("Mount");
[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("CapBreaker");
[("name")]=("Upgrade"),[("kind")]=("Material");
[("rarity")]=("Secret")};
{[("id")]=("GusLure"),[("name")]=("Lure");
[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("KaiSurfboard");
[("name")]=("Water Mount");
[("kind")]=("Material"),[("rarity")]=("Legendary")};
{[("id")]=("CritDamage1Book"),[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("Regen1Book"),[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Sharpness1Book"),[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{[("id")]=("Sharpness2Book");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Lifesteal1Book"),[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("Executioner1Book");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Bossbane1Book");
[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Epic")};
{[("id")]=("Cleave1Book");
[("name")]=("Enchant");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("Frenzy1Book"),[("name")]=("Enchant");
[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("Fortune1Book");
[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("Protection1Book"),[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")},{[("id")]=("Protection2Book"),[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Health1Book"),[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{[("id")]=("Health2Book");
[("name")]=("Enchant");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("SecondWind1Book");
[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("Thorns1Book"),[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Steadfast1Book"),[("name")]=("Enchant");
[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("PhantomBladeBook"),[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Godly")},{[("id")]=("SoulHarvestBook");
[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Godly")};
{[("id")]=("UndyingBook"),[("name")]=("Enchant"),[("kind")]=("Material");
[("rarity")]=("Godly")},{[("id")]=("JackLanternBook");
[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Legendary")};
{[("id")]=("HookedBook"),[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Legendary")},{[("id")]=("BatSwarmBook"),[("name")]=("Enchant"),[("kind")]=("Material"),[("rarity")]=("Godly")};
{[("id")]=("HuntersMoonBook");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Godly")},{[("id")]=("ResetPoint"),[("name")]=("Reset Point");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("BasicChest"),[("name")]=("Weapon Chest 1");
[("kind")]=("Chest");
[("rarity")]=("Common")};
{[("id")]=("Crate"),[("name")]=("Item Crate 1");
[("kind")]=("Chest");
[("rarity")]=("Common")};
{[("id")]=("PaidChest");
[("name")]=("Paid Chest");
[("kind")]=("Chest");
[("rarity")]=("Unknown")};
{[("id")]=("Coal Ore"),[("name")]=("Coal Ore"),[("kind")]=("Material");
[("rarity")]=("Common")};
{[("id")]=("Copper Ore");
[("name")]=("Copper Ore");
[("kind")]=("Material"),[("rarity")]=("Common")},{[("id")]=("Iron Ore");
[("name")]=("Iron Ore"),[("kind")]=("Material"),[("rarity")]=("Common")},{[("id")]=("Silver Ore"),[("name")]=("Silver Ore");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{[("id")]=("Gold Ore"),[("name")]=("Gold Ore");
[("kind")]=("Material"),[("rarity")]=("Rare")};
{[("id")]=("Crystal Ore");
[("name")]=("Crystal Ore");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{[("id")]=("Obsidian Ore"),[("name")]=("Obsidian Ore");
[("kind")]=("Material"),[("rarity")]=("Rare")};
{[("id")]=("Sapphire Ore");
[("name")]=("Sapphire Ore");
[("kind")]=("Material"),[("rarity")]=("Epic")};
{[("id")]=("Emerald Ore"),[("name")]=("Emerald Ore");
[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("Ruby Ore");
[("name")]=("Ruby Ore");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{[("id")]=("Uranium Ore"),[("name")]=("Uranium Ore"),[("kind")]=("Material");
[("rarity")]=("Epic")},{[("id")]=("Platinum Ore"),[("name")]=("Platinum Ore"),[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("Titanium Ore");
[("name")]=("Titanium Ore");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{[("id")]=("Diamond Ore");
[("name")]=("Diamond Ore");
[("kind")]=("Material"),[("rarity")]=("Epic")},{[("id")]=("Void Ore"),[("name")]=("Void Ore");
[("kind")]=("Material"),[("rarity")]=("Godly")}}do
local f={}
for c,I in ipairs({("HealthPotion");
("Apple");
("GoldenApple"),("Milk"),("Egg"),("ClothFabric");
("Bone");
("LegendaryShard");
("GodlyShard");
("Cobweb");
("RiftKey");
("WeaponTierScroll"),("ArmourTierScroll"),("MountTierScroll"),("AbilityRune");
("Poison1Book");
("Poison2Book"),("StarfallBook");
("VoodooHexBook"),("ReapersTollBook"),("Chicken Crown"),("Leather Helmet"),("Leather Leggings"),("Leather Boots"),("Leather ChestPlate"),("Iron Helmet"),("Iron Leggings"),("Iron Boots");
("Iron ChestPlate"),("Gold Helmet"),("Gold Leggings");
("Gold Boots"),("Gold ChestPlate");
("Rune Helmet"),("Rune Leggings");
("Rune Boots");
("Rune ChestPlate");
("Spider ChestPlate");
("Spider Helmet");
("Spider Leggings");
("Spider Boots");
("Jungle Helmet");
("Jungle ChestPlate"),("Jungle Leggings");
("Jungle Boots");
("Cobra Helmet"),("Cobra ChestPlate"),("Cobra Leggings"),("Cobra Boots"),("Soul Helmet");
("Soul ChestPlate");
("Soul Leggings"),("Soul Boots");
("Emerald Helmet"),("Emerald ChestPlate"),("Emerald Leggings"),("Emerald Boots"),("Cursed Helmet");
("Cursed ChestPlate");
("Cursed Leggings"),("Cursed Boots");
("Dark Helmet");
("Dark ChestPlate");
("Dark Leggings"),("Dark Boots");
("Diamond Helmet");
("Diamond ChestPlate");
("Diamond Leggings"),("Diamond Boots");
("Vampire Bat Helmet"),("Vampire Bat ChestPlate"),("Vampire Bat Leggings");
("Vampire Bat Boots"),("PumpkinChest"),("Diamond Sword");
("Jungle Great Sword");
("Jungle Hammer");
("Cobra Spear"),("Emerald Hammer");
("Cursed Sword");
("Cursed Greataxe"),("Dark Dagger"),("Dark Axe"),("Cobra Twinblade Axe"),("Basic Katana"),("Basic Dagger");
("Basic Axe");
("Basic Great Axe");
("Basic Great Sword"),("Basic Hammer"),("Basic Scythe"),("Basic Spear"),("Basic Twinblade Axe");
("Rune Sword"),("Amethyst Sword");
("Phantom Katana"),("Rune Greatsword");
("Venom Dagger");
("Spider Dagger"),("Primal Axe"),("Royal Axe"),("Quartz Hammer");
("Potion Spear");
("Hunter Spear"),("Bat Greataxe"),("Bat Bow");
("Bat Striker");
("Soul Scythe");
("Shadow Katana"),("Ruby Helmet"),("Ruby ChestPlate"),("Ruby Leggings"),("Ruby Boots");
("Sea Helmet"),("Sea ChestPlate");
("Sea Leggings");
("Sea Boots"),("Crab Helmet"),("Crab ChestPlate");
("Crab Leggings");
("Crab Boots");
("Ruby Sword"),("Ruby Spear");
("Ruby Twinblade Axe"),("Sea Spear"),("Sea Twinblade Axe"),("Crab Katana"),("Crab Spear"),("Crab Hammer"),("Anchor Blade"),("Coral Axe"),("Coconut"),("Wood"),("JungleWood");
("DarkWood");
("PalmWood");
("Glowcap");
("LivingPumpkin"),("Coal Ore"),("Copper Ore");
("Iron Ore"),("Silver Ore"),("Gold Ore"),("Crystal Ore"),("Obsidian Ore"),("Sapphire Ore");
("Emerald Ore");
("Ruby Ore"),("Uranium Ore"),("Platinum Ore"),("Titanium Ore");
("Diamond Ore"),("Void Ore")})do f[I]=true
end
for c=#I,1,-1 do
if not f[I[c][("id")]]then table[("remove")](I,c)
end
end
if type(C[("CollectItems")])==("table")then
for c=#C[("CollectItems")],1,-1 do
if not f[C[("CollectItems")][c]]then table[("remove")](C[("CollectItems")],c)
end
end
end
end
local p,s,a,t={},{},{},{}
for f,c in ipairs(I)do p[c[("id")]]=c s[c[("id")]:lower()]=c[("id")]s[c[("name")]:lower()]=c[("id")]a[c[("name")]]=c[("id")]t[c[("id")]]=c[("name")]
end
local Z={[("Helmet")]=true;
[("ChestPlate")]=true;
[("Leggings")]=true;
[("Boots")]=true}E,Y,F={},{},{}
for f,c in ipairs(I)do
if c[("kind")]==("Armor")then
local f,I=c[("id")]:match(("^(.*) (%S+)$"))
local b=c[("name")]:match(("^(.*) %S+$"))
if f and Z[I]then c[("set")],c[("piece")]=f,I
else f,b=c[("id")],c[("name")]c[("set")]=f
end
if not Y[f]then table[("insert")](E,f)Y[f]=b or f F[b or f]=f
end
end
end
local
function j(f)
return s[(tostring(f)):lower()]or tostring(f)
end
function b(f)
return t[f]or f
end
local
function P(f)
return a[f]or f
end
local
function L(f)
local c=f:GetAttribute(D)
if type(c)~=("string")or c==("")then c=f[("Name")]
end
return j(c)
end
local
function y(f)
local c={}
for f,I in ipairs(f or{})do c[tostring(I)]=true
end
return c
end
function d(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I[("Title")]or I[("Name")]or I[("Value")]
end
if I~=nil and tostring(I)~=M then table[("insert")](c,P(tostring(I)))
end
end
elseif f~=nil and tostring(f)~=M then table[("insert")](c,P(tostring(f)))
end
return c
end
local
function z(f,c)
local I=f[("Parent")]
if I and I:IsA(("Attachment"))then
return I[("WorldPosition")]
end
if I and I:IsA(("BasePart"))then
return I[("Position")]
end
return(c:GetPivot())[("Position")]
end
local
function q()
local c=workspace:FindFirstChild(f)
local I=l[("Character")]
local E=I and I:FindFirstChild(("HumanoidRootPart"))
if not c or not E then
return{}
end
local Y=y(C[("CollectItems")])
local F=y(C[("CollectKinds")])
local b=y(C[("CollectArmorSets")])
local d=y(C[("CollectArmorPieces")])
local o={}
for f,c in ipairs(c:GetChildren())do
if c:IsA(("Model"))and c:GetAttribute(("ServerDropResting"))==true then
local f=L(c)
local I=p[f]
local l=false
if I and(I[("kind")]==("Armor")and b[I[("set")]])then l=(#C[("CollectArmorPieces")]==0)or(I[("piece")]~=nil and d[I[("piece")]]==true)
end
if C[("CollectAll")]or Y[f]or(I and F[I[("kind")]])or l then
local f=c:FindFirstChildWhichIsA(("ProximityPrompt"),true)
if f and f[("Enabled")]then
local I=z(f,c)table[("insert")](o,{[("model")]=c,[("prompt")]=f;
[("pos")]=I;
[("dist")]=((I-E[("Position")]))[("Magnitude")]})
end
end
end
end table[("sort")](o,
function(f,c)
return f[("dist")]<c[("dist")]
end)
return o
end
local
function H(f)
if typeof(fireproximityprompt)==("function")then fireproximityprompt(f)
else f:InputHoldBegin()task[("wait")](((f[("HoldDuration")]or 0))+.05)f:InputHoldEnd()
end
end c[("wantedDrops")],c[("pickup")],c[("dropItemId")],c[("toSet")]=q,H,L,y
local R={[("skip")]=setmetatable({},{[("__mode")]=("k")}),[("near")]=setmetatable({},{[("__mode")]=("k")});
[("clearAt")]=nil;
[("startedAt")]=nil}
function o()R[("clearAt")],R[("startedAt")]=nil,nil table[("clear")](R[("skip")])table[("clear")](R[("near")])
end
local
function g()
return C[("CollectAll")]or#((C[("CollectKinds")]or{}))>0 or#((C[("CollectItems")]or{}))>0 or#((C[("CollectArmorSets")]or{}))>0
end
function V()
if not C[("SweepEnabled")]or not g()then
return nil
end
local f=os[("clock")]()R[("clearAt")]=R[("clearAt")]or f R[("startedAt")]=R[("startedAt")]or f
if f-R[("startedAt")]>((tonumber(C[("SweepMaxTime")])or 30))then
return nil
end
local c=tonumber(C[("SweepRadius")])or 80
for f,I in ipairs(q())do
if not R[("skip")][I[("model")]]and I[("dist")]<=c then
return I
end
end
if f-R[("clearAt")]<((tonumber(C[("SweepGrace")])or 2))then
return ("wait")
end
return nil
end
function X(f)
local c=math[("max")](1,((f[("prompt")][("MaxActivationDistance")]or 10))-1.5)
if f[("dist")]>c then
return
end
local I=os[("clock")]()
local E=R[("near")][f[("model")]]
if not E then E={[("at")]=0,[("tries")]=0}R[("near")][f[("model")]]=E
end
if I-E[("at")]>.7 then E[("at")]=I E[("tries")]=E[("tries")]+1
if E[("tries")]>5 then R[("skip")][f[("model")]]=true
return
end task[("spawn")](H,f[("prompt")])
end
end
end
local D=("WorldBits")
local M,p,a,t=c[("wantedDrops")],c[("pickup")],c[("dropItemId")],c[("toSet")]
local
function P(f)
local c=t(C[("CollectKnown")])
local I=0
for f,E in ipairs(f)do
if E~=("")and not c[E]then c[E]=true I=I+1
end
end
if I>0 then
local f={}
for c in pairs(c)do table[("insert")](f,c)
end table[("sort")](f)C[("CollectKnown")]=f s()
end
return I
end
local
function L()
local f=workspace:FindFirstChild(D)
if not f then
return 0
end
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Model"))then table[("insert")](c,a(I))
end
end
return P(c)
end
local y=setmetatable({},{[("__mode")]=("k")})task[("spawn")](
function()
while task[("wait")](.15)do
if C[("AutoCollectEnabled")]then pcall(
function()
local f=os[("clock")]()
local c=false
local I=nil
local E=tonumber(C[("CollectWalkRadius")])or 40
local Y=tonumber(C[("CollectRadius")])or 12
for F,b in ipairs(M())do
local l=Y
if not C[("CollectIgnoreRange")]then l=math[("min")](Y,((b[("prompt")][("MaxActivationDistance")]or 10))-1)
end l=math[("max")](1,l)
if b[("dist")]<=l then c=true
if f-((y[b[("model")]]or 0))>.8 then y[b[("model")]]=f task[("spawn")](p,b[("prompt")])
end
elseif not I and(C[("CollectWalk")]and b[("dist")]<=E)then I=b
end
end
if I and(not c and not C[("FlyEnabled")])then
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c then c:MoveTo(I[("pos")])
end
end
end)
end
end
end)
local
function z(c)C[("AutoCollectEnabled")]=c s()
if c then L()
end f:Notify({[("Title")]=("Auto Collect");
[("Content")]=c and ("Activated")or ("Deactivated"),[("Duration")]=2})
end
function Z.AutoCollect(f)z(f)j(("AutoCollectEnabled"),f)
end
return{[("ARMOR_LABEL_TO_SET")]=F;
[("ARMOR_SET_LABEL")]=Y;
[("ARMOR_SET_ORDER")]=E,[("ITEM_DB")]=I,[("applyAutoCollect")]=z;
[("labelOf")]=b,[("normalizeSelection")]=d,[("sweepNext")]=V;
[("sweepPickup")]=X;
[("sweepReset")]=o}
end))()y=c[("ARMOR_LABEL_TO_SET")]z=c[("ARMOR_SET_LABEL")]q=c[("ARMOR_SET_ORDER")]H=c[("ITEM_DB")]R=c[("applyAutoCollect")]g=c[("labelOf")]h=c[("normalizeSelection")]u=c[("sweepNext")]J=c[("sweepPickup")]O=c[("sweepReset")]
end
local K={}
function K.locked()
return l:GetAttribute(("DungeonRun"))~=nil or l:GetAttribute(("HDRun"))~=nil or l:GetAttribute(("DraculaCastleRun"))~=nil
end K[("fo")]={}
function K.farmNoclip(f,c)K[("fo")][f]=c and true or false
local E=false
for f,c in pairs(K[("fo")])do
if c then E=true break
end
end
if E and not K[("fnc")]then K[("fnc")]=I[("Stepped")]:Connect(
function()
local f=l[("Character")]
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c[("CanCollide")]then c[("CanCollide")]=false
end
end
end
end)
elseif not E and K[("fnc")]then K[("fnc")]:Disconnect()K[("fnc")]=nil
end
end
function K.deny(c,I)C[I]=false pcall(j,I,false)
if os[("clock")]()-((K[("denyAt")]or 0))>3 then K[("denyAt")]=os[("clock")]()f:Notify({[("Title")]=c;
[("Content")]=("Not available inside a dungeon (full version only)"),[("Duration")]=3})
end
end
local
function T()
local f=l[("Character")]
if not f then
return
end
local c=f:FindFirstChild(("HumanoidRootPart"))
if not c then
return
end
if C[("AntiKnockbackEnabled")]and(not K[("locked")]()and not C[("FlyEnabled")])then
local f=PhysicalProperties[("new")](C[("AntiKnockbackDensity")],.3,.5,1,1)c[("CustomPhysicalProperties")]=f
else c[("CustomPhysicalProperties")]=nil
end
end
local
function i(c)
if c and K[("locked")]()then K[("deny")](("Anti Knockback"),("AntiKnockbackEnabled"))c=false
end
if c and C[("FlyEnabled")]then c=false f:Notify({[("Title")]=("Anti Knockback");
[("Content")]=("Off while Fly is on"),[("Duration")]=2})task[("defer")](
function()j(("AntiKnockbackEnabled"),false)
end)
end C[("AntiKnockbackEnabled")]=c s()T()
if c then
if not K[("ak")]then K[("ak")]=I[("Heartbeat")]:Connect(
function()
if C[("FlyEnabled")]then
if not K[("akOff")]then K[("akOff")]=true task[("defer")](
function()K[("akOff")]=nil i(false)j(("AntiKnockbackEnabled"),false)
end)
end
return
end
local f=l[("Character")]
if f and f:FindFirstChild(("HumanoidRootPart"))then
local c=f[("HumanoidRootPart")]
for f,c in pairs(c:GetChildren())do
if c:IsA(("BodyMover"))or c:IsA(("BodyVelocity"))or c:IsA(("BodyForce"))or c:IsA(("VectorForce"))or c:IsA(("LinearVelocity"))then c:Destroy()
end
end
end
end)
end f:Notify({[("Title")]=("Anti Knockback"),[("Content")]=("Activated"),[("Duration")]=2})
else
if K[("ak")]then K[("ak")]:Disconnect()K[("ak")]=nil
end f:Notify({[("Title")]=("Anti Knockback");
[("Content")]=("Deactivated");
[("Duration")]=2})
end
end
local
function Q(c)
if K[("inf")]then K[("inf")]:Disconnect()K[("inf")]=nil
end C[("InfJumpEnabled")]=c s()
if c then K[("inf")]=E[("JumpRequest")]:Connect(
function()
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c then c:ChangeState(Enum[("HumanoidStateType")][("Jumping")])
end
end)f:Notify({[("Title")]=("Inf Jump"),[("Content")]=("Activated");
[("Duration")]=2})
else f:Notify({[("Title")]=("Inf Jump");
[("Content")]=("Deactivated");
[("Duration")]=2})
end
end
function Z.InfJump(f)Q(f)j(("InfJumpEnabled"),f)
end
local
function N(c,E)
if K[("noclip")]then K[("noclip")]:Disconnect()K[("noclip")]=nil
end
if c and(not E and K[("locked")]())then K[("deny")](("Noclip"),("NoclipEnabled"))c=false
end C[("NoclipEnabled")]=c s()
if c then K[("noclip")]=I[("Stepped")]:Connect(
function()
local f=l[("Character")]
if f then
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BasePart"))and c[("CanCollide")]then c[("CanCollide")]=false
end
end
end
end)f:Notify({[("Title")]=("Noclip");
[("Content")]=("Activated");
[("Duration")]=2})
else f:Notify({[("Title")]=("Noclip");
[("Content")]=("Deactivated"),[("Duration")]=2})
end
end
function Z.Noclip(f)N(f)j(("NoclipEnabled"),C[("NoclipEnabled")])
end task[("spawn")](
function()
while task[("wait")](.25)do
if K[("locked")]()then
if C[("NoclipEnabled")]then pcall(N,false)pcall(j,("NoclipEnabled"),false)
end
if C[("AntiKnockbackEnabled")]then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end
end
end
end)
local A={[("Active")]=false}
local S={[("Active")]=false}
local w={[("Active")]=false}
local e={[("Active")]=false;
[("WF")]={[("Active")]=false}}
local v={[("Active")]=false}
local x={[("active")]=false;
[("bg")]=nil;
[("bv")]=nil;
[("up")]=nil;
[("down")]=nil,[("vertical")]=0,[("btn")]=0,[("gui")]=nil}
local
function n()
if x[("gui")]then pcall(
function()x[("gui")]:Destroy()
end)x[("gui")]=nil
end x[("btn")]=0
if x[("bg")]then pcall(
function()x[("bg")]:Destroy()
end)x[("bg")]=nil
end
if x[("bv")]then pcall(
function()x[("bv")]:Destroy()
end)x[("bv")]=nil
end
if x[("up")]then x[("up")]:Disconnect()x[("up")]=nil
end
if x[("down")]then x[("down")]:Disconnect()x[("down")]=nil
end x[("vertical")]=0 x[("active")]=false x[("walking")]=false
end
function x.mkButtons()
if x[("gui")]then pcall(
function()x[("gui")]:Destroy()
end)x[("gui")]=nil
end x[("btn")]=0
if not C[("FlyBtns")]then
return
end
local f=Instance[("new")](("ScreenGui"))f[("Name")]=("FlyBtns")f[("ResetOnSpawn")]=false f[("DisplayOrder")]=50 pcall(
function()f[("Parent")]=(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not f[("Parent")]then f:Destroy()
return
end
local
function c(c,I,E)
local Y=Instance[("new")](("TextButton"))Y[("Size")]=UDim2[("fromOffset")](64,64)Y[("Position")]=UDim2[("new")](1,-90,.5,I)Y[("BackgroundColor3")]=Color3[("fromRGB")](30,30,36)Y[("BackgroundTransparency")]=.25 Y[("TextColor3")]=Color3[("new")](1,1,1)Y[("TextSize")]=30 Y[("Font")]=Enum[("Font")][("GothamBold")]Y[("Text")]=c Y[("AutoButtonColor")]=true Y[("Parent")]=f
local F=Instance[("new")](("UICorner"))F[("CornerRadius")]=UDim[("new")](0,14)F[("Parent")]=Y Y[("InputBegan")]:Connect(
function(f)
if f[("UserInputType")]==Enum[("UserInputType")][("Touch")]or f[("UserInputType")]==Enum[("UserInputType")][("MouseButton1")]then x[("btn")]=E
end
end)Y[("InputEnded")]:Connect(
function(f)
if((f[("UserInputType")]==Enum[("UserInputType")][("Touch")]or f[("UserInputType")]==Enum[("UserInputType")][("MouseButton1")]))and x[("btn")]==E then x[("btn")]=0
end
end)
end c(("▲"),-72,1)c(("▼"),8,-1)x[("gui")]=f
end
local
function k()
local c=l[("Character")]
if not c then
return
end
local Y=c:FindFirstChild(("HumanoidRootPart"))
local F=c:FindFirstChildOfClass(("Humanoid"))
if not Y or not F then
return
end n()x[("active")]=true
if C[("AntiKnockbackEnabled")]then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end pcall(
function()F[("PlatformStand")]=true
end)x[("bg")]=Instance[("new")](("BodyGyro"),Y)x[("bg")][("P")]=90000 x[("bg")][("MaxTorque")]=Vector3[("new")](9000000000,9000000000,9000000000)x[("bg")][("CFrame")]=Y[("CFrame")]x[("bv")]=Instance[("new")](("BodyVelocity"),Y)x[("bv")][("Velocity")]=Vector3[("zero")]x[("bv")][("MaxForce")]=Vector3[("new")](9000000000,9000000000,9000000000)x[("mkButtons")]()x[("up")]=E[("InputBegan")]:Connect(
function(f,c)
if c then
return
end
if f[("KeyCode")]==Enum[("KeyCode")][("E")]then x[("vertical")]=1
end
if f[("KeyCode")]==Enum[("KeyCode")][("Q")]then x[("vertical")]=-1
end
end)x[("down")]=E[("InputEnded")]:Connect(
function(f)
if f[("KeyCode")]==Enum[("KeyCode")][("E")]and x[("vertical")]==1 then x[("vertical")]=0
end
if f[("KeyCode")]==Enum[("KeyCode")][("Q")]and x[("vertical")]==-1 then x[("vertical")]=0
end
end)task[("spawn")](
function()
while x[("active")]do I[("RenderStepped")]:Wait()
local f=l[("Character")]
local c=f and f:FindFirstChild(("HumanoidRootPart"))
if not c then x[("active")]=false break
end
local Y=math[("clamp")](tonumber(C[("FlySpeed")])or 40,5,40)
local F=((((x[("vertical")]~=0 and x[("vertical")]or x[("btn")]))*Y)*math[("clamp")](tonumber(C[("FlyVert")])or 6,1,11))/10
local b=d[("CFrame")]
local o=Vector3[("zero")]
if not E:GetFocusedTextBox()then
local f=E:IsKeyDown(Enum[("KeyCode")][("W")])
local c=E:IsKeyDown(Enum[("KeyCode")][("A")])
local I=E:IsKeyDown(Enum[("KeyCode")][("S")])
local l=E:IsKeyDown(Enum[("KeyCode")][("D")])
local d=((l and 1 or 0))-((c and 1 or 0))
local V=((I and 1 or 0))-((f and 1 or 0))
local X=Vector3[("new")](d,0,V)
if X[("Magnitude")]>0 then X=X[("Unit")]
end
local D=(b[("RightVector")]*X[("X")])+(b[("LookVector")]*-X[("Z")])o=D*Y+Vector3[("new")](0,F,0)
else o=Vector3[("new")](0,F,0)
end
if A[("Active")]and A[("Step")]then
local f,I=A[("Step")](c,Y)
if f then o=f
if I then b=I
end
end
elseif w[("Active")]and w[("Step")]then
local f,I=w[("Step")](c,Y)
if f then o=f
if I then b=I
end
end
elseif S[("Active")]and S[("Step")]then
local f,I=S[("Step")](c,Y)
if f then o=f
if I then b=I
end
end
elseif e[("Active")]and e[("Step")]then
local f,I=e[("Step")](c,Y)
if f then o=f
if I then b=I
end
end
elseif e[("WF")][("Active")]and e[("WF")][("Step")]then
local f,I=e[("WF")][("Step")](c,Y)
if f then o=f
if I then b=I
end
end
elseif v[("Active")]and v[("Step")]then
local f,I=v[("Step")](c,Y)
if f then o=f
if I then b=I
end
end
end
local V=false
if V~=x[("walking")]then x[("walking")]=V pcall(
function()
local c=f:FindFirstChildOfClass(("Humanoid"))
local I=V and Vector3[("zero")]or Vector3[("new")](9000000000,9000000000,9000000000)x[("bv")][("MaxForce")]=I x[("bg")][("MaxTorque")]=I
if c then c[("PlatformStand")]=not V
end
end)
end
if not V then x[("bv")][("Velocity")]=o x[("bg")][("CFrame")]=b
end
end
end)f:Notify({[("Title")]=("Fly"),[("Content")]=("Activated (E=Up, Q=Down)");
[("Duration")]=2})
end
local
function B()n()
local c=l[("Character")]
if c then
local f=c:FindFirstChildOfClass(("Humanoid"))
if f then pcall(
function()f[("PlatformStand")]=false
end)
end
end f:Notify({[("Title")]=("Fly"),[("Content")]=("Deactivated"),[("Duration")]=2})
end
local
function G(f)C[("FlyEnabled")]=f s()
if f and C[("AntiKnockbackEnabled")]then pcall(i,false)pcall(j,("AntiKnockbackEnabled"),false)
end
if f then k()
else B()
end
end l[("CharacterAdded")]:Connect(
function(f)task[("wait")](.5)
if C[("FlyEnabled")]then k()
end
if C[("SpeedEnabled")]then
local c=f:WaitForChild(("Humanoid"),5)
if c then c[("WalkSpeed")]=C[("WalkSpeed")]
end
end
if C[("AntiKnockbackEnabled")]then T()
end
end)
local
function W(c)
if K[("speed")]then K[("speed")]:Disconnect()K[("speed")]=nil
end C[("SpeedEnabled")]=c s()
local E=l[("Character")]
local Y=E and E:FindFirstChildOfClass(("Humanoid"))
if c then
if Y then Y[("WalkSpeed")]=C[("WalkSpeed")]
end K[("speed")]=I[("Stepped")]:Connect(
function()
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c and c[("WalkSpeed")]~=C[("WalkSpeed")]then c[("WalkSpeed")]=C[("WalkSpeed")]
end
end)f:Notify({[("Title")]=("Speed"),[("Content")]=("Walk speed: %d"):format(C[("WalkSpeed")]);
[("Duration")]=2})
else
if Y then Y[("WalkSpeed")]=16
end f:Notify({[("Title")]=("Speed"),[("Content")]=("Deactivated"),[("Duration")]=2})
end
end
function Z.Speed(f)W(f)j(("SpeedEnabled"),f)
end
local
function r(f)
return math[("clamp")](tonumber(f)or 0,-10,20)
end
local m={[("flyByFarm")]=false;
[("noclipByUs")]=false}
local
function U()
if not C[("FlyEnabled")]then m[("flyByFarm")]=true G(true)j(("FlyEnabled"),true)
elseif not x[("active")]then k()
end
end
local
function fd()
if m[("flyByFarm")]and not((C[("DFEnabled")]or C[("VXEnabled")]or C[("DKEnabled")]or C[("BSEnabled")]or C[("CPEnabled")]))then m[("flyByFarm")]=false
if C[("FlyEnabled")]then G(false)j(("FlyEnabled"),false)
end
end
end
local cd,Id do
local c=((
function()
local
function c(f)
return math[("clamp")](tonumber(f)or 10,0,10)
end
local I={[("boss")]=nil,[("airborne")]=false;
[("lastDir")]=nil,[("lastLabel")]=nil;
[("lastLabelAt")]=0,[("noBossAt")]=nil,[("lastSummon")]=0,[("busy")]=false,[("weapon")]=nil}
local E=Vector3[("new")](-480,62,320)
local
function Y(f)
local c=os[("clock")]()
if f~=I[("lastLabel")]and c-I[("lastLabelAt")]>2.5 then I[("lastLabel")],I[("lastLabelAt")]=f,c
end
end
local
function o(f)
return typeof(f)==("Instance")and(f:IsA(("Model"))and(f[("Parent")]~=nil and(f:GetAttribute(("CharacterId"))==("MageBoss")and f:GetAttribute(("_SharedBoss"))==true)))
end
local
function V(f)
local c=f:FindFirstChildOfClass(("Humanoid"))
if c then
return c[("Health")]>0
end
return((tonumber(f:GetAttribute(("Health")))or 1))>0 and not f:GetAttribute(("_Dying"))
end
local
function X()
if I[("boss")]and(o(I[("boss")])and V(I[("boss")]))then
return I[("boss")]
end I[("boss")]=nil
local f=workspace:FindFirstChild(("Knight_Live"))
if f then
for f,c in ipairs(f:GetChildren())do
if o(c)and V(c)then I[("boss")]=c
return c
end
end
end
return nil
end
local
function D(f)
return f and((f:FindFirstChild(("HumanoidRootPart"))or f[("PrimaryPart")]))
end S[("sf")]={[("on")]=false;
[("wards")]=nil;
[("center")]=nil;
[("startedAt")]=0;
[("channel")]=5,[("wr")]=6.5;
[("retreat")]=false}task[("spawn")](
function()
local f=F:WaitForChild(("Quest_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local I=c and c:WaitForChild(("MageBossFX"),10)
if not I then
return
end I[("OnClientEvent")]:Connect(
function(f,c)pcall(
function()
if f==("Starfall")and type(c)==("table")then S[("sf")][("on")]=true S[("sf")][("retreat")]=false S[("sf")][("startedAt")]=tonumber(c[("startedAt")])or workspace:GetServerTimeNow()S[("sf")][("channel")]=tonumber(c[("channel")])or 5 S[("sf")][("wr")]=tonumber(c[("wardRadius")])or 6.5 S[("sf")][("center")]=(typeof(c[("center")])==("Vector3"))and c[("center")]or nil
local f={}
if type(c[("wards")])==("table")then
for c,I in pairs(c[("wards")])do
if typeof(I)==("Vector3")then table[("insert")](f,I)
end
end
end S[("sf")][("wards")]=f
elseif f==("StarfallCancel")or f==("StarfallImpact")or f==("Cleanup")then S[("sf")][("on")],S[("sf")][("retreat")]=false,false
end
end)
end)
end)
function S.Starfall()
if not S[("sf")][("on")]then
return nil
end
local f=(S[("sf")][("startedAt")]+S[("sf")][("channel")])-workspace:GetServerTimeNow()
if f<-0.4 then S[("sf")][("on")],S[("sf")][("retreat")]=false,false
return nil
end
return f
end
local
function M(f,c)
local E=RaycastParams[("new")]()E[("FilterType")]=Enum[("RaycastFilterType")][("Exclude")]
local Y={f}
if l[("Character")]then table[("insert")](Y,l[("Character")])
end
for f,c in ipairs({("Knight_Live");
("Animal_Live")})do
local I=workspace:FindFirstChild(c)
if I then table[("insert")](Y,I)
end
end E[("FilterDescendantsInstances")]=Y
local F=workspace:Raycast(c[("Position")],Vector3[("new")](0,-400,0),E)
local b=F and(c[("Position")][("Y")]-F[("Position")][("Y")])or 400
if I[("airborne")]then
if b<7 then I[("airborne")]=false
end
elseif b>10 then I[("airborne")]=true
end
end
function S.Step(f,E)
local Y=I[("boss")]
local F=D(Y)
if not F then
return nil
end E=math[("clamp")](tonumber(C[("VXSpeed")])or 20,5,20)
local b=f[("Position")]
local l=F[("Position")]
local o=S[("Starfall")]()
local V=l[("Y")]+c(C[("VXHeight")])
local X=(Vector3[("new")](l[("X")]-b[("X")],0,l[("Z")]-b[("Z")]))[("Magnitude")]
local M=I[("lastDir")]
local p=Vector3[("new")](l[("X")]-b[("X")],0,l[("Z")]-b[("Z")])
if p[("Magnitude")]>1.5 then M=p[("Unit")]
end
if not M then
local f=d[("CFrame")][("LookVector")]
local c=Vector3[("new")](f[("X")],0,f[("Z")])M=c[("Magnitude")]>.01 and c[("Unit")]or Vector3[("new")](0,0,-1)
end I[("lastDir")]=M
local s=nil
if C[("VXProne")]then s=CFrame[("lookAt")](b,b+M)*CFrame[("Angles")](-math[("pi")]/2,0,0)
elseif C[("VXFace")]then s=CFrame[("lookAt")](b,b+M)
end
if o and(C[("VXSafe")]and(S[("sf")][("wards")]and#S[("sf")][("wards")]>0))then
local f,c=nil,math[("huge")]
for I,E in ipairs(S[("sf")][("wards")])do
local Y=(Vector3[("new")](E[("X")]-b[("X")],0,E[("Z")]-b[("Z")]))[("Magnitude")]
if Y<c then f,c=E,Y
end
end
local I=f[("Y")]+3
local E=math[("sqrt")](c*c+((I-b[("Y")]))^2)
local Y=math[("max")](0,E-S[("sf")][("wr")]*.4)/20+.5
if S[("sf")][("retreat")]or o<=Y then S[("sf")][("retreat")]=true
local E=Vector3[("zero")]
if c>.6 then E=(Vector3[("new")](f[("X")]-b[("X")],0,f[("Z")]-b[("Z")]))[("Unit")]*math[("min")](20,((c-.5))*8)
end
local Y=math[("clamp")](((I-b[("Y")]))*6,-20,20)
local F=E+Vector3[("new")](0,Y,0)
if F[("Magnitude")]>20 then F=F[("Unit")]*20
end
return F,s
end
end
if I[("airborne")]then
return Vector3[("zero")],s
end
local a=0 pcall(
function()a=math[("clamp")](F[("AssemblyLinearVelocity")][("Y")],-30,30)
end)
local t=math[("clamp")](((V-b[("Y")]))*((o and 9 or 6))+a*.8,-E,E)
local Z=Vector3[("zero")]
if X>1.6 then Z=(Vector3[("new")](l[("X")]-b[("X")],0,l[("Z")]-b[("Z")]))[("Unit")]*math[("min")](E,((X-1.5))*8)
end
local j=Z+Vector3[("new")](0,t,0)
if j[("Magnitude")]>E then j=j[("Unit")]*E
end
return j,s
end
local
function p(f)
if f then U()
elseif C[("FlyEnabled")]then G(false)j(("FlyEnabled"),false)
end
end
local
function a(f)
if not((f and f:IsA(("Tool"))))then
return false
end
local c=((f[("Name")]:lower()):gsub(("[%s_]"),("")))
return c==("riftkey")or c:find(("rift"),1,true)~=nil
end
local t=nil
local
function P()
if not t then
local f,c=pcall(
function()
local f=(game:GetService(("StarterPlayer"))):FindFirstChild(("StarterPlayerScripts"))
local c=f and f:FindFirstChild(("Data_Client"))
local I=c and c:FindFirstChild(("PlayerData"))
return I and require(I)
end)
if f and c then t=c
end
end
if not t then
return nil
end
local f,c=pcall(
function()
return t:Get()
end)
return f and c or nil
end
local
function y()
local f=P()
local c=f and f[("Data")]
if not c then
return nil
end
local I,E=c[("Hotbar")],c[("Inventory")]
if type(E)~=("table")then
return nil
end
local
function Y(f)
if not f then
return nil
end
for c,I in pairs(E)do
if type(I)==("table")and type(I[f])==("table")then
return I[f]
end
end
return nil
end
if type(I)==("table")then
for f=1,9,1 do
local c=Y(I[f])
if c and((tostring(c[("Id")])):lower()):find(("rift"),1,true)then
return I[f]
end
end
end
for f,c in pairs(E)do
if type(c)==("table")then
for f,c in pairs(c)do
if type(c)==("table")and((tostring(c[("Id")])):lower()):find(("rift"),1,true)then
return f
end
end
end
end
return nil
end
local
function z()
local f=F:FindFirstChild(("Inventory_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
return c and c:FindFirstChild(("EquipRequest"))
end
local
function q(f)
if f:IsA(("BasePart"))then
return f[("Position")]
end
if f:IsA(("Model"))then
return(f:GetPivot())[("Position")]
end
return nil
end
local
function H(f,c)
local I,E=nil,c or 70
for c,Y in ipairs(b:GetTagged(("MageRift")))do
local F=Y:GetAttribute(("RiftState"))
if F and F~=("closing")then
local c=q(Y)
if c then
local Y=(Vector3[("new")](c[("X")]-f[("Position")][("X")],0,c[("Z")]-f[("Position")][("Z")]))[("Magnitude")]
if Y<=E then I,E=F,Y
end
end
end
end
return I
end
local
function R(f)
local c=workspace:FindFirstChild(("MageBoss_Arena"))
local I=c and c:FindFirstChild(("ArenaCenter"))
local Y=((I and I:IsA(("BasePart"))))and I[("Position")]or E
return((f[("Position")]-Y))[("Magnitude")]<130
end
local
function g(c)I[("lastLabel")],I[("lastLabelAt")]=c,os[("clock")]()warn(("[kw/vex] ")..tostring(c))
local E=os[("clock")]()
if c~=I[("noteLast")]or E-((I[("noteAt")]or 0))>4 then I[("noteLast")],I[("noteAt")]=c,E pcall(
function()f:Notify({[("Title")]=("Archmage Vex"),[("Content")]=tostring(c);
[("Duration")]=5})
end)
end
end task[("spawn")](
function()
local f=F:WaitForChild(("Quest_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local E=c and c:WaitForChild(("MageRift"),60)
if not E then
return
end E[("OnClientEvent")]:Connect(
function(f,c)
if f~=("summon")or type(c)~=("table")or c[("ok")]~=false then
return
end
local E=tostring(c[("reason")]or ("busy"))
local Y={[("room")]=("Rift rejected: no flat open ground here (moving and retrying)"),[("town")]=("Rift rejected: can't open a rift in town");
[("challenge")]=("Rift rejected: can't open at the challenge grounds");
[("level")]=("Rift rejected: level 100 needed"),[("open")]=("Rift rejected: a rift is already open");
[("fight")]=("Rift rejected: Vex is already fighting");
[("notheld")]=("Rift rejected: key not in hands"),[("failed")]=("Rift rejected: failed, key returned");
[("busy")]=("Rift rejected: busy")}I[("reason")],I[("reasonAt")]=E,os[("clock")]()
if E==("room")then I[("needMove")]=true
end g(Y[E]or(("Rift rejected: ")..E))
end)
end)
function S.held(f,c)
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then
if a(I)then
return I
end
if c and I:GetAttribute(("InventorySerial"))==c then
return I
end
for f,c in pairs(I:GetAttributes())do
if type(c)==("string")and(c:lower()):find(("rift"),1,true)then
return I
end
end
end
end
return nil
end
function S.snap(f)
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then c[I]=true
end
end
return c
end
function S.heldNew(f,c,I)
local E=S[("held")](f,c)
if E then
return E
end
for f,c in ipairs(f:GetChildren())do
if c:IsA(("Tool"))and(not I[c]and(c:GetAttribute(("WeaponId"))==nil and not c:GetAttribute(("IsConsumableTool"))))then
return c
end
end
return nil
end
function S.uiSlot()
local f=nil pcall(
function()
local c=l:FindFirstChildOfClass(("PlayerGui"))
local I=c and c:FindFirstChild(("Hotbar"))
local E=I and I:FindFirstChild(("Holder"))
if not E then
return
end
for c=1,9,1 do
local I=E:FindFirstChild(("Slot")..c)
local Y=I and I:GetAttribute(("ItemId"))
if type(Y)==("string")and(Y:lower()):find(("rift"),1,true)then f=c
return
end
end
end)
return f
end
function S.slotOf(f)
local c=P()
local I=c and(c[("Data")]and c[("Data")][("Hotbar")])
if type(I)==("table")then
for c=1,9,1 do
if I[c]==f then
return c
end
end
end
return nil
end
function S.scan()S[("scanPath")]=nil
local f=P()
local c=f and f[("Data")]
local I,E,Y={},{},{}
if type(c)~=("table")then
return nil,I
end
local
function F(f,c,b,l)
if b>6 or Y[f]then
return
end Y[f]=true
for f,Y in pairs(f)do
local d=c..(("/")..tostring(f))
if type(f)==("string")and(f:lower()):find(("rift"),1,true)then I[#I+1]=("KEY  ")..(d..((" = ")..type(Y)))E[#E+1]={[("serial")]=f,[("path")]=d}
end
if type(Y)==("string")then
if(Y:lower()):find(("rift"),1,true)then I[#I+1]=("VAL  ")..(d..((" = ")..Y))
if type(l)==("string")then E[#E+1]={[("serial")]=l;
[("path")]=c}
end
end
elseif type(Y)==("table")then F(Y,d,b+1,f)
end
end
end F(c,("Data"),0,nil)
local b=nil
for f,c in ipairs(E)do
if c[("path")]:find(("Inventory"),1,true)then b=c break
end
end b=b or E[1]
if b then S[("scanPath")]=b[("path")]
return b[("serial")],I
end
return nil,I
end
function S.dump(f)
local c=P()
local I=c and c[("Data")]
local E={}
if type(I)~=("table")then E[1]=("no player data (PlayerData module not found)")
else
for f,c in pairs(I)do
if type(c)==("table")then
local I=0
for f in pairs(c)do I=I+1
end E[#E+1]=("Data.")..(tostring(f)..((" = table(")..(I..(")"))))
else E[#E+1]=("Data.")..(tostring(f)..((" = ")..type(c)))
end
end
local f=I[("Inventory")]
if type(f)==("table")then
for f,c in pairs(f)do
if type(c)==("table")then
local I,Y={},0
for f,c in pairs(c)do Y=Y+1
if#I<8 then I[#I+1]=type(c)==("table")and tostring(c[("Id")])or(tostring(f)..(("=")..tostring(c)))
end
end E[#E+1]=("Inventory.")..(tostring(f)..((" (")..(Y..(("): ")..table[("concat")](I,(", "))))))
end
end
end
local c=I[("Hotbar")]
if type(c)==("table")then
for f=1,9,1 do E[#E+1]=("Hotbar[")..(f..(("] = ")..tostring(c[f])))
end
end
end
if f and#f>0 then E[#E+1]=("-- 'rift' matches --")
for f,c in ipairs(f)do E[#E+1]=c
end
else E[#E+1]=("-- 'rift' matches: none --")
end
return table[("concat")](E,("\
"))
end
function S.report(f)
for f in((f..("\
"))):gmatch(("(.-)\
"))do warn(("[kw/vex dump] ")..f)
end pcall(
function()
if setclipboard then setclipboard(f)
end
end)pcall(
function()
if not isfolder(("kw_free"))then makefolder(("kw_free"))
end writefile(("kw_free/vexdump.txt"),f)
end)g(("Data dump copied to clipboard and saved to kw_free/vexdump.txt (also in console F9). Send it to the developer"))
end
function S.freeSlot()
local f=P()
local c=f and(f[("Data")]and f[("Data")][("Hotbar")])
if type(c)~=("table")then
return nil
end
for f=2,9,1 do
if type(c[f])~=("string")or c[f]==("")then
return f
end
end
return nil
end
function S.press(f)pcall(
function()
local c={("One");
("Two");
("Three");
("Four");
("Five"),("Six");
("Seven"),("Eight"),("Nine")}
local I=Enum[("KeyCode")][c[f]]
local E=game:GetService(("VirtualInputManager"))E:SendKeyEvent(true,I,false,game)task[("wait")](.06)E:SendKeyEvent(false,I,false,game)
end)
end
function S.silentSlot(f)
if not((getconnections and f))then
return
end pcall(
function()
local c={("One"),("Two");
("Three"),("Four");
("Five"),("Six"),("Seven");
("Eight"),("Nine")}
local I=Enum[("KeyCode")][c[f]]
local E=game:GetService(("UserInputService"))
local Y=game:GetService(("CoreGui"))
for f,c in ipairs({("InputBegan");
("InputEnded")})do
for f,E in ipairs(getconnections(E[c]))do
local F=E[("Function")]
if type(F)==("function")then
local f,E=pcall(
function()
return(getfenv(F))[("script")]
end)
if f and(typeof(E)==("Instance")and not E:IsDescendantOf(Y))then
local f={[("UserInputType")]=Enum[("UserInputType")][("Keyboard")];
[("KeyCode")]=I,[("UserInputState")]=(c==("InputBegan"))and Enum[("UserInputState")][("Begin")]or Enum[("UserInputState")][("End")]}pcall(F,f,false)
end
end
end task[("wait")](.06)
end
end)
end
local
function h()I[("busy")]=true I[("lastSummon")]=os[("clock")]()task[("spawn")](
function()
local f,c=pcall(
function()
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
local E=f and f:FindFirstChild(("HumanoidRootPart"))
if not c or not E or c[("Health")]<=0 then
return
end p(false)task[("wait")](.3)
if I[("needMove")]then I[("needMove")]=false I[("moveN")]=(((I[("moveN")]or 0))%6)+1
local f=math[("rad")](I[("moveN")]*63)
local Y=14+I[("moveN")]*4 c:MoveTo(E[("Position")]+Vector3[("new")](math[("cos")](f)*Y,0,math[("sin")](f)*Y))
local F=os[("clock")]()
while os[("clock")]()-F<3 and c[("Parent")]do task[("wait")](.1)
end
end
local Y=os[("clock")]()
while c[("Parent")]and(c[("FloorMaterial")]==Enum[("Material")][("Air")]and os[("clock")]()-Y<5)do task[("wait")](.1)
end
local b=z()
local d=y()
local o=nil
if not d then d,o=S[("scan")]()
if d then g(("Rift Key found by deep scan: ")..(tostring(d)..((" at ")..tostring(S[("scanPath")]))))
end
end
local V=(not d)and S[("uiSlot")]()or nil
local X=S[("held")](f,d)
if not X then
if not d and not V then g(("Rift Key not found in your inventory data (no item with 'rift' in its Id)"))
if os[("clock")]()-((I[("dumpAt")]or-999))>60 then I[("dumpAt")]=os[("clock")]()S[("report")](S[("dump")](o))
end
return
end
if d and not b then g(("Inventory_Engine EquipRequest remote not found"))
return
end
if V then g(("Rift Key found in hotbar slot ")..(V..(" (UI mode)")))
end
local E=F:FindFirstChild(("Inventory_Engine"))
local Y=E and E:FindFirstChild(("Remotes"))
local D=Y and Y:FindFirstChild(("HotbarBindRequest"))
local M=nil
local p={}
for f,c in ipairs({b,D})do
if c then p[#p+1]=c[("OnClientEvent")]:Connect(
function(f)
if type(f)==("string")then M=f
end
end)
end
end
local s=V or S[("slotOf")](d)
local C=os[("clock")]()
while f:GetAttribute(("IsDrinking"))and os[("clock")]()-C<6 do task[("wait")](.1)
end
if not s then
local c=S[("freeSlot")]()g(("Rift Key is not in the hotbar. Free slot: ")..(tostring(c)..((", bind remote: ")..tostring(D~=nil))))
if D then
local I={
function()D:FireServer(d)
end,
function()D:FireServer(d,c)
end,
function()D:FireServer(c,d)
end}
for E=1,#I,1 do
if E>1 and not c then break
end pcall(I[E])
local Y=os[("clock")]()
while os[("clock")]()-Y<1.3 do task[("wait")](.1)s=S[("slotOf")](d)X=S[("held")](f,d)
if s or X then break
end
end
if s or X then g(("Bound to hotbar slot ")..(tostring(s)..((" (variant ")..(E..(")")))))break
end
if M==("full")then break
end
end
end
if not s and not X then g(M==("full")and ("Hotbar is full: free one slot (2-9) for Rift Key")or ("Could not bind Rift Key to the hotbar (server ignored the request)"))
end
end
if not X then
local I=S[("snap")](f)
for E=1,8,1 do X=S[("heldNew")](f,d,I)
if X then break
end
if c[("Health")]<=0 then
return
end
local Y=E%4
if Y==1 then
if d and b then b:FireServer(d)
end
elseif Y==2 and s then S[("press")](s)
elseif Y==3 and s then S[("silentSlot")](s)
else
local f=l:FindFirstChildOfClass(("Backpack"))
if f then
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))and((a(I)or I:GetAttribute(("InventorySerial"))==d))then pcall(
function()c:EquipTool(I)
end)break
end
end
end
end
local F=os[("clock")]()
while os[("clock")]()-F<2 do task[("wait")](.1)X=S[("heldNew")](f,d,I)
if X then break
end
end
if X then break
end
end
end
for f,c in ipairs(p)do c:Disconnect()
end
if not X then
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))then c[#c+1]=I[("Name")]
end
end g(M==("full")and ("Hotbar full (1 weapon + 8 items): free one slot for Rift Key")or M==("in_use")and ("Rift Key: item is in use right now")or(("Can't equip Rift Key (slot ")..(tostring(s)..(("), in hands: ")..((#c>0 and table[("concat")](c,(", "))or ("nothing")))))))
return
end
end task[("wait")](.4)X:Activate()
local D=os[("clock")]()
local M=false
while os[("clock")]()-D<5 do task[("wait")](.1)
if H(E,70)then break
end
if X[("Parent")]~=f and os[("clock")]()-D>2 then break
end
if not M and os[("clock")]()-D>2.2 then M=true
local f=F:FindFirstChild(("Quest_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
local I=c and c:FindFirstChild(("MageRiftSummon"))
if I then I:FireServer()
end
end
end
if H(E,70)then g(("Rift placed: stay in the circle"))p(true)
else g(("Rift did not open (see game message)"))
end
local s=I[("weaponSerial")]
if s and b then
local c=false
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Tool"))and I:GetAttribute(("InventorySerial"))==s then c=true
end
end
if not c then b:FireServer(s)
end
end
end)
if not f then g(("Summon error: ")..tostring(c))
end I[("busy")]=false
end)
end
local
function u()
local f=l[("Character")]
local c=f and f:FindFirstChild(("HumanoidRootPart"))
if not C[("VXEnabled")]or not c then S[("Active")],I[("airborne")]=false,false I[("lastLabel")],I[("noBossAt")],I[("riftWaitAt")]=nil,nil,nil I[("stillSince")],I[("flyAt")]=nil,nil
return
end
local E=f:FindFirstChildOfClass(("Tool"))
if E and(not a(E)and E:GetAttribute(("WeaponId"))~=nil)then
local f=E:GetAttribute(("InventorySerial"))
if type(f)==("string")then I[("weaponSerial")]=f
end
end
local F=X()
local b=D(F)
if F and b then I[("noBossAt")],I[("riftWaitAt")]=nil,nil I[("stillSince")],I[("flyAt")]=nil,nil p(true)M(F,b)
local f=S[("Starfall")]()
if f then I[("airborne")]=false
end S[("Active")]=true
if f then Y(S[("sf")][("retreat")]and ("Starfall: flying to the safe zone")or ("Starfall: hitting Vex to break the channel"))
elseif I[("airborne")]then Y(("Vex is flying: waiting"))
else Y(("Vex is on the ground: attacking"))
end
return
end S[("Active")],I[("airborne")]=false,false
local d=os[("clock")]()I[("noBossAt")]=I[("noBossAt")]or d
if not C[("VXAutoRift")]then Y(("Waiting for Archmage Vex"))
return
end
if I[("busy")]or d-I[("noBossAt")]<5 then
return
end
if R(c)then Y(("Waiting for Archmage Vex"))
return
end
local o=H(c,70)
if o then I[("riftWaitAt")]=I[("riftWaitAt")]or d
if d-I[("riftWaitAt")]<45 then p(true)Y(("Rift (")..(o..("): waiting")))
return
end
else I[("riftWaitAt")]=nil
end
if d-I[("lastSummon")]<8 then
return
end h()
end task[("spawn")](
function()
while task[("wait")](.1)do pcall(u)
end
end)
local
function J(c)C[("VXEnabled")]=c s()I[("lastLabel")],I[("airborne")],I[("noBossAt")]=nil,false,nil
if c then
if not C[("AutoAttackEnabled")]then L(true)j(("AutoAttackEnabled"),true)
end
else S[("Active")]=false fd()
end f:Notify({[("Title")]=("Archmage Vex");
[("Content")]=c and ("Activated (works while Vex is alive)")or ("Deactivated");
[("Duration")]=2})
end
function Z.Vex(f)J(f)j(("VXEnabled"),f)
end
return{[("applyVex")]=J;
[("vxClampH")]=c}
end))()cd=c[("applyVex")]Id=c[("vxClampH")]
end
local Ed do
local c=((
function()
local c={[("root")]=nil,[("boss")]=nil,[("lastDir")]=nil;
[("lastLabel")]=nil,[("labelAt")]=0,[("noBossAt")]=nil}
local
function I(f)
local I=os[("clock")]()
if f==c[("lastLabel")]or I-c[("labelAt")]<.5 then
return
end c[("lastLabel")],c[("labelAt")]=f,I
local E=t[("CPStatus")]
if E then pcall(
function()E:SetDesc(f)
end)
end
end
local
function E(f)
if typeof(f)~=("Instance")or not f:IsA(("Model"))or f[("Parent")]==nil then
return false
end
if f:GetAttribute(("CharacterId"))~=("PirateCaptain")then
return false
end
local c=f:GetAttribute(("_DuelOwner"))
return type(c)~=("number")or c==l[("UserId")]
end
local
function Y(f)
local c=f:FindFirstChildOfClass(("Humanoid"))
if c then
return c[("Health")]>0
end
return((tonumber(f:GetAttribute(("Health")))or 1))>0 and not f:GetAttribute(("_Dying"))
end
local
function F()
local f=c[("boss")]
if f and(E(f)and Y(f))then
return f
end c[("boss")]=nil
local I=workspace:FindFirstChild(("Knight_Live"))
if I then
for f,I in ipairs(I:GetChildren())do
if E(I)and Y(I)then c[("boss")]=I
return I
end
end
end
return nil
end
local
function b()v[("Active")]=false
if m[("flyByFarm")]and not((C[("DFEnabled")]or C[("VXEnabled")]or C[("DKEnabled")]or C[("BSEnabled")]or C[("CPEnabled")]))then m[("flyByFarm")]=false
if C[("FlyEnabled")]then G(false)j(("FlyEnabled"),false)
end
end
end
function v.Step(f,I)
local E=c[("root")]
if not E or not E[("Parent")]then
return nil
end I=math[("clamp")](tonumber(C[("CPSpeed")])or 20,5,30)
local Y,F=f[("Position")],E[("Position")]
local b=F[("Y")]+math[("clamp")](tonumber(C[("CPHeight")])or 8,0,10)
local l=Vector3[("new")](F[("X")]-Y[("X")],0,F[("Z")]-Y[("Z")])
local o=l[("Magnitude")]
local V=c[("lastDir")]
if o>1.5 then V=l[("Unit")]
end
if not V then
local f=d[("CFrame")][("LookVector")]
local c=Vector3[("new")](f[("X")],0,f[("Z")])V=c[("Magnitude")]>.01 and c[("Unit")]or Vector3[("new")](0,0,-1)
end c[("lastDir")]=V
local X=nil
if C[("CPProne")]then X=CFrame[("lookAt")](Y,Y+V)*CFrame[("Angles")](-math[("pi")]/2,0,0)
elseif C[("CPFace")]then X=CFrame[("lookAt")](Y,Y+V)
end
local D=0 pcall(
function()D=math[("clamp")](E[("AssemblyLinearVelocity")][("Y")],-30,30)
end)
local M=math[("clamp")](((b-Y[("Y")]))*6+D*.8,-I,I)
local p=Vector3[("zero")]
if o>1.6 then p=l[("Unit")]*math[("min")](I,((o-1.5))*8)
end
local s=p+Vector3[("new")](0,M,0)
if s[("Magnitude")]>I then s=s[("Unit")]*I
end
return s,X
end
local
function o()
local f=l[("Character")]
local E=f and f:FindFirstChild(("HumanoidRootPart"))
if not C[("CPEnabled")]or not E then v[("Active")],c[("root")],c[("noBossAt")]=false,nil,nil
return
end
local Y=F()
local d=Y and((Y:FindFirstChild(("HumanoidRootPart"))or Y[("PrimaryPart")]))
if Y and d then c[("root")],c[("noBossAt")]=d,nil U()v[("Active")]=true
local f,F=tonumber(Y:GetAttribute(("Health")))or 0,tonumber(Y:GetAttribute(("MaxHealth")))or 0
local b=Y:FindFirstChildOfClass(("Humanoid"))
if b and b[("MaxHealth")]>0 then f,F=b[("Health")],b[("MaxHealth")]
end
local l=F>0 and math[("floor")]((f/F)*100+.5)or 0
local o=(Vector3[("new")](d[("Position")][("X")]-E[("Position")][("X")],0,d[("Position")][("Z")]-E[("Position")][("Z")]))[("Magnitude")]I(("Fighting Captain Blackpowder | %d m | HP %d%%"):format(math[("floor")](o+.5),l))
return
end v[("Active")],c[("root")]=false,nil
local o=os[("clock")]()c[("noBossAt")]=c[("noBossAt")]or o
if o-c[("noBossAt")]>3 then b()
end I(("Waiting for Captain Blackpowder (start the fight yourself)"))
end task[("spawn")](
function()
while task[("wait")](.1)do pcall(o)
end
end)
local
function V(E)C[("CPEnabled")]=E s()c[("boss")],c[("root")],c[("lastLabel")],c[("noBossAt")]=nil,nil,nil,nil
if E then
if not C[("AutoAttackEnabled")]then L(true)j(("AutoAttackEnabled"),true)
end I(("Waiting for Captain Blackpowder (start the fight yourself)"))
else b()I(("Disabled"))
end f:Notify({[("Title")]=("Captain Blackpowder");
[("Content")]=E and ("Activated (works while the boss is alive)")or ("Deactivated"),[("Duration")]=2})
end
function Z.Captain(f)V(f)j(("CPEnabled"),f)
end
return{[("applyCaptain")]=V}
end))()Ed=c[("applyCaptain")]
end do
local f=((
function()
local f={[("run")]=false;
[("step")]=0;
[("last")]=0;
[("cache")]={}}
local
function c(c)
local I=c and c:GetAttribute(("WeaponId"))
if type(I)~=("string")then
return nil
end
local E=f[("cache")][I]
if E~=nil then
return E or nil
end
local Y,F=pcall(
function()
local f=game:GetService(("ReplicatedStorage"))
local E=((f:WaitForChild(("Weapon_Engine"),3)):WaitForChild(("Modules"),3)):WaitForChild(("WeaponConfig"),3)
return(require(E))[("Resolve")](I,{c,c:FindFirstChild(("Anim"))},true)
end)E=((Y and type(F)==("table")))and F or false f[("cache")][I]=E
return E or nil
end
local
function I(f)
return((tonumber(f[("DefaultAnimLen")])or.8))/((tonumber(f[("SwingSpeed")])or 1))
end
local
function E(f,c)
local E=I(f)
if c~=1 then
local c=f[("Timing")]and(f[("Timing")][("ComboCancel")]and f[("Timing")][("ComboCancel")][1])
return(((tonumber(c)or.55))*E)*.75
end
return E*.7
end
local
function Y()
if not P(tonumber(C[("AutoAttackRadius")])or 15)then f[("step")]=0
return
end
local Y=os[("clock")]()
local F=l[("Character")]
local b=F and F:FindFirstChildOfClass(("Tool"))
local d=(C[("AutoAttackSync")]~=false)and c(b)or nil
if not d or d[("AttackMode")]==("Projectile")or d[("Type")]==("Pickaxe")then f[("step")]=0
if Y-f[("last")]>=.1 then f[("last")]=Y o:FireServer(1)
end
return
end
local V=(d[("Combo")]and tonumber(d[("Combo")][("Count")]))or 1
if V<1 then V=1
end
local X=math[("clamp")](tonumber(C[("AutoAttackSyncSpeed")])or 1,.1,1)
if Y-f[("last")]>(I(d)*1.5)/X then f[("step")]=0
end
local D=f[("step")]+1
if D>V then D=1
end
if Y-f[("last")]>=E(d,D)/X+.03 then f[("last")]=Y f[("step")]=D o:FireServer(D)
end
end task[("spawn")](
function()
while task[("wait")](.03)do
if f[("run")]and C[("AutoAttackEnabled")]then pcall(Y)
end
end
end)
function Z.AtkInit(c)f[("run")]=c~=false;
(getgenv())[("kw_atk_on")]=f[("run")]
end
return{}
end))()
end do
local f=((
function()do
local f={[("run")]=false,[("manual")]=false;
[("busy")]=false;
[("remoteOk")]=nil;
[("reply")]=nil;
[("cool")]=0;
[("warnAt")]={};
[("guiAt")]=0;
[("guiData")]=nil;
[("skip")]={},[("mirror")]={}}
local c={("Weapons");
("Armors")}
local
function I(c,I)
local E=os[("clock")]()
if f[("warnAt")][c]and E-f[("warnAt")][c]<60 then
return
end f[("warnAt")][c]=E
return
end
local
function E(f)
local c,I=pcall(
function()
local c=F:FindFirstChild(("Inventory_Engine"))
local I=c and c:FindFirstChild(("Modules"))
local E=I and I:FindFirstChild(f)
return E and require(E)
end)
return c and I or nil
end
local
function Y()
local f=getgenv()
local c=f[("kw_pdr")]
if type(c)==("table")then
local I=rawget(c,("Data"))
if type(I)==("table")and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table"))then
return I
end f[("kw_pdr")]=nil
end
local I=f[("kw_pdc")]
if type(I)==("table")and(os[("clock")]()-((f[("kw_pdcAt")]or 0))<20 and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table")))then
return I
end f[("kw_pdc")]=nil
if type(getgc)~=("function")or f[("kw_pdBusy")]or os[("clock")]()-((f[("kw_pdAt")]or-100))<15 then
return nil
end f[("kw_pdBusy")]=true f[("kw_pdAt")]=os[("clock")]()
local E,Y=nil,-1 pcall(
function()
local c=getgc(true)
for I=1,#c,1 do
local F=c[I]
if type(F)==("table")then
local c=rawget(F,("Data"))
if type(c)==("table")and(type(rawget(c,("Inventory")))==("table")and(type(rawget(c,("Hotbar")))==("table")and((rawget(F,("changed_listeners"))~=nil or rawget(F,("write_lib"))~=nil or rawget(F,("Token"))~=nil))))then f[("kw_pdr")]=F E,Y=nil,-1 break
end
local I=rawget(F,("Inventory"))
if type(I)==("table")and type(rawget(F,("Hotbar")))==("table")then
local f=0
for c,I in pairs(I)do
if type(I)==("table")then
for c in pairs(I)do f=f+1
end
end
end
if f>Y then E,Y=F,f
end
end
end
if I%4000==0 then task[("wait")]()
end
end
end)f[("kw_pdBusy")]=nil
if f[("kw_pdr")]and type(rawget(f[("kw_pdr")],("Data")))==("table")then
return rawget(f[("kw_pdr")],("Data"))
end
if E then f[("kw_pdc")],f[("kw_pdcAt")]=E,os[("clock")]()
end
return E
end
local
function b()
local c=os[("clock")]()
if f[("guiData")]and c-f[("guiAt")]<5 then
return f[("guiData")]
end
local I=l:FindFirstChildOfClass(("PlayerGui"))
if not I then
return nil
end
local E={("InventorySerial");
("Serial"),("ItemSerial");
("SerialId")}
local Y={("ItemId");
("Id"),("ItemID"),("WeaponId")}
local F={[("Helmet")]=true,[("ChestPlate")]=true,[("Leggings")]=true,[("Boots")]=true}
local b={}
local d=l[("Character")]
if d then
for f,c in ipairs(d:GetChildren())do
if c:IsA(("Tool"))then
local f=c:GetAttribute(("InventorySerial"))
if type(f)==("string")then b[f]=true
end
end
end
end
local o,V,X={},{},0
for f,c in ipairs(I:GetDescendants())do
if f%500==0 then task[("wait")]()
end
if c:IsA(("GuiObject"))then
local f=c:GetAttributes()
if next(f)then
local I,l
for c,E in ipairs(E)do
if type(f[E])==("string")and f[E]~=("")then I=f[E]break
end
end
for c,I in ipairs(Y)do
if type(f[I])==("string")and f[I]~=("")then l=f[I]break
end
end
local d=c:FindFirstChild(("Favorited"),true)
local D=d and(d:IsA(("GuiObject"))and d[("Visible")])
if I and(l and(not b[I]and(not D and(f[("Locked")]~=true and(f[("Favorited")]~=true and(f[("Equipped")]~=true and not c:FindFirstAncestor(("Hotbar"))))))))then
local f=l:match(("(%S+)$"))
if f and F[f]then V[I]={[("Id")]=l}
else o[I]={[("Id")]=l}
end X=X+1
end
end
end
end
if X==0 then
return nil
end
local D={[("Inventory")]={[("Weapons")]=o,[("Armors")]=V},[("Hotbar")]={};
[("Equipped")]={}}f[("guiData")],f[("guiAt")]=D,c
return D
end
function f.hunt()
local f=getgenv()
local c=f[("kw_pdr")]
if type(c)==("table")and type(rawget(c,("Data")))==("table")then
return rawget(c,("Data"))
end
local I=f[("kw_pdc")]
if type(I)==("table")and(os[("clock")]()-((f[("kw_pdcAt")]or 0))<20 and(type(rawget(I,("Inventory")))==("table")and type(rawget(I,("Hotbar")))==("table")))then
return I
end
local E=(type(debug)==("table")and debug[("getupvalues")])or getupvalues
if type(getconnections)~=("function")or type(E)~=("function")then
return nil
end
if f[("kw_huntBusy")]or os[("clock")]()-((f[("kw_huntAt")]or-100))<20 then
return nil
end f[("kw_huntBusy")]=true f[("kw_huntAt")]=os[("clock")]()
local Y,b,l,d={},{},nil,0 pcall(
function()
for f,c in ipairs(F:GetDescendants())do
local I
if c:IsA(("RemoteEvent"))then I=c[("OnClientEvent")]
elseif c:IsA(("BindableEvent"))then I=c[("Event")]
end
if I then
local f,c=pcall(getconnections,I)
if f and type(c)==("table")then
for f,c in ipairs(c)do
if c[("Function")]then b[#b+1]={c[("Function")];
0}
end
end
end
end
end
while#b>0 and(not l and d<6000)do
local f=table[("remove")](b)
local c,I=f[1],f[2]
local F=type(c)
if((F==("table")or F==("function")))and(not Y[c]and I<=4)then Y[c]=true d=d+1
if d%300==0 then task[("wait")]()
end
if F==("function")then
if not((type(iscclosure)==("function")and iscclosure(c)))then
local f,Y=pcall(E,c)
if f and type(Y)==("table")then
for f,c in pairs(Y)do b[#b+1]={c,I+1}
end
end
end
else
local f=rawget(c,("Data"))
if type(rawget(c,("Inventory")))==("table")and type(rawget(c,("Hotbar")))==("table")then l=c
elseif type(f)==("table")and(type(rawget(f,("Inventory")))==("table")and type(rawget(f,("Hotbar")))==("table"))then l=f
else
local f=0
for c,E in pairs(c)do f=f+1
if f>60 then break
end b[#b+1]={E;
I+1}
end
end
end
end
end
end)f[("kw_huntBusy")]=nil
if l then f[("kw_pdc")],f[("kw_pdcAt")]=l,os[("clock")]()
end
return l
end
local
function d()
if not f[("pd")]and((f[("pdTries")]or 0))<4 then
local c,I=pcall(
function()
local f=(game:GetService(("StarterPlayer"))):FindFirstChild(("StarterPlayerScripts"))
local c=f and f:FindFirstChild(("Data_Client"))
local I=c and c:FindFirstChild(("PlayerData"))
return I and require(I)
end)
if c and I then f[("pd")]=I
else f[("pdTries")]=((f[("pdTries")]or 0))+1
end
end
if f[("pd")]then
local c,I=pcall(
function()
return f[("pd")]:Get()
end)
local E=c and(type(I)==("table")and I[("Data")])or nil
if type(E)==("table")then f[("src")]=("PlayerData")
return E
end
end
local c=Y()
if c then f[("src")]=(getgenv())[("kw_pdr")]and ("replica (getgc)")or ("snapshot (getgc)")
return c
end
local I,E=pcall(f[("hunt")])
if I and E then f[("src")]=("upvalues")
return E
end
local F,l=pcall(b)
if F and l then f[("src")]=("GUI (inventory open)")
return l
end f[("src")]=("none")
return nil
end
local
function o(f)
local c=E(("InvLimits"))
if not c then
return nil
end
local I,Y=pcall(
function()
return c[("GetCap")](f)-c[("CountSlots")](f)
end)
return I and Y or nil
end
local
function V(I,Y)Y=Y or{}
local F,b=E(("ItemRegistry")),E(("SellValue"))
local d={}
if type(C[("AutoSellItems")])==("table")then
for f,c in pairs(C[("AutoSellItems")])do d[tostring(c)]=true
end
end
local o={}
if type(I[("Hotbar")])==("table")then
for f,c in pairs(I[("Hotbar")])do o[c]=true
end
end
if type(I[("Equipped")])==("table")then
for f,c in pairs(I[("Equipped")])do o[c]=true
end
end pcall(
function()
for f,c in ipairs({l[("Character")];
l:FindFirstChildOfClass(("Backpack"))})do
if c then
for f,c in ipairs(c:GetChildren())do
local I=c:IsA(("Tool"))and c:GetAttribute(("InventorySerial"))
if I then o[I]=true
end
end
end
end
end)Y[("reg")],Y[("sv")]=F~=nil,b~=nil
local V,X={},0
local D=type(I[("Inventory")])==("table")and I[("Inventory")]or{}
local
function M(f)Y[f]=((Y[f]or 0))+1
end
for c,I in ipairs(c)do
local E=D[I]
if type(E)==("table")then
for c,E in pairs(E)do M(("total"))
local l=type(E)==("table")and((E[("Locked")]or E[("Favorited")]or E[("Favorite")]or E[("favorited")]or E[("Starred")]or E[("starred")]or E[("Equipped")]or E[("Held")]))
local D=type(E)==("table")and(E[("Serial")]~=nil and tostring(E[("Serial")]))or nil
if type(E)~=("table")then M(("bad"))
elseif not d[tostring(E[("Id")])]then M(("notPicked"))Y[("sample")]=Y[("sample")]or{}
if#Y[("sample")]<12 and not Y[("sampleSeen")]then Y[("sampleSeen")]={}
end
if#Y[("sample")]<12 and not Y[("sampleSeen")][tostring(E[("Id")])]then Y[("sampleSeen")][tostring(E[("Id")])]=true Y[("sample")][#Y[("sample")]+1]=tostring(E[("Id")])
end
elseif l then M(("marked"))
elseif o[c]or(D and o[D])then M(("inHands"))
elseif f[("skip")][c]or(D and f[("skip")][D])then M(("skipped"))
else
local f=F and F[E[("Id")]]or(not F and{[("Kind")]=(I==("Weapons"))and ("Weapon")or ("Armor"),[("Stackable")]=false})or nil
if not f then M(("noDef"))
elseif E[("Source")]==("Starter")and f[("Kind")]==("Weapon")then M(("starter"))
else
local I=1
if b then
local f,c=pcall(b[("For")],E)I=f and tonumber(c)or 0
end
if I>0 then V[c]=f[("Stackable")]and((tonumber(E[("Count")])or 1))or 1 X=X+1
else M(("noWorth"))
end
end
end
end
end
end
for c,I in pairs(f[("mirror")])do
if V[c]==nil and(d[tostring(I[("Id")])]and(not o[c]and not f[("skip")][c]))then V[c]=1 X=X+1 M(("fromPickups"))
end
end
return V,X
end
local
function X()
local f=F:FindFirstChild(("Inventory_Engine"))
local c=f and f:FindFirstChild(("Remotes"))
local I=c and c:FindFirstChild(("SellRequest"))
if I then
return I
end
local E,Y=pcall(
function()
return F:FindFirstChild(("SellRequest"),true)
end)
return E and Y or nil
end
local
function D(c)
if type(c)==("table")and(type(c[("id")])==("string")and type(c[("serial")])==("string"))then f[("mirror")][c[("serial")]]={[("Id")]=c[("id")],[("at")]=os[("clock")]()}
end
end
local
function M()
if not f[("hooked")]then f[("hooked")]=true task[("spawn")](
function()
local f,c=pcall(
function()
local f=F:WaitForChild(("UI_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),30)
return c and c:WaitForChild(("NewItemPickup"),30)
end)
if f and c then c[("OnClientEvent")]:Connect(
function(f)
if type(f)~=("table")then
return
end
if f[("id")]~=nil then D(f)
else
for f,c in pairs(f)do D(c)
end
end
end)
end
end)
end
if f[("conn")]then
return
end
local c=X()
if c then f[("conn")]=c[("OnClientEvent")]:Connect(
function(c,I,E)f[("reply")]={[("ok")]=c==true,[("why")]=E}
local Y=c
end)
end
end
local
function p(c)
local I=X()
if not I then f[("err")]=("SellRequest remote not found")
return false
end M()
local E,Y,F={},0,false
local
function b()
if Y==0 then
return true
end f[("reply")]=nil f[("sentAt")],f[("sentN")]=os[("clock")](),Y I:FireServer(E)E,Y={},0
local c=os[("clock")]()
while not f[("reply")]and os[("clock")]()-c<3 do task[("wait")](.05)
end
if f[("reply")]==nil then
return true
end
return f[("reply")][("ok")]==true
end
for f,c in pairs(c)do E[f]=c Y=Y+1
if Y>=40 then
if not b()then
return false
end F=true task[("wait")](.3)
end
end
if Y>0 then
if not b()then
return false
end F=true
end
return F
end
local
function s(c)
for I=1,25,1 do
if next(c)==nil then
return false
end
if p(c)then
for c in pairs(c)do f[("mirror")][c]=nil
end
return true
end
local E=f[("reply")]and f[("reply")][("why")]
local Y=type(E)==("string")and E:match(("([^%-]+)$"))
if not Y or c[Y]==nil then
return false
end f[("skip")][Y]=true c[Y]=nil f[("guiData")]=nil
end
return false
end
local a=("Inventory not readable on this executor: open the Inventory menu once and wait 2 s, then try again")
local
function t()
local c=d()or(next(f[("mirror")])~=nil and{}or nil)
if not c then I(("nodata"),a)
return
end
local E,Y=V(c)
if Y==0 then I(("none"),("Nothing to sell: pick items in the rarity lists"))
return
end
if s(E)then f[("remoteOk")]=true f[("cool")]=os[("clock")]()+6 f[("guiData")]=nil I(("sold"),("Sold ")..(Y..(" item(s)")))
return
end
local F=f[("reply")]and f[("reply")][("why")]or ("no reply")I(("refused"),("Server refused the sale (")..(tostring(F)..("). Retry in 20 s")))f[("cool")]=os[("clock")]()+20 f[("guiData")]=nil
end
local
function j()
if f[("busy")]then
return
end f[("busy")]=true task[("spawn")](
function()f[("tryAt")]=os[("clock")]()
local c,I=pcall(t)
if not c then f[("err")]=tostring(I)
end f[("busy")],f[("manual")]=false,false
end)
end task[("spawn")](
function()
local c=os[("clock")]()
while task[("wait")](1.5)do f[("tickAt")]=os[("clock")]()
if os[("clock")]()-c>300 then c=os[("clock")]()f[("skip")]={}
end
if f[("run")]and(not f[("busy")]and os[("clock")]()>=f[("cool")])then
local c,E=pcall(
function()
if l:GetAttribute(("HDRun"))~=nil or l:GetAttribute(("DungeonRun"))~=nil or l:GetAttribute(("DraculaCastleRun"))~=nil then
return
end
if not l[("Character")]then
return
end
local c=d()or(next(f[("mirror")])~=nil and{}or nil)
if not c then I(("nodata"),a)
return
end
local E,Y=V(c)
local F=o(c)
local b=tonumber(C[("AutoSellMin")])or 5
local X=tonumber(C[("AutoSellFree")])or 3
if Y>0 and((Y>=b or(F and F<=X)))then j()
end
end)
if not c then f[("err")]=tostring(E)
end
end
end
end)
function Z.SellInit(c)f[("run")]=c~=false
if f[("run")]then f[("remoteOk")],f[("cool")],f[("skip")]=nil,0,{}M()
end
end
function Z.SellNow()
if f[("busy")]then
return
end f[("manual")],f[("cool")]=true,0 M()j()
end
end
return{}
end))()
end
local Yd,Fd do
local c=((
function()
local
function c(f)
return math[("clamp")](tonumber(f)or 0,-10,20)
end
local I={}I[("KEY_OPEN")]=3.65 I[("SCAN")]=700 I[("HEIGHT")]={[("dog")]=("DKHeightDog"),[("spider")]=("DKHeightSpider");
[("hound")]=("DKHeightHound"),[("boss")]=("DKHeightBoss")}I[("TITLE")]={[("dog")]=("Shadow Dog"),[("spider")]=("Jumping Spider"),[("hound")]=("Hellhound");
[("boss")]=("Voodoo Doll")}
local E={[("goal")]=nil;
[("goalY")]=nil,[("face")]=nil,[("targetY")]=nil;
[("stop")]=0;
[("lastDir")]=nil,[("lastLabel")]=nil,[("lastLabelAt")]=0,[("lock")]=nil;
[("openAt")]=nil,[("reachedAt")]=nil,[("wayOut")]=false,[("wall")]=nil,[("wallScanAt")]=0}
local
function Y(f)
local c=os[("clock")]()
if f~=E[("lastLabel")]and c-E[("lastLabelAt")]>1.5 then E[("lastLabel")],E[("lastLabelAt")]=f,c
end
end
local
function o()E[("lock")],E[("openAt")],E[("reachedAt")]=nil,nil,nil E[("wayOut")],E[("wall")]=false,nil O()
end
local
function V()
return l:GetAttribute(("DungeonRun"))~=nil and(l:GetAttribute(("HDRun"))==nil and l:GetAttribute(("DraculaCastleRun"))==nil)
end
local
function X(f)
local c=((tostring(f:GetAttribute(("Animal"))or (""))..((" ")..f[("Name")]))):lower()
if c:find(("effigy"),1,true)then
return ("effigy")
end
if c:find(("voodoo"),1,true)then
return ("boss")
end
if c:find(("shadow"),1,true)then
return ("dog")
end
if c:find(("jumping"),1,true)then
return ("spider")
end
if c:find(("hellhound"),1,true)or c:find(("hell hound"),1,true)then
return ("hound")
end
return nil
end
local
function D(f)
local c,E,Y={},{},{}
local
function F(F)
if Y[F]then
return
end Y[F]=true
if not((F:IsA(("Model"))and F[("Parent")]))then
return
end
if((tonumber(F:GetAttribute(("Health")))or 0))<=0 or F:GetAttribute(("_Dying"))then
return
end
local b=X(F)
if not b then
return
end
local l=(F:GetPivot())[("Position")]
if(Vector3[("new")](l[("X")]-f[("X")],0,l[("Z")]-f[("Z")]))[("Magnitude")]>I[("SCAN")]then
return
end
if b==("effigy")then table[("insert")](E,{[("m")]=F,[("p")]=l})
else table[("insert")](c,{[("m")]=F,[("kind")]=b;
[("p")]=l})
end
end
local l=workspace:FindFirstChild(("Animal_Live"))
local d=l and l:FindFirstChild(("Aggressors"))
if d then
for f,c in ipairs(d:GetChildren())do F(c)
end
end
for f,c in ipairs(b:GetTagged(("Mob")))do F(c)
end
return c,E
end
local
function M(f,c)
local I=tonumber(f:GetAttribute(("_GroundY")))
if I then
return I
end
local E=RaycastParams[("new")]()E[("FilterType")]=Enum[("RaycastFilterType")][("Exclude")]
local Y={f}
if l[("Character")]then table[("insert")](Y,l[("Character")])
end
local F=workspace:FindFirstChild(("Animal_Live"))
if F then table[("insert")](Y,F)
end E[("FilterDescendantsInstances")]=Y
local b=workspace:Raycast(c+Vector3[("new")](0,2,0),Vector3[("new")](0,-300,0),E)
return b and b[("Position")][("Y")]or c[("Y")]
end
local
function p(f)
local c=f:GetAttribute(("Owner"))
if c==nil then
return true
end
local I=tostring(c)
return I==l[("Name")]or I==l[("DisplayName")]or I==tostring(l[("UserId")])
end
local
function a(f,c)
local I=l[("Character")]
if I then
for f,c in ipairs(b:GetTagged(("CobraAttackVisual")))do
if c:IsA(("BasePart"))and(c[("Parent")]and c:GetAttribute(("CobraVFXKind"))==("VoodooEffigy"))then
local f=c:FindFirstChild(("Target"))
if f and(f:IsA(("ObjectValue"))and f[("Value")]==I)then
local f=c:FindFirstChild(("Effigy"))
local I=f and(f:IsA(("ObjectValue"))and f[("Value")])or nil
if I and I[("Parent")]then
local f=tonumber(I:GetAttribute(("_HitsLeft")))or tonumber(c:GetAttribute(("Hits")))or 1
if f>0 then
return(I:GetPivot())[("Position")]
end
else
return c[("Position")]
end
end
end
end
end
for f,I in ipairs(f)do
if p(I[("m")])then
local f=tonumber(I[("m")]:GetAttribute(("_HitsLeft")))
if((f==nil or f>0))and((I[("p")]-c))[("Magnitude")]<=150 then
return I[("p")]
end
end
end
return nil
end
local
function t(f)
local c=E[("wall")]
if not((c and c[("Parent")]))then c=nil
if os[("clock")]()-E[("wallScanAt")]>2 then E[("wallScanAt")]=os[("clock")]()c=workspace:FindFirstChild(("ExitWall"),true)E[("wall")]=c
end
end
if not c then
return nil
end
local I
if c:IsA(("BasePart"))then I=c[("Position")]
elseif c:IsA(("Model"))then I=(c:GetPivot())[("Position")]
end
if I and((I-f))[("Magnitude")]<=800 then
return I
end
return nil
end
local
function P()
local f=l[("Character")]
local F=f and f:FindFirstChild(("HumanoidRootPart"))
if not C[("DKEnabled")]or not F or not V()then w[("Active")]=false E[("lastLabel")]=nil
return
end w[("Active")]=true E[("goal")],E[("goalY")],E[("face")],E[("targetY")],E[("stop")]=nil,nil,nil,nil,0
local b=F[("Position")]
local d,o=D(b)
if C[("DKEffigy")]then
local f=a(o,b)
if f then O()E[("goal")]=Vector3[("new")](f[("X")],0,f[("Z")])E[("face")]=f E[("targetY")]=f[("Y")]+c(C[("DKHeightEffigy")])Y(("Voodoo Effigy: breaking it"))
return
end
end
local X,p,s=nil,nil,math[("huge")]
for f,c in ipairs(d)do
local I=(Vector3[("new")](c[("p")][("X")]-b[("X")],0,c[("p")][("Z")]-b[("Z")]))[("Magnitude")]
if c[("kind")]==("boss")then p=c
end
if I<s then X,s=c,I
end
end X=p or X
if X then O()
local f=c(C[I[("HEIGHT")][X[("kind")]]])
local F=C[("DKRelTarget")]and X[("p")][("Y")]or M(X[("m")],X[("p")])E[("targetY")]=F+f E[("goal")]=Vector3[("new")](X[("p")][("X")],0,X[("p")][("Z")])E[("face")]=X[("p")]Y(("%s: height %d"):format(I[("TITLE")][X[("kind")]],f))
return
end
local Z=u()
if type(Z)==("table")then E[("goal")]=Vector3[("new")](Z[("pos")][("X")],0,Z[("pos")][("Z")])E[("goalY")]=Z[("pos")][("Y")]+2 E[("stop")]=1 J(Z)Y(("Collecting drops"))
return
elseif Z==("wait")then E[("goalY")]=b[("Y")]
return
end
if E[("wayOut")]and C[("DKAutoRepeat")]then E[("goalY")]=b[("Y")]
return
end
if E[("wayOut")]then
local f=t(b)
if f then E[("goal")]=Vector3[("new")](f[("X")],0,f[("Z")])E[("goalY")]=f[("Y")]E[("stop")]=1 Y(("Flying to the exit wall"))
return
end
end
if C[("DKAutoAdvance")]and(E[("lock")]and(E[("openAt")]and os[("clock")]()>=E[("openAt")]))then
local f=E[("lock")]
local c=(Vector3[("new")](f[("X")]-b[("X")],0,f[("Z")]-b[("Z")]))[("Magnitude")]
if not E[("reachedAt")]and c<6 then E[("reachedAt")]=os[("clock")]()
end
if E[("reachedAt")]then
local c=30+12*math[("min")](os[("clock")]()-E[("reachedAt")],6)E[("goal")]=Vector3[("new")](f[("X")]+c,0,f[("Z")])
else E[("goal")]=Vector3[("new")](f[("X")]-4,0,f[("Z")])
end E[("goalY")]=f[("Y")]E[("stop")]=1 Y(("Room cleared: flying to the next room"))
return
end E[("goalY")]=b[("Y")]
end
function w.Step(f,c)c=math[("clamp")](tonumber(C[("DKSpeed")])or 35,5,40)
local I=f[("Position")]
local Y=E[("goalY")]or E[("targetY")]
if not Y then
return nil
end
local F=math[("clamp")](((Y-I[("Y")]))*6,-c,c)
local b=Vector3[("zero")]
if E[("goal")]then
local f=Vector3[("new")](E[("goal")][("X")]-I[("X")],0,E[("goal")][("Z")]-I[("Z")])
local Y=f[("Magnitude")]
if Y>E[("stop")]+.1 then b=f[("Unit")]*math[("min")](c,((Y-E[("stop")]))*8)
end
end
local l=E[("lastDir")]
if E[("face")]then
local f=Vector3[("new")](E[("face")][("X")]-I[("X")],0,E[("face")][("Z")]-I[("Z")])
if f[("Magnitude")]>1.5 then l=f[("Unit")]
end
elseif b[("Magnitude")]>1 then l=b[("Unit")]
end
if not l then
local f=d[("CFrame")][("LookVector")]
local c=Vector3[("new")](f[("X")],0,f[("Z")])l=c[("Magnitude")]>.01 and c[("Unit")]or Vector3[("new")](0,0,-1)
end E[("lastDir")]=l
local o=nil
if E[("face")]and C[("DKProne")]then o=CFrame[("lookAt")](I,I+l)*CFrame[("Angles")](-math[("pi")]/2,0,0)
elseif E[("face")]and C[("DKFace")]then o=CFrame[("lookAt")](I,I+l)
end
local V=b+Vector3[("new")](0,F,0)
if V[("Magnitude")]>c then V=V[("Unit")]*c
end
return V,o
end task[("spawn")](
function()
while task[("wait")](.1)do pcall(P)
if w[("Active")]then pcall(U)
end
end
end)
local
function y(c)C[("DKEnabled")]=c s()E[("lastLabel")]=nil
if c then U()
if not C[("AutoAttackEnabled")]then L(true)j(("AutoAttackEnabled"),true)
end
else w[("Active")]=false K[("farmNoclip")](("DK"),false)fd()
end f:Notify({[("Title")]=("Dark Dungeon"),[("Content")]=c and ("Activated (works inside the Dark Dungeon)")or ("Deactivated");
[("Duration")]=2})
end
function Z.DarkFarm(f)y(f)j(("DKEnabled"),f)
end task[("spawn")](
function()
while task[("wait")](.2)do
local f=C[("DKEnabled")]and(C[("DKNoclip")]and w[("Active")])pcall(K[("farmNoclip")],("DK"),f and true or false)
end
end)task[("spawn")](
function()
local f=F:WaitForChild(("Dungeon_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local Y=c and c:WaitForChild(("Scene"),10)
if not Y then
return
end Y[("OnClientEvent")]:Connect(
function(f,c)c=type(c)==("table")and c or{}
if f==("arrive")or f==("left")or f==("failed")or f==("exit")or f==("descend")then o()
elseif f==("room")then E[("lock")],E[("openAt")],E[("reachedAt")]=nil,nil,nil
elseif f==("unlock")then
if typeof(c[("lock")])==("Vector3")then
local f=workspace:GetServerTimeNow()
local Y=(math[("max")](0,((tonumber(c[("startsAt")])or f))-f)+I[("KEY_OPEN")])+.3 E[("lock")]=c[("lock")]E[("openAt")]=os[("clock")]()+Y E[("reachedAt")]=nil
if c[("final")]then E[("wayOut")]=true
end
end
elseif f==("wayout")then E[("wayOut")]=true
end
end)
end)
return{[("applyDarkFarm")]=y,[("dkClampH")]=c}
end))()Yd=c[("applyDarkFarm")]Fd=c[("dkClampH")]
end do
local f=((
function()do
local f={[("keys")]={},[("pickKey")]=nil;
[("pick")]=nil}
local c={[("Vex (Archmage)")]={("mageboss");
("archmage");
("vex")},[("Captain Blackpowder")]={("piratecaptain");
("blackpowder")};
[("Abyssor (Kraken)")]={("kraken"),("abyssor")};
[("Pumpkin Golem")]={("golem")};
[("Headless Horseman")]={("horseman")};
[("Living Pumpkin")]={("livingpumpkin")};
[("Triple Head Cobra")]={("triplecobra");
("tripleheadcobra")}}
local I={[("MageBoss")]=true,[("PirateCaptain")]=true;
[("Kraken")]=true}
local
function E(f)
if type(f)~=("string")then
return ("")
end
return((f:lower()):gsub(("[%s_%-]"),("")))
end
local
function Y()
local I=C[("CastPick")]
if type(I)~=("table")then
return nil
end
local Y={}
for f,c in pairs(I)do
if c==true then Y[#Y+1]=f
end
end
if#Y==0 then
return nil
end table[("sort")](Y)
local F=table[("concat")](Y,("|"))
if f[("pickKey")]~=F then f[("pickKey")]=F
local I={[("list")]={};
[("other")]=false}
for f,Y in ipairs(Y)do
if Y==("Other enemies")then I[("other")]=true
elseif c[Y]then I[("list")][#I[("list")]+1]={[("keys")]=c[Y],[("sub")]=true}
else I[("list")][#I[("list")]+1]={[("keys")]={E(Y)},[("sub")]=false}
end
end f[("pick")]=I
end
return f[("pick")]
end
local
function F(f,c)
if not c then
return true
end
local Y=E(f:GetAttribute(("Animal")))
local F=f:GetAttribute(("CharacterId"))
local b=E(F)
local l=E(f[("Name")])
for f,c in ipairs(c[("list")])do
for f,I in ipairs(c[("keys")])do
if c[("sub")]then
if Y:find(I,1,true)or b:find(I,1,true)or l:find(I,1,true)then
return true
end
elseif Y==I or b==I or l==I then
return true
end
end
end
if c[("other")]and(Y==("")and not((type(F)==("string")and I[F])))then
return true
end
return false
end Z[("CastFilter")]=
function(f)
return F(f,Y())
end
end
return{}
end))()
end do
local f=((
function()do
local f={[("items")]={},[("folder")]=nil}
local c={{[("tag")]=("MageRift");
[("on")]=("EspVex"),[("col")]=("EspVexCol");
[("dc")]=("36E07A");
[("words")]={("vex"),("archmage"),("mage")}};
{[("tag")]=("KrakenRift");
[("on")]=("EspKraken");
[("col")]=("EspKrakenCol"),[("dc")]=("2F8CFF"),[("words")]={("abyssor"),("kraken")}}}
local
function E(f,c)
local I=F:FindFirstChild(("Map_Engine"))
local E=I and I:FindFirstChild(("Landmarks"))
if E then
local I,Y=nil,math[("huge")]
for E,F in ipairs(E:GetChildren())do
if F:IsA(("Vector3Value"))and F:GetAttribute(("Rift"))==true then
local E=((F[("Name")]..((" ")..(tostring(F:GetAttribute(("Name")))..((" ")..(tostring(F:GetAttribute(("Label")))..((" ")..(tostring(F:GetAttribute(("Blurb")))..((" ")..tostring(F:GetAttribute(("RiftBoss")))))))))))):lower()
local b=false
for f,c in ipairs(f[("words")])do
if E:find(c,1,true)then b=true break
end
end
if b and(f[("tag")]==("MageRift")and((E:find(("abyssor"),1,true)or E:find(("kraken"),1,true))))then b=false
end
if b then
local f=(Vector3[("new")](F[("Value")][("X")]-c[("X")],0,F[("Value")][("Z")]-c[("Z")]))[("Magnitude")]
if f<Y then Y,I=f,F[("Value")]
end
end
end
end
if I then
return I
end
local F=E:FindFirstChild(f[("tag")])
if F and F:IsA(("Vector3Value"))then
return F[("Value")]
end
end
return nil
end
local
function Y(f,c)
local I=((tostring(f or (""))):gsub(("[^%x]"),("")))
if#I~=6 then I=c
end
return I
end
local
function o(f)
return Color3[("fromRGB")](tonumber(f:sub(1,2),16),tonumber(f:sub(3,4),16),tonumber(f:sub(5,6),16))
end
local
function V()
if f[("folder")]and f[("folder")][("Parent")]then
return f[("folder")]
end
local c=Instance[("new")](("Folder"))c[("Name")]=("kw_portal_esp")
local I=pcall(
function()c[("Parent")]=(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not I or not c[("Parent")]then pcall(
function()c[("Parent")]=l:FindFirstChildOfClass(("PlayerGui"))
end)
end f[("folder")]=c
return c
end
local
function X(c)
local I=f[("items")][c]
if not I then
return
end f[("items")][c]=nil pcall(
function()I[("hl")]:Destroy()
end)
end
local
function D()
for f in pairs(f[("items")])do X(f)
end
if f[("folder")]then pcall(
function()f[("folder")]:Destroy()
end)f[("folder")]=nil
end
end
local
function M(f)
local c=f:FindFirstChild(("Origin"))
if c and c:IsA(("BasePart"))then
return c[("Position")]
end
if f:IsA(("BasePart"))then
return f[("Position")]
end
if f:IsA(("Model"))then
return(f:GetPivot())[("Position")]
end
return nil
end
local
function p(c,I)
local E=f[("items")][I]
if not E then
local c=Instance[("new")](("Highlight"))c[("Name")]=("kw_esp_hl")c[("Adornee")]=I c[("DepthMode")]=Enum[("HighlightDepthMode")][("AlwaysOnTop")]c[("FillTransparency")]=1 c[("OutlineTransparency")]=0 c[("Parent")]=V()E={[("hl")]=c}f[("items")][I]=E
end E[("hl")][("OutlineColor")]=o(Y(C[c[("col")]],c[("dc")]))
end
local
function a()
if not C[("EspPortals")]then
if next(f[("items")])or f[("folder")]then D()
end
return
end
local I=l[("Character")]
local E=I and I:FindFirstChild(("HumanoidRootPart"))
local Y=E and E[("Position")]or d[("CFrame")][("Position")]
local F=math[("clamp")](tonumber(C[("EspDist")])or 1000,100,5000)
local o={}
for f,c in ipairs(c)do
if C[c[("on")]]~=false then
for f,I in ipairs(b:GetTagged(c[("tag")]))do
if I[("Parent")]and(I:IsDescendantOf(workspace)and(I:GetAttribute(("RiftState"))~=nil and not I:GetAttribute(("PortalGone"))))then
local f=M(I)
if f and((f-Y))[("Magnitude")]<=F then o[I]=true p(c,I)
end
end
end
end
end
for f in pairs(f[("items")])do
if not o[f]then X(f)
end
end
end task[("spawn")](
function()
while task[("wait")](.25)do pcall(a)
end
end)task[("spawn")](
function()
while task[("wait")](2)do
if C[("EspPortals")]or C[("EspArrows")]then
local f=l[("Character")]
local I=f and f:FindFirstChild(("HumanoidRootPart"))
local Y=I and I[("Position")]or d[("CFrame")][("Position")]
local F=math[("clamp")](tonumber(C[("EspDist")])or 1000,100,5000)
for f,c in ipairs(c)do
if C[c[("on")]]~=false then
local f,I=pcall(E,c,Y)
if f and(I and(Vector3[("new")](I[("X")]-Y[("X")],0,I[("Z")]-Y[("Z")]))[("Magnitude")]<=F)then
local f=false
for c,E in ipairs(b:GetTagged(c[("tag")]))do
if E[("Parent")]and E:IsDescendantOf(workspace)then
local c=M(E)
if c and(Vector3[("new")](c[("X")]-I[("X")],0,c[("Z")]-I[("Z")]))[("Magnitude")]<150 then f=true break
end
end
end
if not f then pcall(
function()l:RequestStreamAroundAsync(I,5)
end)
end
end
end
end
end
end
end)
local t={[("gui")]=nil;
[("items")]={},[("targets")]={},[("lm")]={},[("scanAt")]=0,[("conn")]=nil}
local P={("Vex");
("Abyssor")}
local
function L()
for f in pairs(t[("items")])do t[("items")][f]=nil
end t[("targets")]={}
if t[("gui")]then pcall(
function()t[("gui")]:Destroy()
end)t[("gui")]=nil
end
end
local
function y()
if t[("gui")]and t[("gui")][("Parent")]then
return t[("gui")]
end
local f=Instance[("new")](("ScreenGui"))f[("Name")]=("kw_portal_arrows")f[("ResetOnSpawn")]=false f[("IgnoreGuiInset")]=true f[("DisplayOrder")]=50
local c=pcall(
function()f[("Parent")]=(gethui and gethui())or game:GetService(("CoreGui"))
end)
if not c or not f[("Parent")]then pcall(
function()f[("Parent")]=l:FindFirstChildOfClass(("PlayerGui"))
end)
end t[("gui")]=f
return f
end
local
function z(f)
local c=t[("items")][f]
if c and(c[("arrow")][("Parent")]and c[("lbl")][("Parent")])then
return c
end
local I=y()
local E=Instance[("new")](("TextLabel"))E[("Name")]=("kw_arrow")E[("AnchorPoint")]=Vector2[("new")](.5,.5)E[("Size")]=UDim2[("fromOffset")](34,34)E[("BackgroundTransparency")]=1 E[("Text")]=("▲")E[("Font")]=Enum[("Font")][("GothamBold")]E[("TextSize")]=30 E[("TextStrokeTransparency")]=.3 E[("TextStrokeColor3")]=Color3[("new")](0,0,0)E[("Visible")]=false E[("Parent")]=I
local Y=Instance[("new")](("TextLabel"))Y[("Name")]=("kw_arrow_lbl")Y[("AnchorPoint")]=Vector2[("new")](.5,.5)Y[("Size")]=UDim2[("fromOffset")](90,16)Y[("BackgroundTransparency")]=1 Y[("Font")]=Enum[("Font")][("GothamBold")]Y[("TextSize")]=13 Y[("TextStrokeTransparency")]=.3 Y[("TextStrokeColor3")]=Color3[("new")](0,0,0)Y[("Visible")]=false Y[("Parent")]=I c={[("arrow")]=E;
[("lbl")]=Y}t[("items")][f]=c
return c
end
local
function q()
local f=l[("Character")]
local I=f and f:FindFirstChild(("HumanoidRootPart"))
local Y=I and I[("Position")]or d[("CFrame")][("Position")]
local F=math[("clamp")](tonumber(C[("EspArrowD")])or 15000,500,20000)
local o=tick()
local V={}
for f,c in ipairs(c)do
if C[c[("on")]]~=false then
local I,l=nil,math[("huge")]
for f,c in ipairs(b:GetTagged(c[("tag")]))do
if c[("Parent")]and(c:IsDescendantOf(workspace)and(c:GetAttribute(("RiftState"))~=nil and not c:GetAttribute(("PortalGone"))))then
local f=M(c)
if f then
local c=((f-Y))[("Magnitude")]
if c<l then l,I=c,f
end
end
end
end
if I then
if l<=F then V[f]={[("pos")]=I,[("flat")]=false}
end
else
local I=t[("lm")][f]
if not I or o-I[("at")]>=1 then
local F,b=pcall(E,c,Y)I={[("at")]=o,[("pos")]=F and b or nil}t[("lm")][f]=I
end
if I[("pos")]and(Vector3[("new")](I[("pos")][("X")]-Y[("X")],0,I[("pos")][("Z")]-Y[("Z")]))[("Magnitude")]<=F then V[f]={[("pos")]=Vector3[("new")](I[("pos")][("X")],Y[("Y")],I[("pos")][("Z")]);
[("flat")]=true}
end
end
end
end t[("targets")]=V
end
local
function H()
if not C[("EspArrows")]then
if t[("gui")]then L()
end
return
end
local f=tick()
if f-t[("scanAt")]>=.25 then t[("scanAt")]=f pcall(q)
end
local I=d[("ViewportSize")]
local E,F=I[("X")]/2,I[("Y")]/2
local b=math[("clamp")](tonumber(C[("EspArrowR")])or 90,40,300)
local l=d[("CFrame")]
local V=l[("Position")]
for f,c in ipairs(c)do
local I=t[("targets")][f]
local X=t[("items")][f]
if not I then
if X then X[("arrow")][("Visible")]=false X[("lbl")][("Visible")]=false
end
else X=z(f)
local D=l:PointToObjectSpace(I[("pos")])
local M,p=d:WorldToViewportPoint(I[("pos")])
if p and((Vector2[("new")](M[("X")],M[("Y")])-Vector2[("new")](E,F)))[("Magnitude")]<40 then X[("arrow")][("Visible")]=false X[("lbl")][("Visible")]=false
else
local l=Vector2[("new")](D[("X")],-D[("Y")])
if l[("Magnitude")]<.001 then l=Vector2[("new")](0,-1)
else l=l[("Unit")]
end
local d=o(Y(C[c[("col")]],c[("dc")]))
local M=I[("flat")]and(Vector3[("new")](I[("pos")][("X")]-V[("X")],0,I[("pos")][("Z")]-V[("Z")]))[("Magnitude")]or((I[("pos")]-V))[("Magnitude")]X[("arrow")][("Position")]=UDim2[("fromOffset")](E+l[("X")]*b,F+l[("Y")]*b)X[("arrow")][("Rotation")]=math[("deg")](math[("atan2")](l[("X")],-l[("Y")]))X[("arrow")][("TextColor3")]=d X[("arrow")][("Visible")]=true X[("lbl")][("Position")]=UDim2[("fromOffset")](E+l[("X")]*((b+26)),F+l[("Y")]*((b+26)))X[("lbl")][("Text")]=P[f]..((" ")..math[("floor")](M+.5))X[("lbl")][("TextColor3")]=d X[("lbl")][("Visible")]=true
end
end
end
end t[("conn")]=I[("RenderStepped")]:Connect(
function()pcall(H)
end)
function Z.PortalEsp(f)C[("EspPortals")]=f and true or false s()
if not C[("EspPortals")]then pcall(D)
end j(("EspPortals"),C[("EspPortals")])
end
function Z.PortalArrows(f)C[("EspArrows")]=f and true or false s()
if not C[("EspArrows")]then pcall(L)
end j(("EspArrows"),C[("EspArrows")])
end
end
return{}
end))()
end
local bd do
local c=((
function()
local c=83
local I=("HalloweenDungeon_Chain")
local E={[("bossName")]=nil,[("advanceAt")]=nil,[("gateInst")]=nil,[("advDir")]=nil;
[("reachedAt")]=nil,[("portalAt")]=nil,[("goal")]=nil,[("goalY")]=nil,[("face")]=nil;
[("targetY")]=nil,[("stop")]=0,[("lastProfile")]=nil,[("lastDir")]=nil}
local
function Y()E[("bossName")],E[("advanceAt")],E[("gateInst")]=nil,nil,nil E[("advDir")],E[("reachedAt")],E[("portalAt")]=nil,nil,nil E[("idleSince")],E[("sawMob")],E[("roomMk")],E[("fsReachedAt")]=nil,false,nil,nil O()
end
local V={("Mobs");
("Boss 1 · Pumpkin Golem");
("Boss 2 · Headless Horseman");
("Boss 3 · Living Pumpkin")}
local
function X(f)
if type(f)~=("string")then
return nil
end
local c=f:lower()
if c:find(("golem"))then
return 2
end
if c:find(("horseman"))then
return 3
end
if c:find(("pumpkin"))then
return 4
end
return nil
end
local
function D(f)
return X(f:GetAttribute(("Animal")))or X(f[("Name")])
end
local M={[("crow")]={[("h")]=("DFHeightCrow");
[("p")]=("DFPrioCrow")};
[("bat")]={[("h")]=("DFHeightBat"),[("p")]=("DFPrioBat")};
[("mimic")]={[("h")]=("DFHeightMimic"),[("p")]=("DFPrioMimic")};
[("wraith")]={[("h")]=("DFHeightWraith");
[("p")]=("DFPrioWraith")}}
local
function p(f)
local c=(tostring(f:GetAttribute(("Animal"))or (""))):lower()
if c:find(("crow"))then
return M[("crow")]
end
if c:find(("bat"))then
return M[("bat")]
end
if c:find(("mimic"))then
return M[("mimic")]
end
if c:find(("wraith"))or c:find(("ghost"))then
return M[("wraith")]
end
return nil
end
local
function a(f)
local c=(({("DFHeight1"),("DFHeight2");
("DFHeight3");
("DFHeight4")}))[f]or ("DFHeight1")
return r(C[c])
end
local t,P={},0
local
function y()
if os[("clock")]()-P<1 then
return t
end P=os[("clock")]()
local f={}
local c=workspace:FindFirstChild(I)
if c then
for c,I in ipairs(c:GetChildren())do
local E=I:FindFirstChild(("HD_Markers"))
if E then table[("insert")](f,E)
end
if I:IsA(("Folder"))then
for c,I in ipairs(I:GetChildren())do
local E=I:FindFirstChild(("HD_Markers"))
if E then table[("insert")](f,E)
end
end
end
end
end t=f
return f
end
local
function z(f)
for c,I in ipairs(y())do
if I[("Parent")]then
local c=I:GetAttribute(("WestX"))
local E=I:GetAttribute(("EastX"))or I:GetAttribute(("GateX"))
local Y=I:GetAttribute(("ZMin"))
local F=I:GetAttribute(("ZMax"))
if c and(E and(Y and(F and(f[("X")]>=math[("min")](c,E)-3 and(f[("X")]<=math[("max")](c,E)+3 and(f[("Z")]>=Y-3 and f[("Z")]<=F+3))))))then
return I
end
end
end
return nil
end
local
function q(f,c)
local I=tonumber(f:GetAttribute(("WestX")))
local E=tonumber(f:GetAttribute(("EastX"))or f:GetAttribute(("GateX")))
if not((I and E))then
return nil
end
local Y,F=tonumber(f:GetAttribute(("ZMin"))),tonumber(f:GetAttribute(("ZMax")))
local b=((Y and F))and((Y+F))*.5 or tonumber(f:GetAttribute(("LaneZ")))
if not b then
return nil
end
return Vector3[("new")](((I+E))*.5,c,b)
end
local H=0
local
function R(f)
if os[("clock")]()-H<3 then
return
end H=os[("clock")]()task[("spawn")](
function()pcall(
function()l:RequestStreamAroundAsync(f,2)
end)
end)
end
local
function g()
local f={}
local c=workspace:FindFirstChild(("Animal_Live"))
local I=c and c:FindFirstChild(("Aggressors"))
local E=I and I:GetChildren()or b:GetTagged(("Mob"))
for c,I in ipairs(E)do
if I:IsA(("Model"))and(I[("Parent")]and(((tonumber(I:GetAttribute(("Health")))or 0))>0 and(not I:GetAttribute(("_Dying"))and((I:GetAttribute(("_DungeonRun"))~=nil or I:GetAttribute(("_DungeonRoom"))~=nil or I:GetAttribute(("_HDLevel"))~=nil)))))then table[("insert")](f,I)
end
end
return f
end
local
function h()
local f=l[("Character")]
local I=f and f:FindFirstChild(("HumanoidRootPart"))
if not C[("DFEnabled")]or not I or l:GetAttribute(("HDRun"))==nil then A[("Active")]=false
return
end A[("Active")]=true
local Y=I[("Position")]
local F=z(Y)
local b=(F and tonumber(F:GetAttribute(("FloorY"))))or c
local d,M,s,t=nil,math[("huge")],math[("huge")],nil
for f,c in ipairs(g())do
local I=(c:GetPivot())[("Position")]
local E=(Vector3[("new")](I[("X")]-Y[("X")],0,I[("Z")]-Y[("Z")]))[("Magnitude")]
if D(c)then t=c
end
local F=p(c)
local b=F and((tonumber(C[F[("p")]])or 9))or 9
if b<M or(b==M and E<s)then d,M,s=c,b,E
end
end
local Z=t or d
if F and F~=E[("roomMk")]then E[("roomMk")],E[("sawMob")],E[("idleSince")],E[("fsReachedAt")]=F,false,nil,nil
end
if Z then E[("sawMob")],E[("idleSince")]=true,nil
else E[("idleSince")]=E[("idleSince")]or os[("clock")]()
end
local j=X(l:GetAttribute(("HDBoss")))or X(E[("bossName")])or(t and D(t))or 1
local P
if j>1 and C[("DFBossHeights")]then P=a(j)
else
local f=Z and p(Z)P=f and r(C[f[("h")]])or r(C[("DFHeight1")])
end
local L=((j>1 and C[("DFBossHeights")]))and V[j]or(Z and tostring(Z:GetAttribute(("Animal"))or ("mob"))or ("idle"))
if L~=E[("lastProfile")]then E[("lastProfile")]=L
end
local y=b
if C[("DFRelTarget")]and Z then y=(Z:GetPivot())[("Position")][("Y")]
elseif not F then y=Z and(Z:GetPivot())[("Position")][("Y")]or(Y[("Y")]-P)
end E[("targetY")]=y+P E[("stuck")]=false E[("underFloor")]=F~=nil and Y[("Y")]<b-.5
if C[("DFUnstick")]and(Z and(Z[("Parent")]and not D(Z)))then
local f=(Z:GetPivot())[("Position")]
local c=tonumber(Z:GetAttribute(("Health")))or 0
local I=(Vector3[("new")](f[("X")]-Y[("X")],0,f[("Z")]-Y[("Z")]))[("Magnitude")]
local F=os[("clock")]()
local b=E[("watch")]
if not b or b[("mob")]~=Z then b={[("mob")]=Z;
[("hp")]=c,[("t")]=F;
[("stuck")]=false}E[("watch")]=b
end
if c<b[("hp")]-.01 then b[("t")]=F
end b[("hp")]=c
if I>15 then b[("t")]=F
end
if not b[("stuck")]and F-b[("t")]>=7 then b[("stuck")]=true
end
if b[("stuck")]then E[("stuck")]=true E[("targetY")]=f[("Y")]+3
end
else E[("watch")]=nil
end
if Z and(Z[("Parent")]and C[("AutoAttackEnabled")])then
local f=(Z:GetPivot())[("Position")]
local c=tonumber(Z:GetAttribute(("Health")))or 0
local F=(Vector3[("new")](f[("X")]-Y[("X")],0,f[("Z")]-Y[("Z")]))[("Magnitude")]
local b=os[("clock")]()
local l=E[("hw")]
if not l or l[("mob")]~=Z then l={[("mob")]=Z,[("hp")]=c,[("t")]=b,[("fix")]=0}E[("hw")]=l
end
if c<l[("hp")]-.01 then l[("t")]=b
end l[("hp")]=c
if F>15 then l[("t")]=b
end
if b-l[("t")]>=4 and b-l[("fix")]>=8 then l[("fix")],l[("t")]=b,b E[("resyncUntil")]=b+2.5 pcall(
function()o:FireServer(0)
end)I[("AssemblyLinearVelocity")]=Vector3[("zero")]
end
if E[("resyncUntil")]and b<E[("resyncUntil")]then E[("stuck")]=true E[("targetY")]=f[("Y")]+3
end
else E[("hw")]=nil
end E[("goalY")],E[("goal")],E[("face")]=nil,nil,nil E[("stop")]=0
local H=nil
if Z then O()
else H=u()
end
if Z then
local f=(Z:GetPivot())[("Position")]E[("goal")]=Vector3[("new")](f[("X")],0,f[("Z")])E[("face")]=f E[("reachedAt")]=nil
elseif type(H)==("table")then E[("goal")]=Vector3[("new")](H[("pos")][("X")],0,H[("pos")][("Z")])E[("goalY")]=H[("pos")][("Y")]+2 E[("stop")]=1 J(H)
elseif H==("wait")then
elseif E[("portalAt")]and not C[("DFAutoRepeat")]then E[("goal")]=Vector3[("new")](E[("portalAt")][("X")],0,E[("portalAt")][("Z")])E[("goalY")]=E[("portalAt")][("Y")]+3 E[("stop")]=1
elseif E[("advanceAt")]and os[("clock")]()>=E[("advanceAt")]then
local f
if typeof(E[("gateInst")])==("Instance")and E[("gateInst")][("Parent")]then f=(E[("gateInst")]:GetPivot())[("Position")]
elseif F and(F:GetAttribute(("GateX"))and F:GetAttribute(("LaneZ")))then f=Vector3[("new")](F:GetAttribute(("GateX")),b,F:GetAttribute(("LaneZ")))
end
if f then
local c=Vector3[("new")](f[("X")]-Y[("X")],0,f[("Z")]-Y[("Z")])
if not E[("advDir")]then E[("advDir")]=c[("Magnitude")]>.1 and c[("Unit")]or Vector3[("new")](1,0,0)
end
if c[("Magnitude")]<8 then E[("reachedAt")]=E[("reachedAt")]or os[("clock")]()
end
local I=40+12*((E[("reachedAt")]and(os[("clock")]()-E[("reachedAt")])or 0))
local F=f+E[("advDir")]*I E[("goal")]=Vector3[("new")](F[("X")],0,F[("Z")])E[("stop")]=1
end
elseif not E[("advanceAt")]and F then
local f=E[("idleSince")]and(os[("clock")]()-E[("idleSince")])or 0
local c=tonumber(F:GetAttribute(("GateX")))
local I=tonumber(F:GetAttribute(("WestX")))
local l=E[("sawMob")]and((E[("bossName")]and 25 or 10))or 45
local d=c and((Y[("X")]-c))*((((I and c<I))and-1 or 1))>0
if d then
elseif c and(f>=l and not E[("portalAt")])then
local f=tonumber(F:GetAttribute(("LaneZ")))or Y[("Z")]
local l=Vector3[("new")](((I and c<I))and-1 or 1,0,0)
local d=Vector3[("new")](c-Y[("X")],0,f-Y[("Z")])
if d[("Magnitude")]<8 then E[("fsReachedAt")]=E[("fsReachedAt")]or os[("clock")]()
end
local o=math[("min")](40+12*((E[("fsReachedAt")]and(os[("clock")]()-E[("fsReachedAt")])or 0)),150)
local V=Vector3[("new")](c,b,f)+l*o E[("goal")]=Vector3[("new")](V[("X")],0,V[("Z")])E[("stop")]=1
else
local c=q(F,b)
if c then
if f>=1.5 then R(c)
end E[("goal")]=Vector3[("new")](c[("X")],0,c[("Z")])E[("stop")]=3
end
end
end
end
function A.Step(f,c)
local I=f[("Position")]
local Y=E[("goalY")]or E[("targetY")]
if not Y then
return nil
end
if E[("stuck")]then c=math[("clamp")](c,5,10)
end
local F=math[("clamp")](((Y-I[("Y")]))*6,-c,c)
local b=Vector3[("zero")]
if E[("goal")]then
local f=Vector3[("new")](E[("goal")][("X")]-I[("X")],0,E[("goal")][("Z")]-I[("Z")])
local Y=f[("Magnitude")]
if Y>E[("stop")]+.1 then b=f[("Unit")]*math[("min")](c,((Y-E[("stop")]))*8)
end
end
local l=E[("lastDir")]
if E[("face")]then
local f=Vector3[("new")](E[("face")][("X")]-I[("X")],0,E[("face")][("Z")]-I[("Z")])
if f[("Magnitude")]>1.5 then l=f[("Unit")]
end
elseif b[("Magnitude")]>1 then l=b[("Unit")]
end
if not l then
local f=d[("CFrame")][("LookVector")]
local c=Vector3[("new")](f[("X")],0,f[("Z")])l=c[("Magnitude")]>.01 and c[("Unit")]or Vector3[("new")](0,0,-1)
end E[("lastDir")]=l
local o=nil
if C[("DFProne")]then o=CFrame[("lookAt")](I,I+l)*CFrame[("Angles")](-math[("pi")]/2,0,0)
elseif E[("face")]and C[("DFFace")]then o=CFrame[("lookAt")](I,I+l)
end
return b+Vector3[("new")](0,F,0),o
end task[("spawn")](
function()
while task[("wait")](.1)do pcall(h)
if A[("Active")]then pcall(U)
end
end
end)
local
function T(c)C[("DFEnabled")]=c s()E[("lastProfile")]=nil
if c then U()
if not C[("AutoAttackEnabled")]then L(true)j(("AutoAttackEnabled"),true)
end
else A[("Active")]=false K[("farmNoclip")](("DF"),false)fd()
end f:Notify({[("Title")]=("Dungeon Farm"),[("Content")]=c and ("Activated (works inside the dungeon)")or ("Deactivated");
[("Duration")]=2})
end task[("spawn")](
function()
while task[("wait")](.2)do
local f=C[("DFEnabled")]and(((C[("DFNoclip")]or E[("stuck")]or E[("underFloor")]))and A[("Active")])pcall(K[("farmNoclip")],("DF"),f and true or false)
end
end)
function Z.DungeonFarm(f)T(f)j(("DFEnabled"),f)
end task[("spawn")](
function()
local f=F:WaitForChild(("HalloweenDungeon_Engine"),30)
local c=f and f:WaitForChild(("Remotes"),10)
local I=c and c:WaitForChild(("Scene"),10)
if not I then
return
end I[("OnClientEvent")]:Connect(
function(f,c)c=type(c)==("table")and c or{}
if f==("arrive")or f==("left")or f==("failed")or f==("exit")or f==("victory")then Y()
elseif f==("room")then E[("advanceAt")],E[("gateInst")],E[("advDir")],E[("reachedAt")]=nil,nil,nil,nil E[("idleSince")],E[("sawMob")],E[("fsReachedAt")]=nil,false,nil E[("bossName")]=c[("boss")]and((c[("title")]or ("boss")))or nil
elseif f==("boss")then E[("bossName")]=c[("name")]
elseif f==("bossdown")then
elseif f==("gate")then
if c[("open")]then
local f=workspace:GetServerTimeNow()
local I=((math[("max")](0,((tonumber(c[("startsAt")])or f))-f)+((tonumber(c[("unseal")])or 1)))+((tonumber(c[("swing")])or 2.2)))+.3 E[("advanceAt")]=os[("clock")]()+I E[("gateInst")]=c[("gate")]E[("advDir")],E[("reachedAt")]=nil,nil
end
elseif f==("wayout")then E[("bossName")]=nil E[("portalAt")]=(typeof(c[("at")])==("Vector3"))and c[("at")]or nil
end
end)
end)
return{[("applyDungeonFarm")]=T}
end))()bd=c[("applyDungeonFarm")]
end do
local c=((
function()do
local c=game:GetService(("RunService"))
local I=game:GetService(("UserInputService"))
local E=game:GetService(("GuiService"))
local Y={[("conn")]=nil;
[("root")]=nil;
[("flakes")]={},[("stars")]={},[("parts")]={};
[("frost")]={};
[("ic")]={};
[("last")]=0;
[("added")]={};
[("warned")]=false}
local F={("Accent");
("Dialog"),("Outline"),("Text"),("Placeholder"),("Background"),("Button");
("Icon")}
local b={[("Frost")]={[("Accent")]=("#3A9BDC");
[("Dialog")]=("#F5FAFE"),[("Outline")]=("#A9CBE3");
[("Text")]=("#17324A"),[("Placeholder")]=("#4F7391");
[("Background")]=("#E8F3FB");
[("Button")]=("#D6E9F7"),[("Icon")]=("#3A9BDC");
[("flake")]=("#8FBCE0");
[("cap")]=("#FFFFFF");
[("rim")]=("#7FB8E0")},[("Polar")]={[("Accent")]=("#4FD1E8"),[("Dialog")]=("#132740"),[("Outline")]=("#23405F");
[("Text")]=("#E4F1FF");
[("Placeholder")]=("#7FA3C4");
[("Background")]=("#0E1B2E"),[("Button")]=("#132740"),[("Icon")]=("#4FD1E8");
[("flake")]=("#DFF3FF");
[("cap")]=("#EAF6FF"),[("rim")]=("#7FB8E0")},[("Cozy")]={[("Accent")]=("#D8453B"),[("Dialog")]=("#2E1C1C"),[("Outline")]=("#4A2A2A");
[("Text")]=("#FBEFE3");
[("Placeholder")]=("#C9A58F"),[("Background")]=("#241616");
[("Button")]=("#2E1C1C"),[("Icon")]=("#E8B450");
[("flake")]=("#FFF6EA"),[("cap")]=("#FFF6EA"),[("rim")]=("#E8B450")}}
local
function l()
local c=Z[("Win")]
local I=c and c[("UIElements")]
local E=I and I[("Main")]
if typeof(E)==("Instance")and E:IsA(("GuiObject"))then
return E
end
local Y=f[("ScreenGui")]
if Y then
for f,c in ipairs(Y:GetDescendants())do
if c:IsA(("Frame"))and c[("Name")]==("Main")then
return c
end
end
end
return nil
end
local
function d(c)
local I=b[c]or b[("Polar")]
local E=("kw_")..((b[c]and c or ("Polar")))pcall(
function()
if not Y[("added")][E]then
local c={[("Name")]=E}
for f,E in ipairs(F)do c[E]=Color3[("fromHex")](I[E])
end f:AddTheme(c)Y[("added")][E]=true
end f:SetTheme(E)
end)
return I
end
local
function o()
if Y[("conn")]then pcall(
function()Y[("conn")]:Disconnect()
end)Y[("conn")]=nil
end
for f,c in ipairs(Y[("ic")])do pcall(
function()c:Disconnect()
end)
end Y[("ic")]={}
if Y[("root")]then pcall(
function()Y[("root")]:Destroy()
end)Y[("root")]=nil
end
for f,c in ipairs(Y[("frost")])do
for f,c in ipairs(c[("cn")]or{})do pcall(
function()c:Disconnect()
end)
end
if c[("ov")]then pcall(
function()c[("ov")]:Destroy()
end)
end
end Y[("flakes")],Y[("stars")],Y[("parts")],Y[("frost")]={},{},{},{}
end
local
function V(f,c)
local I=Instance[("new")](("UICorner"))I[("CornerRadius")]=c I[("Parent")]=f
end
local
function X(c)
local F=Y[("root")]
local b=F and F[("Parent")]
if not b or b[("Visible")]==false then
return nil
end
local l=f[("ScreenGui")]
local d
if c[("UserInputType")]==Enum[("UserInputType")][("Touch")]then d=Vector2[("new")](c[("Position")][("X")],c[("Position")][("Y")])
else d=I:GetMouseLocation()
if not((l and l[("IgnoreGuiInset")]))then d=d-E:GetGuiInset()
end
end
local o=l and l:FindFirstChildOfClass(("UIScale"))
local V=o and o[("Scale")]or 1
local X=((d-F[("AbsolutePosition")]))/V
local D=F[("AbsoluteSize")]/V
if X[("X")]<0 or X[("Y")]<0 or X[("X")]>D[("X")]or X[("Y")]>D[("Y")]then
return nil
end
return X
end
local
function D(f,c,I)
local E=Y[("root")]
if not E then
return
end
for c=1,c,1 do
if#Y[("parts")]>=60 then break
end
local F=2+math[("random")](0,3)
local b=Instance[("new")](("Frame"))b[("BackgroundColor3")]=I b[("BorderSizePixel")]=0 b[("Size")]=UDim2[("fromOffset")](F,F)b[("Position")]=UDim2[("fromOffset")](f[("X")],f[("Y")])b[("ZIndex")]=54 V(b,UDim[("new")](1,0))b[("Parent")]=E Y[("parts")][#Y[("parts")]+1]={[("o")]=b,[("x")]=f[("X")];
[("y")]=f[("Y")],[("vx")]=((math[("random")]()-.5))*70,[("vy")]=-20+math[("random")]()*40,[("life")]=0;
[("max")]=.6+math[("random")]()*.5}
end
end
local
function M(f)
local c=Z[("_tabs")]or{}
local I=Color3[("fromHex")](f[("cap")])
for f,c in ipairs(c)do
local E pcall(
function()E=c[("UIElements")][("Main")]
end)
if typeof(E)==("Instance")and E:IsA(("GuiObject"))then
local f=Instance[("new")](("Frame"))f[("Name")]=("kwfrost")f[("BackgroundColor3")]=I f[("BackgroundTransparency")]=.82 f[("BorderSizePixel")]=0 f[("Size")]=UDim2[("fromScale")](1,1)f[("ClipsDescendants")]=true f[("Active")]=false f[("ZIndex")]=40 pcall(
function()f[("Interactable")]=false
end)
local c=E:FindFirstChildOfClass(("UICorner"))
if c then(c:Clone())[("Parent")]=f
end
local F=Instance[("new")](("UIGradient"))F[("Rotation")]=25 F[("Transparency")]=NumberSequence[("new")]({NumberSequenceKeypoint[("new")](0,.05),NumberSequenceKeypoint[("new")](.35,.55),NumberSequenceKeypoint[("new")](.6,.2),NumberSequenceKeypoint[("new")](1,.6)})F[("Parent")]=f
local b=Instance[("new")](("UIStroke"))b[("Color")]=I b[("Thickness")]=1 b[("Transparency")]=.5 b[("Parent")]=f f[("Parent")]=E
local l={[("b")]=E;
[("ov")]=f;
[("st")]=b,[("f")]=1;
[("idle")]=0;
[("hov")]=false;
[("cn")]={}}l[("cn")][1]=E[("MouseEnter")]:Connect(
function()l[("hov")]=true
end)l[("cn")][2]=E[("MouseMoved")]:Connect(
function()l[("hov")]=true
end)l[("cn")][3]=E[("MouseLeave")]:Connect(
function()l[("hov")]=false
end)Y[("frost")][#Y[("frost")]+1]=l
end
end
end
local
function p(f)
for c,I in ipairs(Y[("frost")])do
if I[("hov")]then I[("idle")]=0 I[("f")]=math[("max")](0,I[("f")]-f*1.8)
else I[("idle")]=I[("idle")]+f
if I[("idle")]>10 and I[("f")]<1 then I[("f")]=math[("min")](1,I[("f")]+f*.3)
end
end I[("ov")][("BackgroundTransparency")]=1-.18*I[("f")]I[("st")][("Transparency")]=1-.5*I[("f")]
end
end
local
function s(E,F,b)
local d=l()
if not d then
if not Y[("warned")]then Y[("warned")]=true pcall(
function()f:Notify({[("Title")]=("Winter"),[("Content")]=("Menu frame not found: theme only"),[("Duration")]=3})
end)
end
return
end
local o=Instance[("new")](("Frame"))o[("Name")]=("fxl")o[("BackgroundTransparency")]=1 o[("BorderSizePixel")]=0 o[("Size")]=UDim2[("fromScale")](1,1)o[("ClipsDescendants")]=true o[("Active")]=false o[("ZIndex")]=50 pcall(
function()o[("Interactable")]=false
end)
local s=d:FindFirstChildOfClass(("UICorner"))
if s then
local f=s:Clone()f[("Parent")]=o
end
local a=Instance[("new")](("UIStroke"))a[("Color")]=Color3[("fromHex")](E[("rim")])a[("Thickness")]=1.5 a[("Transparency")]=.45 a[("Parent")]=o
local C=Color3[("fromHex")](E[("flake")])
for f=1,4,1 do
local c=Instance[("new")](("Frame"))c[("BackgroundColor3")]=C c[("BorderSizePixel")]=0 c[("Size")]=UDim2[("fromOffset")](3,3)c[("Position")]=UDim2[("new")](.12+f*.17,0,0,6+((f%2))*6)c[("ZIndex")]=53 V(c,UDim[("new")](1,0))c[("Parent")]=o Y[("stars")][f]={[("o")]=c;
[("s")]=1.2+f*.45;
[("p")]=f*1.7}
end
for f=1,F,1 do
local c=math[("random")]()
local I=math[("floor")](7+c*13)
local E=Instance[("new")](("Frame"))E[("BackgroundTransparency")]=1 E[("BorderSizePixel")]=0 E[("AnchorPoint")]=Vector2[("new")](.5,.5)E[("Size")]=UDim2[("fromOffset")](I,I)E[("ZIndex")]=52
local F=.55-c*.5
local b=I>=14 and 2 or 1
for f=0,2,1 do
local c=Instance[("new")](("Frame"))c[("BackgroundColor3")]=C c[("BackgroundTransparency")]=F c[("BorderSizePixel")]=0 c[("AnchorPoint")]=Vector2[("new")](.5,.5)c[("Position")]=UDim2[("fromScale")](.5,.5)c[("Size")]=UDim2[("new")](1,0,0,b)c[("Rotation")]=f*60 c[("ZIndex")]=52 c[("Parent")]=E
if I>=12 then
for f,I in ipairs({.2,.8})do
local E=Instance[("new")](("Frame"))E[("BackgroundColor3")]=C E[("BackgroundTransparency")]=F E[("BorderSizePixel")]=0 E[("AnchorPoint")]=Vector2[("new")](.5,.5)E[("Position")]=UDim2[("fromScale")](I,.5)E[("Size")]=UDim2[("new")](.34,0,0,1)E[("Rotation")]=60 E[("ZIndex")]=52 E[("Parent")]=c
local Y=E:Clone()Y[("Rotation")]=-60 Y[("Parent")]=c
end
end
end E[("Parent")]=o Y[("flakes")][f]={[("o")]=E,[("x")]=math[("random")]();
[("y")]=math[("random")]();
[("v")]=.05+c*.14,[("s")]=.6+math[("random")]()*1.4,[("p")]=math[("random")]()*6.28;
[("r")]=((math[("random")]()-.5))*70,[("a")]=math[("random")]()*360}
end o[("Parent")]=d Y[("root")]=o pcall(M,E)
if b then Y[("ic")][1]=I[("InputChanged")]:Connect(
function(f)
local c=f[("UserInputType")]
if c~=Enum[("UserInputType")][("MouseMovement")]and c~=Enum[("UserInputType")][("Touch")]then
return
end
local I=os[("clock")]()
if I-Y[("last")]<.03 then
return
end
local E=X(f)
if not E then
return
end Y[("last")]=I D(E,1+math[("random")](0,1),C)
end)Y[("ic")][2]=I[("InputBegan")]:Connect(
function(f)
local c=f[("UserInputType")]
if c~=Enum[("UserInputType")][("MouseButton1")]and c~=Enum[("UserInputType")][("Touch")]then
return
end
local I=X(f)
if I then D(I,12,C)
end
end)
end Y[("conn")]=c[("Heartbeat")]:Connect(
function(f)
local c=Y[("root")]
local I=c and c[("Parent")]
if not I or I[("Visible")]==false then
return
end
local E=os[("clock")]()pcall(p,f)
for c,I in ipairs(Y[("flakes")])do I[("y")]=I[("y")]+I[("v")]*f
if I[("y")]>1.03 then I[("y")]=-0.03 I[("x")]=math[("random")]()
end I[("o")][("Position")]=UDim2[("fromScale")](I[("x")]+math[("sin")](E*I[("s")]+I[("p")])*.012,I[("y")])I[("o")][("Rotation")]=I[("a")]+E*I[("r")]
end
for f,c in ipairs(Y[("stars")])do c[("o")][("BackgroundTransparency")]=.45+.45*math[("sin")](E*c[("s")]+c[("p")])
end
for c=#Y[("parts")],1,-1 do
local I=Y[("parts")][c]I[("life")]=I[("life")]+f
if I[("life")]>=I[("max")]then pcall(
function()I[("o")]:Destroy()
end)table[("remove")](Y[("parts")],c)
else I[("vy")]=I[("vy")]+140*f I[("x")]=I[("x")]+I[("vx")]*f I[("y")]=I[("y")]+I[("vy")]*f I[("o")][("Position")]=UDim2[("fromOffset")](I[("x")],I[("y")])I[("o")][("BackgroundTransparency")]=I[("life")]/I[("max")]
end
end
end)
end
function Z.GentianInit(c)o()
if c then
local f=d(C[("WinTheme")])
local c=math[("clamp")](math[("floor")](tonumber(C[("WinSnow")])or 18),0,40)pcall(s,f,c,C[("WinFx")]~=false)
else pcall(
function()f:SetTheme(("Dark"))
end)
end
end
end
return{}
end))()
end
local
function ld(f,c,I)
return math[("clamp")](tonumber(f)or c,c,I)
end task[("spawn")](
function()
local c=F:WaitForChild(("Dungeons_Engine"),30)
local I=c and c:WaitForChild(("Remotes"),10)
local E=I and I:WaitForChild(("Result"),10)
local Y=I and I:WaitForChild(("Choice"),10)
if not((E and Y))then
return
end
local b,l=0,false E[("OnClientEvent")]:Connect(
function(c,I)
if c~=("state")or type(I)~=("table")then
return
end
local E,F
local d=C[("DFEnabled")]and C[("DFAutoRepeat")]
local o=C[("DKEnabled")]and C[("DKAutoRepeat")]
if I[("key")]==("DraculaCastle")then
return
elseif I[("key")]==("Dark")then E,F=o,C[("DKRetryDefeat")]
elseif I[("key")]~=nil then E,F=d,C[("DFRetryDefeat")]
else E,F=(d or o),(C[("DFRetryDefeat")]or C[("DKRetryDefeat")])
end
if not E then
return
end
if I[("mine")]==("again")or I[("state")]==("starting")then
return
end
if I[("outcome")]==("defeat")and not F then
return
end
if I[("cost")]and I[("cost")][("ok")]==false then
if not l then l=true f:Notify({[("Title")]=("Dungeon Farm"),[("Content")]=("Auto repeat: not enough tickets/cost");
[("Duration")]=4})
end
return
end l=false
if I[("session")]==nil or os[("clock")]()-b<3 then
return
end b=os[("clock")]()
local V=I[("session")]task[("delay")](1.5,
function()pcall(
function()Y:FireServer(("again"),V)
end)
end)
end)
end)
local dd=((
function()
local c=tonumber(f[("UIScale")])or 1
local I=(workspace[("CurrentCamera")]and workspace[("CurrentCamera")][("ViewportSize")])or Vector2[("new")](1280,720)
local E=math[("max")](300,math[("floor")](I[("X")]/c-20))
local Y=math[("max")](220,math[("floor")](I[("Y")]/c-60))
return f:CreateWindow({[("Title")]=("kaw0ru FREE");
[("Icon")]=("snowflake"),[("Theme")]=("Dark");
[("Folder")]=V;
[("Size")]=UDim2[("fromOffset")]((((tonumber(C[("MenuW")])or 0))>=300)and math[("min")](C[("MenuW")],E)or math[("min")](480,E),(((tonumber(C[("MenuH")])or 0))>=200)and math[("min")](C[("MenuH")],Y)or math[("min")](420,Y));
[("MinSize")]=Vector2[("new")](math[("min")](340,E),52);
[("MaxSize")]=Vector2[("new")](E,Y),[("OpenButton")]={[("Title")]=("Menu"),[("Enabled")]=true;
[("Draggable")]=true}})
end))()Z[("Win")]=dd Z[("TABS_OPT")]={("Combat");
("Movement");
("Other");
("Inventory");
("Collect"),("Dungeon Pumpkin");
("Dungeon Dark"),("Heroes")}Z[("LAZY")]={[("Inventory")]=true;
[("Collect")]=true,[("Dungeon Pumpkin")]=true,[("Dungeon Dark")]=true;
[("Heroes")]=true}Z[("_stub")]=nil Z[("_stub")]=setmetatable({},{[("__index")]=
function()
return
function()
return Z[("_stub")]
end
end,[("__call")]=
function()
return Z[("_stub")]
end})Z[("_lazyList")]={}do
local f=table[("unpack")]or unpack
local c={[("Section")]=true,[("Group")]=true;
[("Toggle")]=true;
[("Slider")]=true;
[("Button")]=true;
[("Keybind")]=true,[("Input")]=true;
[("Dropdown")]=true,[("Paragraph")]=true;
[("Space")]=true;
[("Divider")]=true;
[("Colorpicker")]=true;
[("Tab")]=true}
local I={}
local
function E(f,c)
return setmetatable({[("__m")]=f;
[("__a")]=c,[("__kids")]={},[("__acts")]={};
[("__real")]=nil},I)
end I[("__index")]=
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
if I==("SetDesc")then l[("Desc")]=b[1]
elseif I==("SetTitle")then l[("Title")]=b[1]
elseif d==("Slider")then
if type(l[("Value")])==("table")then l[("Value")][("Default")]=b[1]
end
elseif d==("Colorpicker")then l[("Default")]=b[1]
else l[("Value")]=b[1]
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
return I[c[("__m")]](I,f(c[("__a")]))
end)
if not F or not b then
return
end c[("__real")]=b
for c,I in ipairs(c[("__acts")])do
local E=b[I[1]]
if type(E)==("function")then pcall(E,b,f(I[2]))
end
end
local l=1
while l<=#c[("__kids")]do Y(c[("__kids")][l],b,false)l=l+1
end
end
function Z.LazyWrap(f,c)
local I=E(("Tab"),{{}})I[("__tab")]=f I[("__title")]=c Z[("_lazyList")][#Z[("_lazyList")]+1]=I
return I
end
local
function F(c)
local I=os[("clock")]()
local E=c[("__tab")]
local F=1
while F<=#c[("__kids")]do Y(c[("__kids")][F],E,false)F=F+1 task[("wait")]()
end c[("__real")]=E
for c,I in ipairs(c[("__acts")])do
local Y=E[I[1]]
if type(Y)==("function")then pcall(Y,E,f(I[2]))
end
end
end task[("spawn")](
function()
while task[("wait")](.25)do
local f=Z[("_lazyList")]
for c=#f,1,-1 do
local I=f[c]
local E=false pcall(
function()E=I[("__tab")][("Selected")]==true
end)
if E then table[("remove")](f,c)task[("spawn")](
function()pcall(F,I)
end)
end
end
end
end)
end
function Z.mkTab(f,c)
if type(f)==("function")then f=f()
end
local I=f:Tab(c)Z[("_tabs")]=Z[("_tabs")]or{}Z[("_tabs")][#Z[("_tabs")]+1]=I
if Z[("LAZY")][c[("Title")]]and C[("LazyTabs")]~=false then
return Z[("LazyWrap")](I,c[("Title")])
end
return I
end Z[("_folds")]={}
function Z.fold(f,c)
local I=Z[("_folds")][f]
if I==nil then
local E,Y=pcall(
function()
return dd:Section({[("Title")]=f;
[("Icon")]=c;
[("Opened")]=true})
end)I=(E and Y)or false Z[("_folds")][f]=I
end
return I or dd
end dd:SetToggleKey(Enum[("KeyCode")][C[("MenuBind")]]or Enum[("KeyCode")][("RightControl")])task[("spawn")](
function()
local f,c
while task[("wait")](2)do
local I,E=pcall(
function()
return dd[("Size")]
end)
if I and typeof(E)==("UDim2")then
local I,Y=math[("floor")](E[("X")][("Offset")]+.5),math[("floor")](E[("Y")][("Offset")]+.5)
if I==f and(Y==c and((I~=C[("MenuW")]or Y~=C[("MenuH")])))then C[("MenuW")],C[("MenuH")]=I,Y s()task[("delay")](1.2,s)
end f,c=I,Y
end
end
end)do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Home"),[("Icon")]=("snowflake")})
local c=f:Section({[("Title")]=("Free version"),[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})c:Paragraph({[("Title")]=("This is the FREE version of kaw0ru");
[("Desc")]=("Included in this version:\
- Combat: Auto Attack (radius, match weapon speed), Auto Cast Q, Anti Knockback\
- Movement: Fly, Speed\
- Other: Infinite Jump, Noclip, Auto Loot, loot stats\
- Collect: Auto Collect with item filter\
- Heroes: Archmage Vex and Captain Blackpowder auto kill\
- Dungeon Pumpkin (Halloween): Pumpkin dungeon auto farm\
- Dungeon Dark: Dark Dungeon auto farm (auto repeat, Effigy)\
- Settings: menu key, notifications, keybind widget, save / reset config\
Boss Farm, World Farm, Fishing, Auto Heal, Staff Watch and Server Search are available in the full version.")})
local I=("Unknown")pcall(
function()
if identifyexecutor then
local f,c=identifyexecutor()I=tostring(f)..((c and((" ")..tostring(c))or ("")))
end
end)
local E=("rbxthumb://type=AvatarHeadShot&id=")..(tostring(l[("UserId")])..("&w=150&h=150"))
local Y=f:Section({[("Title")]=("Profile");
[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})
local F=string[("rep")](("•"),7)
local b=false
local
function d()
local
function f(f)
local c=utf8[("offset")](f,2)
return c and f:sub(1,c-1)or f
end
if b then
return l[("DisplayName")],string[("format")](("@%s  |  ID %d\
Account age: %d days\
Executor: %s"),l[("Name")],l[("UserId")],l[("AccountAge")],I)
end
return f(l[("DisplayName")])..F,string[("format")](("@%s  |  ID %s\
Account age: %d days\
Executor: %s"),f(l[("Name")])..F,F,l[("AccountAge")],I)
end
local o=Y:Paragraph({[("Title")]=(d()),[("Desc")]=select(2,d());
[("Image")]=("rbxasset://textures/ui/GuiImagePlaceholder.png");
[("ImageSize")]=56})Y:Toggle({[("Title")]=("Show nickname, ID and avatar");
[("Value")]=false,[("Callback")]=
function(f)b=f
local c,I=d()pcall(
function()o:SetTitle(c)o:SetDesc(I)o:SetImage(f and E or ("rbxasset://textures/ui/GuiImagePlaceholder.png"),56)
end)
end})
local V=f:Section({[("Title")]=("Privacy");
[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})V:Toggle({[("Title")]=("Hide my nickname above my head (only on my screen)"),[("Value")]=C[("HideNick")],[("Callback")]=
function(f)C[("HideNick")]=f s()
end})
local X={}
local D=false task[("spawn")](
function()
while task[("wait")](.7)do pcall(
function()
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if C[("HideNick")]and f then
if c and c[("DisplayDistanceType")]~=Enum[("HumanoidDisplayDistanceType")][("None")]then c[("DisplayDistanceType")]=Enum[("HumanoidDisplayDistanceType")][("None")]D=true
end
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BillboardGui"))and c[("Enabled")]then
for f,I in ipairs(c:GetDescendants())do
if I:IsA(("TextLabel"))or I:IsA(("TextButton"))then
local f=I[("Text")]
if f~=("")and((f:find(l[("Name")],1,true)or f:find(l[("DisplayName")],1,true)))then c[("Enabled")]=false X[#X+1]=c break
end
end
end
end
end
else
if D and c then c[("DisplayDistanceType")]=Enum[("HumanoidDisplayDistanceType")][("Viewer")]
end D=false
for f=#X,1,-1 do
local c=X[f]
if c and c[("Parent")]then c[("Enabled")]=true
end X[f]=nil
end
end
end)
end
end)
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Combat"),[("Icon")]=("swords")})
local I=f:Section({[("Title")]=("Auto Attack System");
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=true})
local E=I:Group({})t[("AutoAttackEnabled")]=E:Toggle({[("Title")]=("Enable Auto Attack"),[("Value")]=C[("AutoAttackEnabled")],[("Callback")]=
function(f)L(f)
end})E:Space()Z[("Kb")](E,{[("Title")]=("Auto Attack Key"),[("Value")]=C[("AutoAttackBind")];
[("Callback")]=
function(f)C[("AutoAttackBind")]=f s()
end})I:Slider({[("Title")]=("Attack Radius");
[("Step")]=1,[("Value")]={[("Min")]=3,[("Max")]=60;
[("Default")]=C[("AutoAttackRadius")]},[("Callback")]=
function(f)C[("AutoAttackRadius")]=f s()
end})do
local f=I:Group({})t[("AutoAttackSync")]=f:Toggle({[("Title")]=("Match weapon speed");
[("Desc")]=("Hit rate follows the equipped weapon (combo steps). Off = old fixed rate."),[("Value")]=C[("AutoAttackSync")]~=false,[("Callback")]=
function(f)C[("AutoAttackSync")]=f s()
end})
end I:Slider({[("Title")]=("Hit speed (Match weapon speed)"),[("Desc")]=("1.0 = full weapon speed. Lower = longer pause between hits (0.5 = twice as slow). Use it if the server rejects hits.");
[("Step")]=.1,[("Value")]={[("Min")]=.1;
[("Max")]=1;
[("Default")]=math[("clamp")](tonumber(C[("AutoAttackSyncSpeed")])or 1,.1,1)};
[("Callback")]=
function(f)C[("AutoAttackSyncSpeed")]=f s()
end})
local Y=f:Section({[("Title")]=("Auto Cast"),[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})
local d=Y:Group({})t[("AutoCastEnabled")]=d:Toggle({[("Title")]=("Auto Cast Q (ability)"),[("Value")]=C[("AutoCastEnabled")];
[("Callback")]=
function(f)C[("AutoCastEnabled")]=f s()
end})d:Space()Z[("Kb")](d,{[("Title")]=("Auto Cast Key");
[("Value")]=C[("AutoCastBind")];
[("Callback")]=
function(f)C[("AutoCastBind")]=f s()
end})Y:Slider({[("Title")]=("Cast Radius"),[("Step")]=1;
[("Value")]={[("Min")]=5;
[("Max")]=80;
[("Default")]=C[("AutoCastRadius")]};
[("Callback")]=
function(f)C[("AutoCastRadius")]=f s()
end})do
local f={}
for c,I in ipairs({("Chicken");
("Sheep");
("Cow"),("Pig");
("Wolf"),("Bear"),("Bat"),("Skeleton"),("Snail"),("Silverfish");
("Gargoyle");
("Frog");
("Tiger");
("Crocodile"),("Cobra"),("Gorilla");
("Moth");
("Phantom Dog");
("Chupacabra"),("Specter");
("Haunted Tree");
("Coral Turtle"),("Divecrab"),("Bloomlotl"),("Octopus"),("Reef Lobster"),("Coral Knight"),("Crow");
("Mimic"),("Wraith");
("King Chicken"),("Spider"),("Triple Head Cobra"),("Cursed Owl");
("Skullcrab"),("Pumpkin Golem");
("Headless Horseman");
("Living Pumpkin"),("Vex (Archmage)"),("Captain Blackpowder");
("Abyssor (Kraken)");
("Other enemies")})do f[#f+1]=I
end
local c={}
if type(C[("CastPick")])==("table")then
for f,I in ipairs(f)do
if C[("CastPick")][I]==true then c[#c+1]=I
end
end
end Y:Dropdown({[("Title")]=("Cast only on (none selected = everything)"),[("Desc")]=("Mobs, bosses, heroes. Pick any number");
[("Values")]=f;
[("Value")]=(#c>0)and c or nil;
[("Multi")]=true,[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I[("Title")]or I[("Name")]or I[("Value")]
end
if I~=nil then c[tostring(I)]=true
end
end
end C[("CastPick")]=c s()
end})
end task[("spawn")](
function()
local f=0 pcall(
function()
local c=((F:WaitForChild(("Ability_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("AbilityCastResult"),30)c[("OnClientEvent")]:Connect(
function(c,I,E,Y,F)
local b=tonumber(F)or 0
if E==true or b>0 then f=(os[("clock")]()+b)+.15
else f=os[("clock")]()+1
end
end)
end)
local I=game:GetService(("VirtualInputManager"))
local E={("dummy"),("mannequin"),("stand");
("ghost"),("training"),("punchingbag"),("scarecrow");
("statue")}
local
function Y(f)
local c=f
for f=1,4,1 do
if not c or c==workspace then break
end
local I=string[("lower")](c[("Name")])
for f,c in ipairs(E)do
if string[("find")](I,c,1,true)then
return true
end
end c=c[("Parent")]
end
return false
end
local
function d(f)
return f==true or(type(f)==("number")and f~=0)or(type(f)==("string")and(f~=("")and(string[("lower")](f)~=("false")and string[("lower")](f)~=("none"))))
end
local
function o(f)
local c,I=pcall(
function()
return f:GetAttributes()
end)
if c and type(I)==("table")then
for f,c in pairs(I)do
local I=string[("lower")](tostring(f))
if((string[("find")](I,("mount"),1,true)or string[("find")](I,("riding"),1,true)or string[("find")](I,("ridden"),1,true)))and d(c)then
return true
end
end
end
return false
end
local
function V()
local f=l[("Character")]
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if not((f and c))then
return false
end
if c[("Sit")]or c[("SeatPart")]then
return true
end
if o(f)or o(l)then
return true
end
for f,c in ipairs(f:GetChildren())do
if not c:IsA(("Accessory"))and(not c:IsA(("Tool"))and(not c:IsA(("BasePart"))and not c:IsA(("Humanoid"))))then
local f=string[("lower")](c[("Name")])
if string[("find")](f,("mount"),1,true)or string[("find")](f,("saddle"),1,true)or string[("find")](f,("steed"),1,true)then
return true
end
end
end
return false
end
local
function X(f)
if Z[("abFight")]then
return true
end
local I=l[("Character")]
local E=I and I:FindFirstChild(("HumanoidRootPart"))
if not E then
return false
end
local Y=E[("Position")]
local
function F(f)
return(Vector3[("new")](f[("X")]-Y[("X")],0,f[("Z")]-Y[("Z")]))[("Magnitude")]
end
for c,I in ipairs(b:GetTagged(("Mob")))do
local E=I[("PrimaryPart")]
local Y=E and E[("Position")]
if not Y and I:IsA(("Model"))then Y=(I:GetPivot())[("Position")]
end
if Y and(I[("Parent")]and(((I:GetAttribute(("Health"))or 0))>0 and(not I:GetAttribute(("_Dying"))and(F(Y)<=f and((not Z[("CastFilter")]or Z[("CastFilter")](I)))))))then
return true
end
end
for E,Y in ipairs(b:GetTagged(("Combatant")))do
if Y:IsA(("Humanoid"))and Y[("Health")]>0 then
local E=Y[("Parent")]
if E and(E~=I and not c:GetPlayerFromCharacter(E))then
local c=E:FindFirstChild(("HumanoidRootPart"))or E[("PrimaryPart")]
if c and(F(c[("Position")])<=f and((not Z[("CastFilter")]or Z[("CastFilter")](E))))then
return true
end
end
end
end
return false
end
local D,M=0,false pcall(
function()(game:GetService(("UserInputService")))[("InputBegan")]:Connect(
function(f)
if f[("KeyCode")]==Enum[("KeyCode")][("Q")]then D=os[("clock")]()
end
end)
end)
while task[("wait")](.25)do
if C[("AutoCastEnabled")]and os[("clock")]()>=f then pcall(
function()
local c=l:GetAttribute(("EquippedAbility"))
if type(c)~=("string")then
return
end
if not X(tonumber(C[("AutoCastRadius")])or 40)then
return
end f=os[("clock")]()+1
local E=os[("clock")]()
local
function Y()pcall(
function()I:SendKeyEvent(true,Enum[("KeyCode")][("Q")],false,game)
end)task[("wait")](.06)pcall(
function()I:SendKeyEvent(false,Enum[("KeyCode")][("Q")],false,game)
end)
end
local
function F()
if type(keypress)==("function")and type(keyrelease)==("function")then
local f=pcall(
function()keypress(81)task[("wait")](.06)keyrelease(81)
end)
if not f then pcall(keyrelease,81)
end
end
end
if M then F()
else Y()
end task[("wait")](.1)
if D<E then M=not M
if M then F()
else Y()
end
end
end)
end
end
end)
local o=f:Section({[("Title")]=("Anti Knockback");
[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})t[("AntiKnockbackEnabled")]=o:Toggle({[("Title")]=("Enable Anti Knockback"),[("Value")]=C[("AntiKnockbackEnabled")],[("Callback")]=
function(f)i(f)
end})o:Slider({[("Title")]=("Stiffness (Density)"),[("Step")]=10,[("Value")]={[("Min")]=10,[("Max")]=1000,[("Default")]=C[("AntiKnockbackDensity")]},[("Callback")]=
function(f)C[("AntiKnockbackDensity")]=f s()T()
end})
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Movement"),[("Icon")]=("mountain-snow")})
local c=f:Section({[("Title")]=("Fly System");
[("Box")]=true;
[("BoxBorder")]=true,[("Opened")]=true})
local I=c:Group({})t[("FlyEnabled")]=I:Toggle({[("Title")]=("Enable Fly");
[("Value")]=C[("FlyEnabled")];
[("Callback")]=
function(f)G(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Fly Key");
[("Value")]=C[("FlyBind")],[("Callback")]=
function(f)C[("FlyBind")]=f s()
end})c:Slider({[("Title")]=("Fly Speed"),[("Step")]=5,[("Value")]={[("Min")]=5,[("Max")]=40,[("Default")]=C[("FlySpeed")]};
[("Callback")]=
function(f)C[("FlySpeed")]=f s()
end})c:Slider({[("Title")]=("Vertical Speed");
[("Desc")]=("Up/down speed (Q/E and buttons)"),[("Step")]=1,[("Value")]={[("Min")]=1;
[("Max")]=11;
[("Default")]=math[("clamp")](tonumber(C[("FlyVert")])or 6,1,11)},[("Callback")]=
function(f)C[("FlyVert")]=f s()
end})t[("FlyBtns")]=c:Toggle({[("Title")]=("Up/Down buttons (mobile)");
[("Desc")]=("On-screen ▲ ▼ while flying, instead of Q/E");
[("Value")]=C[("FlyBtns")],[("Callback")]=
function(f)C[("FlyBtns")]=f s()
if x[("active")]then x[("mkButtons")]()
end
end})
local E=f:Section({[("Title")]=("Speed System"),[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})
local Y=E:Group({})t[("SpeedEnabled")]=Y:Toggle({[("Title")]=("Enable Speed");
[("Value")]=C[("SpeedEnabled")],[("Callback")]=
function(f)W(f)
end})Y:Space()Z[("Kb")](Y,{[("Title")]=("Speed Key"),[("Value")]=C[("SpeedBind")],[("Callback")]=
function(f)C[("SpeedBind")]=f s()
end})E:Slider({[("Title")]=("Walk Speed");
[("Step")]=2,[("Value")]={[("Min")]=16;
[("Max")]=70;
[("Default")]=C[("WalkSpeed")]};
[("Callback")]=
function(f)C[("WalkSpeed")]=f s()
if C[("SpeedEnabled")]then
local c=l[("Character")]
local I=c and c:FindFirstChildOfClass(("Humanoid"))
if I then I[("WalkSpeed")]=f
end
end
end})
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Other");
[("Icon")]=("gift")})
local c=f:Section({[("Title")]=("Misc Features"),[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=true})
local I=c:Group({})t[("InfJumpEnabled")]=I:Toggle({[("Title")]=("Enable Infinite Jump"),[("Value")]=C[("InfJumpEnabled")],[("Callback")]=
function(f)Q(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Inf Jump Key"),[("Value")]=C[("InfJumpBind")],[("Callback")]=
function(f)C[("InfJumpBind")]=f s()
end})
local E=c:Group({})t[("NoclipEnabled")]=E:Toggle({[("Title")]=("Enable Noclip"),[("Value")]=C[("NoclipEnabled")];
[("Callback")]=
function(f)N(f)
end})E:Space()Z[("Kb")](E,{[("Title")]=("Noclip Key");
[("Value")]=C[("NoclipBind")];
[("Callback")]=
function(f)C[("NoclipBind")]=f s()
end})t[("AutoLootEnabled")]=c:Toggle({[("Title")]=("Auto Loot");
[("Desc")]=("Skip the reward screen"),[("Value")]=C[("AutoLootEnabled")];
[("Callback")]=
function(f)C[("AutoLootEnabled")]=f s()
end})c:Button({[("Title")]=("Reset Loot Stats"),[("Icon")]=("rotate-ccw");
[("Justify")]=("Center");
[("Callback")]=
function()(getgenv())[("kw_loot")]={[("coins")]=0;
[("xp")]=0,[("items")]={}}
end})
local b=f:Section({[("Title")]=("Loot farmed");
[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})t[("LootStatsPar")]=b:Paragraph({[("Title")]=("Total"),[("Desc")]=("Nothing yet")})
local d=1
local
function o(f,c)
local I=t[("LootStatsPar")]
if c~=d then
local E,Y=pcall(
function()
return b:Paragraph({[("Title")]=("Total"),[("Desc")]=f})
end)
if E and Y then
if I then pcall(
function()I:Destroy()
end)
end t[("LootStatsPar")]=Y d=c
return
end
end
if I then pcall(
function()I:SetDesc(f)
end)
end
end task[("spawn")](
function()
local f=V..("/lootstats.json")
local c=getgenv()
if type(c[("kw_loot")])~=("table")then c[("kw_loot")]={[("coins")]=0,[("xp")]=0;
[("items")]={}}pcall(
function()
if isfile(f)then
local I=Y:JSONDecode(readfile(f))
if type(I)==("table")and type(I[("items")])==("table")then c[("kw_loot")]={[("coins")]=tonumber(I[("coins")])or 0;
[("xp")]=tonumber(I[("xp")])or 0;
[("items")]=I[("items")]}
end
end
end)
end
local I pcall(
function()I=require(((F:WaitForChild(("Inventory_Engine"),30)):WaitForChild(("Modules"),30)):WaitForChild(("ItemRegistry"),30))
end)
local
function E(f)
local c,E=pcall(
function()
return I and(I[f]and I[f][("Display")])
end)
if c and(type(E)==("string")and E~=(""))then
return E
end
return tostring(f)
end
local
function b(f)
local c=(((tostring(math[("floor")](tonumber(f)or 0))):reverse()):gsub(("(%d%d%d)"),("%1,"))):reverse()
return(c:gsub(("^,"),("")))
end
local l=true
local d,X={},{}
local
function D(f,c,I)
local E=f[c]
if E and(os[("clock")]()-E[("t")]<120 and E[("n")]>0)then
local f=math[("min")](E[("n")],I)E[("n")]=E[("n")]-f
return f
end
return 0
end
local
function M(f,c,I)
local E=f[c]
if not E or os[("clock")]()-E[("t")]>=120 then E={[("n")]=0,[("t")]=0}f[c]=E
end E[("n")]=E[("n")]+I E[("t")]=os[("clock")]()
end
local
function p(f,I)
local E=c[("kw_loot")]E[("items")][f]=((tonumber(E[("items")][f])or 0))+I l=true
end pcall(
function()
local f=((F:WaitForChild(("Reward_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("ShowRewardPopup"),30)f[("OnClientEvent")]:Connect(
function(f)
if type(f)~=("table")then
return
end
for f,I in ipairs(f)do
if type(I)==("table")then
local f=c[("kw_loot")]
local E=tonumber(I[("Amount")])or 1
if I[("Kind")]==("Coins")then f[("coins")]=((tonumber(f[("coins")])or 0))+E l=true
elseif I[("Kind")]==("XP")then f[("xp")]=((tonumber(f[("xp")])or 0))+math[("max")](E,tonumber(I[("Boosted")])or 0)l=true
elseif((I[("Kind")]==("Item")or I[("Kind")]==("Weapon")))and I[("Id")]then
local f=tostring(I[("Id")])
local c=E-D(X,f,E)
if c>0 then p(f,c)M(d,f,c)
end
end
end
end
end)
end)pcall(
function()
local f=((F:WaitForChild(("UI_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("NewItemPickup"),30)f[("OnClientEvent")]:Connect(
function(f)
if type(f)~=("table")then
return
end
if f[("id")]then f={f}
end
for f,c in ipairs(f)do
if type(c)==("table")and c[("id")]then
local f=tostring(c[("id")])
local I=tonumber(c[("count")])or 1
local E=I-D(d,f,I)
if E>0 then p(f,E)M(X,f,E)
end
end
end
end)
end)
local s,a=nil,0
while task[("wait")](1)do
local I=c[("kw_loot")]
if I~=s then s=I l=true
end
if l then l=false
local c={}
if((tonumber(I[("coins")])or 0))>0 then c[#c+1]=("Coins: ")..b(I[("coins")])
end
if((tonumber(I[("xp")])or 0))>0 then c[#c+1]=("XP: ")..b(I[("xp")])
end
local F={}
for f,c in pairs(I[("items")])do F[#F+1]={E(f);
tonumber(c)or 0}
end table[("sort")](F,
function(f,c)
if f[2]~=c[2]then
return f[2]>c[2]
end
return f[1]<c[1]
end)
for f=1,math[("min")](#F,25),1 do c[#c+1]=F[f][1]..((" x")..b(F[f][2]))
end
if#F>25 then c[#c+1]=("... +")..((#F-25)..(" more"))
end
local d=#c>0 and table[("concat")](c,("\
"))or ("Nothing yet")o(d,math[("max")](#c,1))
if os[("clock")]()-a>5 then a=os[("clock")]()pcall(
function()
if not isfolder(V)then makefolder(V)
end writefile(f,Y:JSONEncode(I))
end)
else l=true
end
end
end
end)task[("spawn")](
function()
local f,c=pcall(
function()
local f=F:WaitForChild(("Reward_Engine"),30)
local c=f and f:WaitForChild(("Modules"),30)
local I=c and c:WaitForChild(("RewardScreen"),30)
return I and require(I)
end)
local I=getgenv()
if I[("kw_rewardHook")]then
return
end
if not f or type(c)~=("table")or type(c[("Show")])~=("function")then I[("kw_rewardHook")]=true task[("spawn")](
function()
local f=l:WaitForChild(("PlayerGui"),30)
local c=f and f:WaitForChild(("RewardScreen"),30)
if not((c and c:IsA(("ScreenGui"))))then
return
end
local I=game:GetService(("VirtualInputManager"))
local E={{.5;
.5};
{.5;
.92},{.08,.92},{.92,.08}}
local Y,F=0,0
while task[("wait")](.1)do
if C[("AutoLootEnabled")]and c[("Enabled")]then
if os[("clock")]()-F>.3 then F=os[("clock")]()Y=Y%#E+1 pcall(
function()
local f=workspace[("CurrentCamera")][("ViewportSize")]
local c,F=f[("X")]*E[Y][1],f[("Y")]*E[Y][2]I:SendMouseButtonEvent(c,F,0,true,game,0)I:SendMouseButtonEvent(c,F,0,false,game,0)
end)
end
else F=0
end
end
end)
return
end I[("kw_rewardHook")]=true
local E=c[("Show")]
local
function Y(f,c,I)
if C[("AutoLootEnabled")]and(type(I)==("table")and I[("pages")])then task[("delay")](.25,
function()
if type(f)==("table")then
for f,I in ipairs(f)do
if typeof(I)==("Instance")and I:IsA(("GuiObject"))then
local f=false
if c then f=pcall(c,I)
end
if not f then pcall(
function()I:Destroy()
end)
end
end
end
end
end)
return true
end
return false
end
local b=false
if type(hookfunction)==("function")then pcall(
function()
local f f=hookfunction(E,
function(c,I,E)
if Y(c,I,E)then
return
end
return f(c,I,E)
end)b=type(f)==("function")
end)
end
if not b then pcall(
function()c[("Show")]=
function(f,c,I)
if Y(f,c,I)then
return
end
return E(f,c,I)
end
end)
end
end)
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Inventory"),[("Icon")]=("backpack")})
local c={[("Common")]={("Leather Helmet"),("Leather Leggings");
("Leather Boots");
("Leather ChestPlate"),("Basic Katana"),("Basic Dagger");
("Basic Axe");
("Basic Great Axe"),("Basic Great Sword");
("Basic Hammer"),("Basic Scythe"),("Basic Spear"),("Basic Twinblade Axe");
("Primal Axe")},[("Rare")]={("Iron Helmet"),("Iron Leggings"),("Iron Boots");
("Iron ChestPlate"),("Gold Helmet");
("Gold Leggings");
("Gold Boots"),("Gold ChestPlate"),("Emerald Helmet");
("Emerald ChestPlate");
("Emerald Leggings"),("Emerald Boots");
("Ruby Helmet"),("Ruby ChestPlate"),("Ruby Leggings"),("Ruby Boots");
("Diamond Helmet"),("Diamond ChestPlate");
("Diamond Leggings"),("Diamond Boots"),("Diamond Sword"),("Emerald Hammer"),("Ruby Sword"),("Ruby Spear");
("Ruby Twinblade Axe"),("Rune Sword"),("Quartz Hammer"),("Hunter Spear")},[("Epic")]={("Rune Helmet"),("Rune Leggings");
("Rune Boots");
("Rune ChestPlate"),("Jungle Helmet"),("Jungle ChestPlate"),("Jungle Leggings");
("Jungle Boots"),("Dark Helmet");
("Dark ChestPlate"),("Dark Leggings");
("Dark Boots"),("Sea Helmet");
("Sea ChestPlate"),("Sea Leggings");
("Sea Boots");
("Jungle Great Sword"),("Jungle Hammer");
("Dark Dagger");
("Dark Axe");
("Sea Spear");
("Sea Twinblade Axe");
("Phantom Katana"),("Rune Greatsword"),("Venom Dagger");
("Potion Spear")};
[("Legendary")]={("Spider ChestPlate"),("Spider Helmet");
("Spider Leggings");
("Spider Boots"),("Cobra Helmet"),("Cobra ChestPlate");
("Cobra Leggings"),("Cobra Boots");
("Soul Helmet");
("Soul ChestPlate"),("Soul Leggings"),("Soul Boots"),("Cursed Helmet");
("Cursed ChestPlate"),("Cursed Leggings"),("Cursed Boots");
("Crab Helmet"),("Crab ChestPlate"),("Crab Leggings");
("Crab Boots");
("Cobra Spear");
("Cursed Sword"),("Cursed Greataxe");
("Crab Katana");
("Crab Spear"),("Amethyst Sword"),("Spider Dagger"),("Coral Axe"),("Royal Axe")},[("Godly")]={("Chicken Crown");
("Vampire Bat Helmet");
("Vampire Bat ChestPlate"),("Vampire Bat Leggings"),("Vampire Bat Boots");
("Cobra Twinblade Axe");
("Crab Hammer"),("Bat Greataxe");
("Anchor Blade");
("Coffin Blade");
("Soul Scythe")}}
local I={("Common"),("Rare");
("Epic"),("Legendary");
("Godly")}
local E={}
for f,I in ipairs(I)do
for f,c in ipairs(c[I])do E[c]=true
end
end
local Y={}
if type(C[("AutoSellItems")])==("table")then
for f,c in pairs(C[("AutoSellItems")])do c=tostring(c)
if E[c]then Y[c]=true
end
end
end
local
function F()
local f={}
for c in pairs(Y)do f[#f+1]=c
end table[("sort")](f)C[("AutoSellItems")]=f
end F()
local b=f:Section({[("Title")]=("Auto Sell");
[("Box")]=true;
[("BoxBorder")]=true,[("Opened")]=true})b:Paragraph({[("Title")]=("How it works");
[("Desc")]=("Sells the weapons/armor you tick below (never equipped, hotbar, locked or favorited). Starts when you have N or more of them, or when free slots run low. Sells where you stand and never moves the character. If the server refuses, it retries in 60 s. Lists contain only items that drop from mobs and bosses.")})t[("AutoSellOn")]=b:Toggle({[("Title")]=("Auto Sell"),[("Value")]=C[("AutoSellOn")]==true,[("Callback")]=
function(f)C[("AutoSellOn")]=f s()
if Z[("SellInit")]then Z[("SellInit")](f)
end
end})
for f,I in ipairs(I)do
local l,d=c[I],{}
for f,c in ipairs(l)do
if Y[c]then d[#d+1]=c
end
end
if#l>0 then b:Dropdown({[("Title")]=I..((" (")..(#l..(")"))),[("Values")]=l,[("Value")]=d;
[("Multi")]=true,[("AllowNone")]=true;
[("Callback")]=
function(f)
for f,c in ipairs(l)do Y[c]=nil
end
if type(f)==("table")then
for f,c in pairs(f)do
if type(c)==("table")then c=c[("Title")]or c[("Name")]or c[("Value")]
end c=tostring(c)
if E[c]then Y[c]=true
end
end
end F()s()
end})
end
end b:Slider({[("Title")]=("Sell when items to sell >="),[("Step")]=1;
[("Value")]={[("Min")]=1;
[("Max")]=50;
[("Default")]=math[("clamp")](tonumber(C[("AutoSellMin")])or 5,1,50)};
[("Callback")]=
function(f)C[("AutoSellMin")]=f s()
end})b:Slider({[("Title")]=("Sell when free slots <=");
[("Step")]=1;
[("Value")]={[("Min")]=0,[("Max")]=20;
[("Default")]=math[("clamp")](tonumber(C[("AutoSellFree")])or 3,0,20)};
[("Callback")]=
function(f)C[("AutoSellFree")]=f s()
end})b:Button({[("Title")]=("Sell now"),[("Icon")]=("coins");
[("Justify")]=("Center"),[("Callback")]=
function()
if Z[("SellNow")]then Z[("SellNow")]()
end
end})
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](dd,{[("Title")]=("Collect"),[("Icon")]=("candy-cane")})
local c=f:Section({[("Title")]=("Auto Collect");
[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})
local I=c:Group({})t[("AutoCollectEnabled")]=I:Toggle({[("Title")]=("Enable Auto Collect"),[("Value")]=C[("AutoCollectEnabled")],[("Callback")]=
function(f)R(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Auto Collect Key");
[("Value")]=C[("AutoCollectBind")];
[("Callback")]=
function(f)C[("AutoCollectBind")]=f s()
end})c:Toggle({[("Title")]=("Collect all items"),[("Desc")]=("Ignores the filter");
[("Value")]=C[("CollectAll")],[("Callback")]=
function(f)C[("CollectAll")]=f s()
end})c:Slider({[("Title")]=("Pickup Radius"),[("Step")]=1,[("Value")]={[("Min")]=2;
[("Max")]=50,[("Default")]=C[("CollectRadius")]};
[("Callback")]=
function(f)C[("CollectRadius")]=f s()
end})do
local f=c:Group({})f:Toggle({[("Title")]=("Extended range");
[("Desc")]=("Beyond prompt range (test)");
[("Value")]=C[("CollectIgnoreRange")];
[("Callback")]=
function(f)C[("CollectIgnoreRange")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Walk to drops (optional)"),[("Value")]=C[("CollectWalk")];
[("Callback")]=
function(f)C[("CollectWalk")]=f s()
end})
end c:Slider({[("Title")]=("Walk Radius"),[("Step")]=5,[("Value")]={[("Min")]=10,[("Max")]=120;
[("Default")]=C[("CollectWalkRadius")]};
[("Callback")]=
function(f)C[("CollectWalkRadius")]=f s()
end})
local E=f:Section({[("Title")]=("Dungeon room sweep");
[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=false})E:Toggle({[("Title")]=("Collect drops before leaving a room"),[("Value")]=C[("SweepEnabled")];
[("Callback")]=
function(f)C[("SweepEnabled")]=f s()
end})E:Slider({[("Title")]=("Search radius"),[("Step")]=5;
[("Value")]={[("Min")]=10;
[("Max")]=200,[("Default")]=C[("SweepRadius")]},[("Callback")]=
function(f)C[("SweepRadius")]=f s()
end})E:Slider({[("Title")]=("Wait for drops to land (sec)");
[("Step")]=1;
[("Value")]={[("Min")]=0,[("Max")]=8;
[("Default")]=C[("SweepGrace")]},[("Callback")]=
function(f)C[("SweepGrace")]=f s()
end})E:Slider({[("Title")]=("Max sweep time per room (sec)");
[("Step")]=5,[("Value")]={[("Min")]=5,[("Max")]=90;
[("Default")]=C[("SweepMaxTime")]},[("Callback")]=
function(f)C[("SweepMaxTime")]=f s()
end})
local Y=f:Section({[("Title")]=("Item Filter"),[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})Y:Dropdown({[("Title")]=("Whole categories");
[("Values")]={("Material");
("Consumable"),("Armor");
("Weapon")},[("Value")]=(#C[("CollectKinds")]>0)and C[("CollectKinds")]or nil;
[("Multi")]=true,[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I[("Title")]or I[("Name")]or I[("Value")]
end
if I~=nil then table[("insert")](c,tostring(I))
end
end
end C[("CollectKinds")]=c s()
end})
local
function F(c,I)
local E,Y={},{}
for f,I in ipairs(H)do
if I[("kind")]==c then table[("insert")](E,I[("name")])Y[I[("id")]]=true
end
end
local F=f:Section({[("Title")]=("%s (%d)"):format(I,#E),[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=false})
local b={}
for f,c in ipairs(C[("CollectItems")])do
if Y[c]then table[("insert")](b,g(c))
end
end F:Dropdown({[("Title")]=I;
[("Values")]=E;
[("Value")]=(#b>0)and b or nil;
[("Multi")]=true;
[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
for f,I in ipairs(C[("CollectItems")])do
if not Y[I]then table[("insert")](c,I)
end
end
for f,I in ipairs(h(f))do table[("insert")](c,I)
end C[("CollectItems")]=c s()
end})
end F(("Material"),("Materials"))F(("Consumable"),("Consumables"))
for f,c in ipairs(H)do
if c[("kind")]==("Chest")then F(("Chest"),("Chests"))break
end
end do
local c={{[("t")]=("Sword"),[("title")]=("Swords")},{[("t")]=("GreatSword"),[("title")]=("Great Swords")};
{[("t")]=("Katana"),[("title")]=("Katanas")},{[("t")]=("Dagger");
[("title")]=("Daggers")};
{[("t")]=("Axe");
[("title")]=("Axes")};
{[("t")]=("GreatAxe"),[("title")]=("Great Axes")},{[("t")]=("TwinbladeAxe");
[("title")]=("Twinblade Axes")},{[("t")]=("Hammer");
[("title")]=("Hammers")};
{[("t")]=("Scythe"),[("title")]=("Scythes")};
{[("t")]=("Spear");
[("title")]=("Spears")},{[("t")]=("Bow"),[("title")]=("Bows")}}
local I=0
for f,c in ipairs(H)do
if c[("kind")]==("Weapon")then I=I+1
end
end
local E=f:Section({[("Title")]=("Weapons (%d)"):format(I);
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})
local Y=true
for f,c in ipairs(c)do
local I,F={},{}
for f,E in ipairs(H)do
if E[("kind")]==("Weapon")and E[("wtype")]==c[("t")]then table[("insert")](I,E[("name")])F[E[("id")]]=true
end
end
if#I>0 then Y=false
local f={}
for c,I in ipairs(C[("CollectItems")])do
if F[I]then table[("insert")](f,g(I))
end
end E:Dropdown({[("Title")]=("%s (%d)"):format(c[("title")],#I),[("Values")]=I,[("Value")]=(#f>0)and f or nil,[("Multi")]=true,[("AllowNone")]=true,[("Callback")]=
function(f)
local c={}
for f,I in ipairs(C[("CollectItems")])do
if not F[I]then table[("insert")](c,I)
end
end
for f,I in ipairs(h(f))do table[("insert")](c,I)
end C[("CollectItems")]=c s()
end})
end
end
end do
local c={}
for f,I in ipairs(q)do table[("insert")](c,z[I])
end
local I=f:Section({[("Title")]=("Armor (%d sets)"):format(#c);
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})
local E={}
for f,c in ipairs(C[("CollectArmorSets")])do
if z[c]then table[("insert")](E,z[c])
end
end I:Dropdown({[("Title")]=("Armor sets");
[("Values")]=c,[("Value")]=(#E>0)and E or nil,[("Multi")]=true;
[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I[("Title")]or I[("Name")]or I[("Value")]
end
local E=I~=nil and y[tostring(I)]
if E then table[("insert")](c,E)
end
end
end C[("CollectArmorSets")]=c s()
end})I:Dropdown({[("Title")]=("Pieces (empty = all)"),[("Values")]={("Helmet"),("ChestPlate");
("Leggings"),("Boots")},[("Value")]=(#C[("CollectArmorPieces")]>0)and C[("CollectArmorPieces")]or nil;
[("Multi")]=true,[("AllowNone")]=true,[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I[("Title")]or I[("Name")]or I[("Value")]
end
if I~=nil then table[("insert")](c,tostring(I))
end
end
end C[("CollectArmorPieces")]=c s()
end})
end
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](
function()
return Z[("fold")](("Halloween"),("ghost"))
end,{[("Title")]=("Dungeon Pumpkin"),[("Icon")]=("skull")})
local c=f:Section({[("Title")]=("Dungeon Auto Farm"),[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})c:Paragraph({[("Title")]=("Before you start");
[("Desc")]=("Enter the first room yourself; the farm starts inside.")})
local I=c:Group({})t[("DFEnabled")]=I:Toggle({[("Title")]=("Enable Dungeon Farm"),[("Value")]=C[("DFEnabled")];
[("Callback")]=
function(f)bd(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Dungeon Farm Key"),[("Value")]=C[("DFBind")],[("Callback")]=
function(f)C[("DFBind")]=f s()
end})
local E=f:Section({[("Title")]=("Heights"),[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=false})do
local f=E:Group({})f:Toggle({[("Title")]=("Separate heights for bosses");
[("Value")]=C[("DFBossHeights")];
[("Callback")]=
function(f)C[("DFBossHeights")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Relative height");
[("Desc")]=("Measured from the enemy, not the floor"),[("Value")]=C[("DFRelTarget")];
[("Callback")]=
function(f)C[("DFRelTarget")]=f s()
end})
end
local Y={}
local F={{[("key")]=("DFHeight1"),[("title")]=("Default / between waves")};
{[("key")]=("DFHeightCrow");
[("title")]=("Zombie Crow")};
{[("key")]=("DFHeightBat"),[("title")]=("Vampire Bat")};
{[("key")]=("DFHeightMimic"),[("title")]=("Mimic Chest")};
{[("key")]=("DFHeightWraith"),[("title")]=("Wraith (ghost)")}}
local b,l={},{}
for f,c in ipairs(F)do b[c[("title")]]=c[("key")]table[("insert")](l,c[("title")])Y[c[("key")]]=E:Slider({[("Title")]=c[("title")],[("Step")]=1,[("Value")]={[("Min")]=-10,[("Max")]=20,[("Default")]=r(C[c[("key")]])},[("Callback")]=
function(f)C[c[("key")]]=f s()
end})
end
local d=f:Section({[("Title")]=("Boss heights"),[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})
local o={{[("key")]=("DFHeight2"),[("title")]=("Boss 1 · Pumpkin Golem")},{[("key")]=("DFHeight3");
[("title")]=("Boss 2 · Headless Horseman")},{[("key")]=("DFHeight4");
[("title")]=("Boss 3 · Living Pumpkin")}}
for f,c in ipairs(o)do d:Slider({[("Title")]=c[("title")];
[("Step")]=1;
[("Value")]={[("Min")]=-10;
[("Max")]=20,[("Default")]=r(C[c[("key")]])};
[("Callback")]=
function(f)C[c[("key")]]=f s()
end})
end
local V=f:Section({[("Title")]=("Target priority (1 = first)");
[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=false})
local X={{[("key")]=("DFPrioCrow");
[("title")]=("Zombie Crow")},{[("key")]=("DFPrioBat"),[("title")]=("Vampire Bat")};
{[("key")]=("DFPrioMimic");
[("title")]=("Mimic Chest")},{[("key")]=("DFPrioWraith"),[("title")]=("Wraith (ghost)")}}
for f,c in ipairs(X)do V:Slider({[("Title")]=c[("title")];
[("Step")]=1;
[("Value")]={[("Min")]=1,[("Max")]=4,[("Default")]=math[("clamp")](tonumber(C[c[("key")]])or f,1,4)},[("Callback")]=
function(f)C[c[("key")]]=f s()
end})
end
local D=f:Section({[("Title")]=("Options"),[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})do
local f=D:Group({})f:Toggle({[("Title")]=("Lie flat"),[("Desc")]=("Body horizontal, weapon down"),[("Value")]=C[("DFProne")],[("Callback")]=
function(f)C[("DFProne")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Face the enemy"),[("Value")]=C[("DFFace")];
[("Callback")]=
function(f)C[("DFFace")]=f s()
end})
end do
local f=D:Group({})f:Toggle({[("Title")]=("Noclip while farming"),[("Value")]=C[("DFNoclip")],[("Callback")]=
function(f)C[("DFNoclip")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Unstick"),[("Desc")]=("Dive if no damage for 7 s"),[("Value")]=C[("DFUnstick")],[("Callback")]=
function(f)C[("DFUnstick")]=f s()
end})
end do
local f=D:Group({})f:Toggle({[("Title")]=("Auto repeat dungeon");
[("Value")]=C[("DFAutoRepeat")],[("Callback")]=
function(f)C[("DFAutoRepeat")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Also repeat after defeat"),[("Value")]=C[("DFRetryDefeat")];
[("Callback")]=
function(f)C[("DFRetryDefeat")]=f s()
end})
end
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](
function()
return Z[("fold")](("Farm"),("swords"))
end,{[("Title")]=("Dungeon Dark"),[("Icon")]=("ghost")})
local c=f:Section({[("Title")]=("Dark Dungeon Auto Farm"),[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})c:Paragraph({[("Title")]=("Before you start");
[("Desc")]=("Enter the first room yourself; the farm starts inside.")})
local I=c:Group({})t[("DKEnabled")]=I:Toggle({[("Title")]=("Enable Dark Dungeon Farm"),[("Value")]=C[("DKEnabled")];
[("Callback")]=
function(f)Yd(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Dark Dungeon Farm Key");
[("Value")]=C[("DKBind")],[("Callback")]=
function(f)C[("DKBind")]=f s()
end})c:Slider({[("Title")]=("Fly speed");
[("Desc")]=("Whole dungeon");
[("Step")]=1;
[("Value")]={[("Min")]=5,[("Max")]=40,[("Default")]=math[("clamp")](tonumber(C[("DKSpeed")])or 35,5,40)};
[("Callback")]=
function(f)C[("DKSpeed")]=f s()
end})
local
function E(c,I)
local E=f:Section({[("Title")]=c;
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=true})E:Slider({[("Title")]=("Height");
[("Step")]=1;
[("Value")]={[("Min")]=-10;
[("Max")]=20,[("Default")]=Fd(C[I])};
[("Callback")]=
function(f)C[I]=f s()
end})
end E(("Shadow Dog"),("DKHeightDog"))E(("Jumping Spider"),("DKHeightSpider"))E(("Hellhound"),("DKHeightHound"))E(("Boss · Voodoo Doll"),("DKHeightBoss"))
local Y=f:Section({[("Title")]=("Voodoo Effigy (death doll)"),[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=false})Y:Toggle({[("Title")]=("Auto break my Effigy"),[("Value")]=C[("DKEffigy")];
[("Callback")]=
function(f)C[("DKEffigy")]=f s()
end})Y:Slider({[("Title")]=("Height above Effigy");
[("Step")]=1,[("Value")]={[("Min")]=-10;
[("Max")]=20;
[("Default")]=Fd(C[("DKHeightEffigy")])};
[("Callback")]=
function(f)C[("DKHeightEffigy")]=f s()
end})
local F=f:Section({[("Title")]=("Options"),[("Box")]=true;
[("BoxBorder")]=true,[("Opened")]=true})do
local f=F:Group({})f:Toggle({[("Title")]=("Relative height"),[("Desc")]=("Measured from the enemy, not the floor"),[("Value")]=C[("DKRelTarget")],[("Callback")]=
function(f)C[("DKRelTarget")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Lie flat");
[("Desc")]=("Body horizontal, weapon down");
[("Value")]=C[("DKProne")];
[("Callback")]=
function(f)C[("DKProne")]=f s()
end})
end do
local f=F:Group({})f:Toggle({[("Title")]=("Face the enemy"),[("Value")]=C[("DKFace")],[("Callback")]=
function(f)C[("DKFace")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Noclip while farming"),[("Value")]=C[("DKNoclip")],[("Callback")]=
function(f)C[("DKNoclip")]=f s()
end})
end do
local f=F:Group({})f:Toggle({[("Title")]=("Auto advance"),[("Desc")]=("Fly through the opened door");
[("Value")]=C[("DKAutoAdvance")],[("Callback")]=
function(f)C[("DKAutoAdvance")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Auto repeat dungeon"),[("Value")]=C[("DKAutoRepeat")],[("Callback")]=
function(f)C[("DKAutoRepeat")]=f s()
end})
end F:Toggle({[("Title")]=("Also repeat after defeat"),[("Value")]=C[("DKRetryDefeat")];
[("Callback")]=
function(f)C[("DKRetryDefeat")]=f s()
end})
end))()
end task[("wait")]()do((
function()
local f=Z[("mkTab")](
function()
return Z[("fold")](("Farm"),("swords"))
end,{[("Title")]=("Heroes");
[("Icon")]=("wand")})
local c=f:Section({[("Title")]=("Archmage Vex Auto Kill"),[("Box")]=true;
[("BoxBorder")]=true,[("Opened")]=true})
local I=c:Group({})t[("VXEnabled")]=I:Toggle({[("Title")]=("Enable Vex Farm"),[("Value")]=C[("VXEnabled")],[("Callback")]=
function(f)cd(f)
end})I:Space()Z[("Kb")](I,{[("Title")]=("Vex Farm Key"),[("Value")]=C[("VXBind")];
[("Callback")]=
function(f)C[("VXBind")]=f s()
end})c:Toggle({[("Title")]=("Auto repeat"),[("Desc")]=("Place Rift Key when Vex is gone");
[("Value")]=C[("VXAutoRift")];
[("Callback")]=
function(f)C[("VXAutoRift")]=f s()
end})c:Slider({[("Title")]=("Height above Vex");
[("Step")]=1,[("Value")]={[("Min")]=0,[("Max")]=10;
[("Default")]=Id(C[("VXHeight")])};
[("Callback")]=
function(f)C[("VXHeight")]=f s()
end})c:Slider({[("Title")]=("Fly speed"),[("Step")]=1;
[("Value")]={[("Min")]=5,[("Max")]=20;
[("Default")]=math[("clamp")](tonumber(C[("VXSpeed")])or 20,5,20)};
[("Callback")]=
function(f)C[("VXSpeed")]=f s()
end})do
local f=c:Group({})f:Toggle({[("Title")]=("Starfall escape");
[("Desc")]=("Fly to a safe zone if the channel isn't broken in time"),[("Value")]=C[("VXSafe")],[("Callback")]=
function(f)C[("VXSafe")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Lie flat"),[("Desc")]=("Body horizontal, weapon down");
[("Value")]=C[("VXProne")],[("Callback")]=
function(f)C[("VXProne")]=f s()
end})
end c:Toggle({[("Title")]=("Face the boss");
[("Value")]=C[("VXFace")];
[("Callback")]=
function(f)C[("VXFace")]=f s()
end})
local E=f:Section({[("Title")]=("Captain Blackpowder Auto Kill"),[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=true})E:Paragraph({[("Title")]=("Before you start");
[("Desc")]=("Start the fight yourself (quest, level 300+). Once the Captain is on the ship the script flies above him. Use Auto Heal with Castle only turned off.")})
local Y=E:Group({})t[("CPEnabled")]=Y:Toggle({[("Title")]=("Enable Captain Auto Kill"),[("Value")]=C[("CPEnabled")],[("Callback")]=
function(f)Ed(f)
end})Y:Space()Z[("Kb")](Y,{[("Title")]=("Captain Auto Kill Key");
[("Value")]=C[("CPBind")],[("Callback")]=
function(f)C[("CPBind")]=f s()
end})E:Slider({[("Title")]=("Fly speed"),[("Step")]=1;
[("Value")]={[("Min")]=5;
[("Max")]=30;
[("Default")]=math[("clamp")](tonumber(C[("CPSpeed")])or 20,5,30)},[("Callback")]=
function(f)C[("CPSpeed")]=f s()
end})E:Slider({[("Title")]=("Height above the Captain");
[("Step")]=1;
[("Value")]={[("Min")]=0;
[("Max")]=10,[("Default")]=math[("clamp")](tonumber(C[("CPHeight")])or 8,0,10)},[("Callback")]=
function(f)C[("CPHeight")]=f s()
end})do
local f=E:Group({})f:Toggle({[("Title")]=("Lie flat"),[("Desc")]=("Body horizontal, weapon down");
[("Value")]=C[("CPProne")];
[("Callback")]=
function(f)C[("CPProne")]=f s()
end})f:Space()f:Toggle({[("Title")]=("Face the boss");
[("Value")]=C[("CPFace")],[("Callback")]=
function(f)C[("CPFace")]=f s()
end})
end
end))()
end task[("wait")]()do((
function()
local c=Z[("mkTab")](dd,{[("Title")]=("Settings"),[("Icon")]=("settings")})
local I=c:Section({[("Title")]=("Menu");
[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})Z[("Kb")](I,{[("Title")]=("Menu Toggle Key"),[("Value")]=C[("MenuBind")],[("Callback")]=
function(f)C[("MenuBind")]=f s()pcall(
function()dd:SetToggleKey(Enum[("KeyCode")][f]or Enum[("KeyCode")][("RightControl")])
end)
end})
local E=I:Group({})t[("NotifyEnabled")]=E:Toggle({[("Title")]=("Notifications"),[("Value")]=C[("NotifyEnabled")]~=false,[("Callback")]=
function(f)C[("NotifyEnabled")]=f s()
end})
if not Z[("Mobile")]then E:Space()t[("KeyWidget")]=E:Toggle({[("Title")]=("Keybind widget"),[("Desc")]=("drag to move");
[("Value")]=C[("KeyWidget")]~=false;
[("Callback")]=
function(f)C[("KeyWidget")]=f s()
local c=t[("KW")]
if c and c[("refresh")]then pcall(c[("refresh")])
end
end})
end do
local f=c:Section({[("Title")]=("Winter");
[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})
local I={[("Frost")]=("Frost"),[("Polar")]=("Polar night");
[("Cozy")]=("Cozy")}
local E={[("Frost")]=("Frost");
[("Polar night")]=("Polar");
[("Cozy")]=("Cozy")}t[("WinOn")]=f:Toggle({[("Title")]=("Winter style");
[("Desc")]=("Snow, frost rim, frosted buttons and a winter color theme");
[("Value")]=C[("WinOn")]~=false;
[("Callback")]=
function(f)C[("WinOn")]=f s()
if Z[("GentianInit")]then pcall(Z[("GentianInit")],f)
end
end})f:Dropdown({[("Title")]=("Theme");
[("Values")]={("Frost");
("Polar night");
("Cozy")},[("Value")]=I[C[("WinTheme")]]or ("Polar night");
[("Callback")]=
function(f)
if type(f)==("table")then f=f[("Title")]or f[("Name")]or f[("Value")]
end C[("WinTheme")]=E[tostring(f)]or ("Polar")s()
if C[("WinOn")]~=false and Z[("GentianInit")]then pcall(Z[("GentianInit")],true)
end
end})f:Toggle({[("Title")]=("Cursor snow");
[("Desc")]=("Snow sparkles follow the mouse or finger inside the menu, burst on click or tap"),[("Value")]=C[("WinFx")]~=false,[("Callback")]=
function(f)C[("WinFx")]=f s()
if C[("WinOn")]~=false and Z[("GentianInit")]then pcall(Z[("GentianInit")],true)
end
end})f:Slider({[("Title")]=("Snow amount");
[("Step")]=1,[("Value")]={[("Min")]=0,[("Max")]=40,[("Default")]=math[("clamp")](tonumber(C[("WinSnow")])or 18,0,40)};
[("Callback")]=
function(f)C[("WinSnow")]=f s()
if C[("WinOn")]~=false and Z[("GentianInit")]then pcall(Z[("GentianInit")],true)
end
end})
end
local Y=c:Section({[("Title")]=("ESP"),[("Box")]=true,[("BoxBorder")]=true,[("Opened")]=true})Y:Paragraph({[("Title")]=("Portal ESP");
[("Desc")]=("Outlines the Vex and Abyssor portals through walls. Only portals closer than the distance below are outlined.")})t[("EspPortals")]=Y:Toggle({[("Title")]=("Portal ESP"),[("Value")]=C[("EspPortals")];
[("Callback")]=
function(f)Z[("PortalEsp")](f)
end})
local F=Y:Group({})F:Toggle({[("Title")]=("Vex portal");
[("Desc")]=("green outline by default");
[("Value")]=C[("EspVex")]~=false;
[("Callback")]=
function(f)C[("EspVex")]=f s()
end})F:Space()F:Toggle({[("Title")]=("Abyssor portal");
[("Desc")]=("blue outline by default");
[("Value")]=C[("EspKraken")]~=false,[("Callback")]=
function(f)C[("EspKraken")]=f s()
end})Y:Slider({[("Title")]=("Max distance (studs)");
[("Step")]=50;
[("Value")]={[("Min")]=100,[("Max")]=5000;
[("Default")]=math[("clamp")](tonumber(C[("EspDist")])or 1000,100,5000)};
[("Callback")]=
function(f)C[("EspDist")]=f s()
end})t[("EspArrows")]=Y:Toggle({[("Title")]=("Portal arrows"),[("Desc")]=("Arrows around the crosshair point to the Vex and Abyssor portals, with the distance"),[("Value")]=C[("EspArrows")],[("Callback")]=
function(f)Z[("PortalArrows")](f)
end})Y:Slider({[("Title")]=("Arrow ring radius (px)"),[("Step")]=10,[("Value")]={[("Min")]=40;
[("Max")]=300,[("Default")]=math[("clamp")](tonumber(C[("EspArrowR")])or 90,40,300)},[("Callback")]=
function(f)C[("EspArrowR")]=f s()
end})Y:Slider({[("Title")]=("Arrow max distance (studs)");
[("Desc")]=("Arrows show the portal direction from far away, independent of Max distance above");
[("Step")]=500;
[("Value")]={[("Min")]=500,[("Max")]=20000,[("Default")]=math[("clamp")](tonumber(C[("EspArrowD")])or 15000,500,20000)};
[("Callback")]=
function(f)C[("EspArrowD")]=f s()
end})
local b={[("EspVexCol")]=("36E07A");
[("EspKrakenCol")]=("2F8CFF")}
local
function l(f,c)
local I=((tostring(f or (""))):gsub(("[^%x]"),("")))
if#I~=6 then I=c
end
return I
end
local
function d(f)
return Color3[("fromRGB")](tonumber(f:sub(1,2),16),tonumber(f:sub(3,4),16),tonumber(f:sub(5,6),16))
end
local
function o(f)
return string[("format")](("%02X%02X%02X"),math[("floor")](f[("R")]*255+.5),math[("floor")](f[("G")]*255+.5),math[("floor")](f[("B")]*255+.5))
end
local
function V(f,c,I)
local E=pcall(
function()t[("Col_")..I]=f:Colorpicker({[("Title")]=c,[("Default")]=d(l(C[I],b[I]));
[("Callback")]=
function(f)
if typeof(f)==("Color3")then C[I]=o(f)s()
end
end})
end)
if not E then f:Input({[("Title")]=c..(" (hex RRGGBB)"),[("Value")]=l(C[I],b[I]),[("Placeholder")]=("RRGGBB"),[("Callback")]=
function(f)
local c=(tostring(f or (""))):gsub(("[^%x]"),(""))
if#c==6 then C[I]=c:upper()s()
end
end})
end
end V(Y,("Vex portal outline color"),("EspVexCol"))V(Y,("Abyssor portal outline color"),("EspKrakenCol"))Y:Button({[("Title")]=("Reset ESP colors");
[("Icon")]=("rotate-ccw"),[("Justify")]=("Center");
[("Callback")]=
function()
for f,c in pairs(b)do C[f]=c
local I=t[("Col_")..f]
if I then pcall(
function()
if I[("Set")]then I:Set(d(c))
elseif I[("Update")]then I:Update(d(c))
end
end)
end
end s()f:Notify({[("Title")]=("ESP");
[("Content")]=("Colors reset.");
[("Duration")]=2})
end})
local X=c:Section({[("Title")]=("Config");
[("Box")]=true,[("BoxBorder")]=true;
[("Opened")]=true})
local M=X:Group({})M:Button({[("Title")]=("Save Config"),[("Icon")]=("save"),[("Justify")]=("Center"),[("Callback")]=
function()s()f:Notify({[("Title")]=("Config");
[("Content")]=("Saved.");
[("Duration")]=2})
end})M:Space()M:Button({[("Title")]=("Reset Defaults"),[("Icon")]=("rotate-ccw");
[("Justify")]=("Center");
[("Callback")]=
function()
for f,c in pairs(D)do(getgenv())[f]=c
end s()j(("FlyEnabled"),false)j(("SpeedEnabled"),false)j(("AutoAttackEnabled"),false)j(("AutoCollectEnabled"),false)j(("InfJumpEnabled"),false)j(("NoclipEnabled"),false)j(("AutoLootEnabled"),false)j(("AutoCastEnabled"),false)j(("AntiKnockbackEnabled"),false)j(("CPEnabled"),false)j(("DFEnabled"),false)j(("DKEnabled"),false)
if Z[("PortalEsp")]then pcall(Z[("PortalEsp")],false)
end
if Z[("PortalArrows")]then pcall(Z[("PortalArrows")],false)
end j(("NotifyEnabled"),true)j(("AutoAttackSync"),true)C[("AutoSellOn")]=false j(("AutoSellOn"),false)
if Z[("SellInit")]then pcall(Z[("SellInit")],false)
end j(("KeyWidget"),true)do
local f=t[("KW")]
if f and f[("reset")]then pcall(f[("reset")])
end
end G(false)W(false)L(false)R(false)Q(false)N(false)i(false)Ed(false)bd(false)Yd(false)
if Z[("GentianInit")]then pcall(Z[("GentianInit")],true)
end j(("WinOn"),true)f:Notify({[("Title")]=("Config"),[("Content")]=("Reset to defaults."),[("Duration")]=3})
end})
end))()
end
local
function od(f,c,I,Y,F,b,d)
local o={}
local V,X=pcall(
function()
local V=game:GetService(("CoreGui"))
local X=Instance[("new")](("ScreenGui"))X[("Name")]=f X[("ResetOnSpawn")]=false X[("IgnoreGuiInset")]=true X[("DisplayOrder")]=998 pcall(
function()
if syn and syn[("protect_gui")]then syn[("protect_gui")](X)
end
end)pcall(
function()X[("Parent")]=(gethui and gethui())or V
end)
if not X[("Parent")]then X[("Parent")]=l:WaitForChild(("PlayerGui"))
end
local D=math[("clamp")](tonumber(C[c])or Y,.05,1)
local M=math[("clamp")](tonumber(C[I])or F,0,.95)
local p=Instance[("new")](("Frame"))p[("AnchorPoint")]=Vector2[("new")](1,0)p[("Position")]=UDim2[("new")](D,0,M,0)p[("AutomaticSize")]=Enum[("AutomaticSize")][("XY")]p[("Size")]=UDim2[("new")](0,0,0,0)p[("BackgroundColor3")]=Color3[("new")](0,0,0)p[("BackgroundTransparency")]=.4 p[("BorderSizePixel")]=0 p[("Active")]=true p[("Parent")]=X;
(Instance[("new")](("UICorner"),p))[("CornerRadius")]=UDim[("new")](0,6)
local a=Instance[("new")](("UIPadding"))a[("PaddingLeft")]=UDim[("new")](0,8)a[("PaddingRight")]=UDim[("new")](0,8)a[("PaddingTop")]=UDim[("new")](0,5)a[("PaddingBottom")]=UDim[("new")](0,5)a[("Parent")]=p
local t=Instance[("new")](("TextLabel"))t[("AutomaticSize")]=Enum[("AutomaticSize")][("XY")]t[("Size")]=UDim2[("new")](0,0,0,0)t[("BackgroundTransparency")]=1 t[("Font")]=Enum[("Font")][("Code")]t[("TextSize")]=13 t[("RichText")]=true t[("TextXAlignment")]=Enum[("TextXAlignment")][("Left")]t[("TextColor3")]=Color3[("new")](1,1,1)t[("Text")]=("")t[("Parent")]=p
local Z,j,P,L=false,nil,0,0 p[("InputBegan")]:Connect(
function(f)
if f[("UserInputType")]==Enum[("UserInputType")][("MouseButton1")]or f[("UserInputType")]==Enum[("UserInputType")][("Touch")]then Z=true j=Vector2[("new")](f[("Position")][("X")],f[("Position")][("Y")])P=p[("AbsolutePosition")][("X")]+p[("AbsoluteSize")][("X")]L=p[("AbsolutePosition")][("Y")]f[("Changed")]:Connect(
function()
if f[("UserInputState")]==Enum[("UserInputState")][("End")]and Z then Z=false C[c],C[I]=D,M s()
end
end)
end
end)E[("InputChanged")]:Connect(
function(f)
if Z and(j and((f[("UserInputType")]==Enum[("UserInputType")][("MouseMovement")]or f[("UserInputType")]==Enum[("UserInputType")][("Touch")])))then
local c=X[("AbsoluteSize")]
if c[("X")]<1 or c[("Y")]<1 then
return
end D=math[("clamp")]((((P+f[("Position")][("X")])-j[("X")]))/c[("X")],.05,1)M=math[("clamp")]((((L+f[("Position")][("Y")])-j[("Y")]))/c[("Y")],0,.95)p[("Position")]=UDim2[("new")](D,0,M,0)
end
end)
function o.refresh()X[("Enabled")]=C[b]~=false
end
function o.reset()D,M=Y,F C[c],C[I]=D,M p[("Position")]=UDim2[("new")](D,0,M,0)s()
end o[("refresh")]()task[("spawn")](
function()
local f
while task[("wait")](.25)do
local c=d()
if c~=f then f=c t[("Text")]=c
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
return table[("concat")](c,("\
"))
end
if not Z[("Mobile")]then t[("KW")]=od(("kw_keys"),("KeyWidgetX"),("KeyWidgetY"),.99,.35,("KeyWidget"),c)
end
end))()
end E[("InputBegan")]:Connect(
function(f,c)
if c then
return
end
local I=f[("KeyCode")][("Name")]
if I==C[("FlyBind")]and C[("FlyBind")]~=("None")then
local f=not C[("FlyEnabled")]j(("FlyEnabled"),f)G(f)
end
if I==C[("SpeedBind")]and C[("SpeedBind")]~=("None")then
local f=not C[("SpeedEnabled")]j(("SpeedEnabled"),f)Z[("Speed")](f)
end
if I==C[("AutoAttackBind")]and C[("AutoAttackBind")]~=("None")then
local f=not C[("AutoAttackEnabled")]j(("AutoAttackEnabled"),f)Z[("AutoAttack")](f)
end
if I==C[("AutoCollectBind")]and C[("AutoCollectBind")]~=("None")then
local f=not C[("AutoCollectEnabled")]j(("AutoCollectEnabled"),f)Z[("AutoCollect")](f)
end
if I==C[("InfJumpBind")]and C[("InfJumpBind")]~=("None")then
local f=not C[("InfJumpEnabled")]j(("InfJumpEnabled"),f)Z[("InfJump")](f)
end
if I==C[("AutoCastBind")]and C[("AutoCastBind")]~=("None")then
local f=not C[("AutoCastEnabled")]C[("AutoCastEnabled")]=f s()j(("AutoCastEnabled"),f)
end
if I==C[("NoclipBind")]and C[("NoclipBind")]~=("None")then
local f=not C[("NoclipEnabled")]j(("NoclipEnabled"),f)Z[("Noclip")](f)
end
if I==C[("VXBind")]and C[("VXBind")]~=("None")then
local f=not C[("VXEnabled")]j(("VXEnabled"),f)Z[("Vex")](f)
end
if I==C[("DFBind")]and C[("DFBind")]~=("None")then
local f=not C[("DFEnabled")]j(("DFEnabled"),f)Z[("DungeonFarm")](f)
end
if I==C[("DKBind")]and C[("DKBind")]~=("None")then
local f=not C[("DKEnabled")]j(("DKEnabled"),f)Z[("DarkFarm")](f)
end
if I==C[("CPBind")]and C[("CPBind")]~=("None")then
local f=not C[("CPEnabled")]j(("CPEnabled"),f)Z[("Captain")](f)
end
end)task[("defer")](
function()
if C[("FlyEnabled")]and((C[("VXEnabled")]or C[("CPEnabled")]))then m[("flyByFarm")]=true
end
if C[("FlyEnabled")]then k()j(("FlyEnabled"),true)
end
if C[("SpeedEnabled")]then W(true)j(("SpeedEnabled"),true)
end
if C[("AutoAttackEnabled")]then L(true)j(("AutoAttackEnabled"),true)
end
if C[("AutoCollectEnabled")]then R(true)j(("AutoCollectEnabled"),true)
end
if C[("InfJumpEnabled")]then Q(true)j(("InfJumpEnabled"),true)
end
if C[("NoclipEnabled")]then N(true)j(("NoclipEnabled"),true)
end
if C[("AntiKnockbackEnabled")]then i(true)j(("AntiKnockbackEnabled"),true)
end
if C[("WinOn")]~=false and Z[("GentianInit")]then pcall(Z[("GentianInit")],true)j(("WinOn"),true)
end
if C[("AutoSellOn")]and Z[("SellInit")]then pcall(Z[("SellInit")],true)j(("AutoSellOn"),true)
end
if C[("VXEnabled")]then cd(true)j(("VXEnabled"),true)
end
if C[("CPEnabled")]then Ed(true)j(("CPEnabled"),true)
end
if C[("DFEnabled")]then bd(true)j(("DFEnabled"),true)
end
if C[("DKEnabled")]then Yd(true)j(("DKEnabled"),true)
end
if C[("EspPortals")]then Z[("PortalEsp")](true)
end
if C[("EspArrows")]then Z[("PortalArrows")](true)
end
end)
end)(...)
