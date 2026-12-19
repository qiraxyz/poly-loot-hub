-- 40_config: default settings table and config persistence
local D={FlyEnabled =false;
[("FlySpeed")]=40;
[("FlyBind")]=("None"),FlyVert =6,FlyBtns =false;
[("SpeedEnabled")]=false;
[("WalkSpeed")]=50;
[("SpeedBind")]=("None"),AutoAttackEnabled =false;
[("AutoAttackBind")]=("None");
[("AutoAttackRadius")]=15;
[("AutoAttackSync")]=false,AutoAttackSyncSpeed =1,CombatNoHitRespawnEnabled =false,CombatNoHitRespawnTime =45;
[("AutoCollectEnabled")]=false;
[("AutoCollectBind")]=("None"),CollectAll =false,CollectRadius =30;
[("CollectIgnoreRange")]=false,CollectKinds ={};
[("CollectArmorSets")]={};
[("CollectArmorPieces")]={};
[("CollectWalk")]=false;
[("CollectWalkRadius")]=40,CollectItems ={},CollectKnown ={},AntiKnockbackEnabled =false,AntiKnockbackDensity =100;
[("DGEnabled")]=false,DGBind =("None"),DGDungeon =("Auto (Any)"),DGSpeed =35,DGHeight =8,DGRelTarget =false,DGFace =false,DGProne =false,DGNoclip =false,DGBossFirst =false,DGAutoJoin =false,DGAutoContinue =false,DGAutoAgain =false,DGRetryDefeat =false;
[("DEEnabled")]=false,DEBind =("None"),DEDungeon =("Yeti Peak"),DEYetiEnabled =false,DEYetiBind =("None"),DEGrinchFollow =false,DEXmasPath =false,DENutcracker =false,DEXmasWalkSpeed =16,DESpeed =35,DEHeight =8,DEOffset =5,DERelTarget =false,DEFace =false,DEProne =false,DENoclip =false,DEAutoJoin =false,DEAutoContinue =false,DEAutoAgain =false,DERetryDefeat =false,SweepEnabled =false;
[("SweepRadius")]=80,SweepGrace =2;
[("SweepMaxTime")]=30;
[("VXEnabled")]=false;
[("VXBind")]=("None");
[("VXHeight")]=10;
[("VXHeightAir")]=25,VXSpeed =20,VXSafe =false;
[("VXProne")]=false,VXFace =false,VXAutoRift =false;
[("CSkipEnabled")]=false,CSkipDracula =false,CSkipVex =false,CSkipPirate =false;
[("HealEnabled")]=false;
[("HealBind")]=("None"),AutoItemEnabled =false;
[("AutoItemBind")]=("None"),AutoItemDelay =5,AutoItemList ={};
[("HealStart")]=50;
[("HealStop")]=90;
[("HealFood")]={},HealOnlyRun =false,HealRetreat =true,HealRetreatDist =25;
[("DKEnabled")]=false;
[("DKBind")]=("None"),DKSpeed =35,DKHeightDog =8,DKHeightSpider =8,DKHeightHound =8,DKHeightBoss =12,DKHeightEffigy =3,DKEffigy =false;
[("DKRelTarget")]=false;
[("DKProne")]=false;
[("DKFace")]=false;
[("DKNoclip")]=false,DKAutoAdvance =false,DKAutoRepeat =false,DKRetryDefeat =false,FishEnabled =false;
[("FishBind")]=("None"),FishAutoCast =false,FishAutoHook =false;
[("FishAutoFight")]=false;
[("FishSkipCard")]=false;
[("FishHookDelay")]=10,CPEnabled =false;
[("CPBind")]=("None");
[("CPSpeed")]=20;
[("CPHeight")]=8,CPProne =false;
[("CPFace")]=false,HideNick =false;
[("FishSilent")]=false,BSEnabled =false;
[("BSBind")]=("None");
[("BSRadius")]=70;
[("BSKingChicken")]=false;
[("BSSpider")]=false,BSCobra =false,BSOwl =false;
[("BSSkullcrab")]=false,BSHeightChicken =10;
[("BSHeightSpider")]=10;
[("BSHeightCobra")]=10,BSHeightOwl =10;
[("BSHeightCrab")]=10,BSSpeed =25;
[("BSSweepSpeed")]=12,BSProne =false;
[("BSFace")]=false;
[("SHBoss")]={("King Chicken")},SHMaxHops =15;
[("SHAutoFarm")]=false;
[("WFRegion")]=("Grasslands"),WFMobPick ={},WFMobH ={};
[("WFMobRadius")]=60;
[("WFMobSpeed")]=25;
[("WFMobMaxAlt")]=0;
[("WFMinAlt")]=4,WFMobSmart =false,MineMode =("Fly"),WFMobTp =false;
[("WFMobHop")]=40,WFMobTpDelay =.25,MineRadius =40;
[("MineOres")]={};
[("MineSpeed")]=25,MineTpDelay =.25,MineWalkSpeed =24;
[("ChopMode")]=("Fly"),ChopRadius =40,ChopSpeed =25;
[("ChopTpDelay")]=.25;
[("ChopWalkSpeed")]=24;
[("MineTpHop")]=40,ChopTpHop =40;
[("WFSmartMove")]=false,MinePickup =false,MineDropWait =.8,ChopPickup =false,ChopDropWait =.8,CookRecipe =("Cake");
[("CookCount")]=1;
[("CookWait")]=1;
[("InfJumpEnabled")]=false;
[("InfJumpBind")]=("None");
[("NoclipEnabled")]=false;
[("NoclipBind")]=("None"),AutoLootEnabled =false,FixStuckBind =("None"),AutoFixStuckEnabled =false,AutoFixStuckDelay =4,AutoCastEnabled =false,AutoCastRadius =40;
[("AutoCastBind")]=("None"),CastPick ={};
[("AutoDodgeEnabled")]=false,AutoDodgeBind =("None"),AutoDodgeRadius =18,AutoDodgeDist =12,AutoDodgeCooldown =.8;
[("MagnetFarmEnabled")]=false,MagnetFarmBind =("None"),MagnetRadius =2000,MagnetSpeed =35,MagnetDist =5,MagnetMode =("Nearest All"),MagnetPick ={};
[("TabsOff")]={};
[("LazyTabs")]=true,PerfMode =false,FpsBoost =false,AutoEquipEnabled =false,AutoSellOn =false;
[("AutoSellRarity")]={Common =false;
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
[("StaffWatch")]=false,StaffNotify =false;
[("StaffLeave")]=false;
[("MenuBind")]=("Zero");
[("NotifyEnabled")]=false;
[("KeyWidget")]=false,KeyWidgetX =.99,KeyWidgetY =.35,BossWidget =false;
[("BossWidgetX")]=.99,BossWidgetY =.55;
[("StaffWidget")]=false,StaffWidgetX =.99,StaffWidgetY =.78;
[("EspPortals")]=false;
[("EspVex")]=false;
[("EspKraken")]=false;
[("EspDist")]=1000,EspVexCol =("36E07A"),EspKrakenCol =("2F8CFF"),AccentCol =("DC3232");
[("EspArrows")]=false;
[("EspArrowR")]=90,EspArrowD =15000,BossSignPos ={},MenuW =0;
[("EspEntityEnabled")]=false,EspEntityMob =true,EspEntityBoss =true,EspEntityHero =true,EspEntityPlayer =true,EspEntityDist =1000;
[("MenuH")]=0,AutoHideMenu =false,AutoExec =false;
[("AutoExecURL")]=(""),RenderReduce =false}for f,c in pairs(D)do
(getgenv())[f]=c
end
local
function M()
if not isfolder(V)then makefolder(V)
end
end
-- Config changes are only persisted when explicitly saved via Configurations.
local
function s()
end
-- Config manager: named configs live in kw_free/configs/<name>.json, and the
-- autoload marker in kw_free/autoload.txt makes the chosen config load
-- automatically every time the script starts (including after a teleport).
local CFG_DIR=V.."/configs"
local AUTOLOAD_FILE=V.."/autoload.txt"
local
function cfgClean(name)
name=tostring(name or("")):match(("^%s*(.-)%s*$"))
name=(name:gsub(("[^%w _%-%.]"),("")))
name=name:match(("^%s*(.-)%s*$"))
if name==("")then
return nil
end
if#name>48 then name=name:sub(1,48)
end
return name
end
local
function cfgDir()
M()
if not isfolder(CFG_DIR)then pcall(makefolder,CFG_DIR)
end
end
local
function cfgPath(name)
return CFG_DIR.."/"..name..".json"
end
local
function cfgList()
cfgDir()
local out={}
local ok,files=pcall(
function()
return listfiles(CFG_DIR)
end)
if ok and type(files)==("table")then
for f,path in ipairs(files)do
local name=tostring(path):match(("([^/\\]+)%.json$"))
if name then out[#out+1]=name
end
end
end
table.sort (out)
return out
end
local
function cfgCopy(v)
if type(v)~=("table")then
return v
end
local out={}
for k,x in pairs(v)do out[k]=cfgCopy(x)
end
return out
end
local
function cfgPickMap(v)
local out={}
if type(v)==("table")then
for k,x in pairs(v)do
local nm=nil
if type(x)==("boolean")then
if x then nm=k
end
elseif type(x)==("table")then nm=x.Title or x.Name or x.Value
elseif x~=nil then nm=x
end
if nm~=nil then out[tostring(nm)]=true
end
end
end
return out
end
local
function cfgApply(data)
if type(data)~=("table")then
return false,("invalid config data")
end
for key,default in pairs(D)do
local value=data[key]
if value==nil then value=default
end
if key==("CastPick")or key==("MagnetPick")or key==("HealFood")or key==("AutoItemList")then
(getgenv())[key]=cfgPickMap(value)
else
(getgenv())[key]=cfgCopy(value)
end
end
return true
end
local
function cfgLoad(name)
name=cfgClean(name)
if not name then
return false,("invalid config name")
end
cfgDir()
local path=cfgPath(name)
if not isfile(path)then
return false,("config not found")
end
local ok,data=pcall(
function()
return Y:JSONDecode(readfile(path))
end)
if not ok then
return false,("failed to read config")
end
local applied,err=cfgApply(data)
if not applied then
return false,err
end
getgenv().ARVELIOHUB_LOADED_CONFIG=name
return true,name
end
local
function cfgSave(name)
name=cfgClean(name)
if not name then
return false,("invalid config name")
end
cfgDir()
local snapshot={}
for key in pairs(D)do
local value=(getgenv())[key]
if key==("CastPick")or key==("MagnetPick")or key==("HealFood")or key==("AutoItemList")then
snapshot[key]=cfgPickMap(value)
else
snapshot[key]=cfgCopy(value)
end
end
local ok,err=pcall(
function()
writefile(cfgPath(name),Y:JSONEncode(snapshot))
end)
if not ok then
return false,tostring(err)
end
return true,name
end
local
function cfgAutoloadName()
local ok,data=pcall(
function()
return readfile(AUTOLOAD_FILE)
end)
if ok and type(data)==("string")then
local name=cfgClean(data)
return name or("")
end
return ""
end
local
function cfgAutoloadSet(name)
cfgDir()
name=cfgClean(name)
if not name then
local ok,err=pcall(
function()
if type(delfile)==("function")then delfile(AUTOLOAD_FILE)
else writefile(AUTOLOAD_FILE,(""))
end
end)
getgenv().ARVELIOHUB_AUTOLOAD=("")
return ok,err
end
local ok,err=pcall(
function()
writefile(AUTOLOAD_FILE,name)
end)
if ok then getgenv().ARVELIOHUB_AUTOLOAD=name
end
return ok,err
end
local
function cfgDelete(name)
name=cfgClean(name)
if not name then
return false,("invalid config name")
end
local path=cfgPath(name)
if not isfile(path)then
return false,("config not found")
end
local ok,err=pcall(
function()
if type(delfile)==("function")then delfile(path)
else writefile(path,(""))
end
end)
if not ok then
return false,tostring(err)
end
if cfgAutoloadName()==name then cfgAutoloadSet(nil)
end
return true
end
local
function cfgAutoApply()
local name=cfgAutoloadName()
if name==("")then
return
end
local ok=cfgLoad(name)
if ok then getgenv().ARVELIOHUB_LOADED_CONFIG=name
else getgenv().ARVELIOHUB_LOADED_CONFIG=nil
end
end cfgAutoApply ();
(getgenv()).DGHeight =math.clamp (tonumber((getgenv()).DGHeight )or 8,-10,20);
(getgenv()).DEHeight =math.clamp (tonumber((getgenv()).DEHeight )or 8,-10,20);
(getgenv()).DGSpeed =math.clamp (tonumber((getgenv()).DGSpeed )or 35,5,40);
(getgenv()).DESpeed =math.clamp (tonumber((getgenv()).DESpeed )or 35,5,40);
(getgenv()).DEOffset =math.clamp (tonumber((getgenv()).DEOffset )or 5,0,15);
(getgenv()).VXHeight =math.clamp (tonumber((getgenv()).VXHeight )or 10,0,10);
(getgenv()).HealStart =math.clamp (tonumber((getgenv()).HealStart )or 50,5,95);
(getgenv()).HealStop =math.clamp (tonumber((getgenv()).HealStop )or 90,10,100);
(getgenv()).AutoItemDelay =math.clamp (tonumber((getgenv()).AutoItemDelay )or 5,1,60)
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
