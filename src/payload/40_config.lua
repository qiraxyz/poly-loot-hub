-- 40_config: default settings table and config persistence
local D={WinOn =true;
[("WinTheme")]=("Polar");
[("WinSnow")]=18;
[("WinFx")]=true,FlyEnabled =false;
[("FlySpeed")]=40;
[("FlyBind")]=("G"),FlyVert =6,FlyBtns =(game:GetService(("UserInputService"))).TouchEnabled ;
[("SpeedEnabled")]=false;
[("WalkSpeed")]=50;
[("SpeedBind")]=("H"),AutoAttackEnabled =false;
[("AutoAttackBind")]=("K");
[("AutoAttackRadius")]=15;
[("AutoAttackSync")]=true,AutoAttackSyncSpeed =1;
[("AutoCollectEnabled")]=false;
[("AutoCollectBind")]=("L"),CollectAll =false,CollectRadius =30;
[("CollectIgnoreRange")]=false,CollectKinds ={};
[("CollectArmorSets")]={};
[("CollectArmorPieces")]={};
[("CollectWalk")]=false;
[("CollectWalkRadius")]=40,CollectItems ={},CollectKnown ={},AntiKnockbackEnabled =false,AntiKnockbackDensity =100;
[("DFEnabled")]=false;
[("DFBind")]=("B"),DFBossHeights =true,DFHeight1 =8;
[("DFHeight2")]=12,DFHeight3 =12,DFHeight4 =12,DFHeightCrow =8;
[("DFHeightBat")]=10,DFHeightMimic =6;
[("DFHeightWraith")]=10;
[("DFPrioCrow")]=1;
[("DFPrioBat")]=2;
[("DFPrioMimic")]=3,DFPrioWraith =4,DFRelTarget =false,DFProne =true,DFFace =true;
[("DFNoclip")]=true;
[("DFAutoRepeat")]=true;
[("DFRetryDefeat")]=false;
[("DFUnstick")]=true,SweepEnabled =true;
[("SweepRadius")]=80,SweepGrace =2;
[("SweepMaxTime")]=30;
[("VXEnabled")]=false;
[("VXBind")]=("None");
[("VXHeight")]=10;
[("VXHeightAir")]=25,VXSpeed =20,VXSafe =true;
[("VXProne")]=true,VXFace =true,VXAutoRift =true;
[("CSkipEnabled")]=false,CSkipDracula =true,CSkipVex =true,CSkipPirate =true;
[("HealEnabled")]=false;
[("HealStart")]=50;
[("HealStop")]=90;
[("HealFood")]={},HealOnlyRun =true;
[("DKEnabled")]=false;
[("DKBind")]=("M"),DKSpeed =35,DKHeightDog =8,DKHeightSpider =8,DKHeightHound =8,DKHeightBoss =12,DKHeightEffigy =3,DKEffigy =true;
[("DKRelTarget")]=false;
[("DKProne")]=true;
[("DKFace")]=true;
[("DKNoclip")]=true,DKAutoAdvance =true,DKAutoRepeat =true,DKRetryDefeat =false,FishEnabled =false;
[("FishBind")]=("Y"),FishAutoCast =true,FishAutoHook =true;
[("FishAutoFight")]=true;
[("FishSkipCard")]=true;
[("FishHookDelay")]=10,CPEnabled =false;
[("CPBind")]=("None");
[("CPSpeed")]=20;
[("CPHeight")]=8,CPProne =true;
[("CPFace")]=true,HideNick =true;
[("FishSilent")]=true,BSEnabled =false;
[("BSBind")]=("None");
[("BSRadius")]=70;
[("BSKingChicken")]=true;
[("BSSpider")]=true,BSCobra =true,BSOwl =true;
[("BSSkullcrab")]=true,BSHeightChicken =10;
[("BSHeightSpider")]=10;
[("BSHeightCobra")]=10,BSHeightOwl =10;
[("BSHeightCrab")]=10,BSSpeed =25;
[("BSSweepSpeed")]=12,BSProne =true;
[("BSFace")]=true;
[("SHBoss")]={("King Chicken")},SHMaxHops =15;
[("SHAutoFarm")]=true;
[("WFRegion")]=("Grasslands"),WFMobPick ={},WFMobH ={};
[("WFMobRadius")]=60;
[("WFMobSpeed")]=25;
[("WFMobMaxAlt")]=0;
[("WFMinAlt")]=4,WFMobSmart =true,MineMode =("Fly"),WFMobTp =true;
[("WFMobHop")]=40,WFMobTpDelay =.25,MineRadius =40;
[("MineOres")]={};
[("MineSpeed")]=25,MineTpDelay =.25,MineWalkSpeed =24;
[("ChopMode")]=("Fly"),ChopRadius =40,ChopSpeed =25;
[("ChopTpDelay")]=.25;
[("ChopWalkSpeed")]=24;
[("MineTpHop")]=40,ChopTpHop =40;
[("WFSmartMove")]=true,MinePickup =true,MineDropWait =.8,ChopPickup =true,ChopDropWait =.8,CookRecipe =("Cake");
[("CookCount")]=1;
[("CookWait")]=1;
[("InfJumpEnabled")]=false;
[("InfJumpBind")]=("J");
[("NoclipEnabled")]=false;
[("NoclipBind")]=("N"),AutoLootEnabled =false,AutoCastEnabled =false,AutoCastRadius =40;
[("AutoCastBind")]=("None"),CastPick ={};
[("TabsOff")]={};
[("LazyTabs")]=true,AutoSellOn =false;
[("AutoSellRarity")]={Common =true;
[("Rare")]=false;
[("Epic")]=false;
[("Legendary")]=false;
[("Godly")]=false};
[("AutoSellItems")]={};
[("AutoSellFree")]=3,AutoSellMin =1;
[("AutoSellPos")]={};
[("ACDaily")]=false;
[("ACPlaytime")]=false,ACInbox =false;
[("MerchBuyOn")]=false,MerchBuyKeys ={},MerchPos ={};
[("StaffWatch")]=true,StaffNotify =true;
[("StaffLeave")]=false;
[("MenuBind")]=("RightControl");
[("NotifyEnabled")]=true;
[("KeyWidget")]=true,KeyWidgetX =.99,KeyWidgetY =.35,BossWidget =true;
[("BossWidgetX")]=.99,BossWidgetY =.55;
[("StaffWidget")]=true,StaffWidgetX =.99,StaffWidgetY =.78;
[("EspPortals")]=false;
[("EspVex")]=true;
[("EspKraken")]=true;
[("EspDist")]=1000,EspVexCol =("36E07A"),EspKrakenCol =("2F8CFF");
[("EspArrows")]=false;
[("EspArrowR")]=90,EspArrowD =15000,BossSignPos ={},MenuW =0;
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
end p=true task.defer (
function()M()
local f={}
for c in pairs(D)do f[c]=(getgenv())[c]
end pcall(
function()writefile(X,Y:JSONEncode(f))
end)task.wait (1)p=false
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
for f,c in ipairs({("DFHeight1"),("DFHeight2"),("DFHeight3"),("DFHeight4")})do(getgenv())[c]=math.clamp (tonumber((getgenv())[c])or 0,-10,20)
end;
(getgenv()).VXHeight =math.clamp (tonumber((getgenv()).VXHeight )or 10,0,10);
(getgenv()).HealStart =math.clamp (tonumber((getgenv()).HealStart )or 50,5,95);
(getgenv()).HealStop =math.clamp (tonumber((getgenv()).HealStop )or 90,10,100)
for f,c in ipairs({("DKHeightDog");
("DKHeightSpider"),("DKHeightHound");
("DKHeightBoss");
("DKHeightEffigy")})do(getgenv())[c]=math.clamp (tonumber((getgenv())[c])or 0,-10,20)
end;
(getgenv()).BSRadius =math.clamp (tonumber((getgenv()).BSRadius )or 70,10,70);
(getgenv()).BSSpeed =math.clamp (tonumber((getgenv()).BSSpeed )or 25,5,40);
(getgenv()).BSSweepSpeed =math.clamp (tonumber((getgenv()).BSSweepSpeed )or 12,3,25);
(getgenv()).SHMaxHops =math.clamp (tonumber((getgenv()).SHMaxHops )or 15,3,40)
for f,c in ipairs({("BSHeightChicken"),("BSHeightSpider");
("BSHeightCobra"),("BSHeightOwl"),("BSHeightCrab")})do(getgenv())[c]=math.clamp (tonumber((getgenv())[c])or 10,-10,20)
end;
(getgenv()).FlySpeed =math.clamp (tonumber((getgenv()).FlySpeed )or 40,5,40);
(getgenv()).FlyVert =math.clamp (tonumber((getgenv()).FlyVert )or 6,1,11);
(getgenv()).WalkSpeed =math.clamp (tonumber((getgenv()).WalkSpeed )or 50,16,70);
(getgenv()).DKSpeed =math.clamp (tonumber((getgenv()).DKSpeed )or 35,5,40);
(getgenv()).VXSpeed =math.clamp (tonumber((getgenv()).VXSpeed )or 20,5,20)
