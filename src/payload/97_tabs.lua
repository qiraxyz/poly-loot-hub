-- 97_tabs: all tab content and watchers (one source function)
function Z.fold(f,c)
local I=Z._folds [f]
if I==nil then
local E,Y=pcall(
function()
return dd:Section({Title =f;
[("Icon")]=c;
[("Opened")]=true})
end)I=(E and Y)or false Z._folds [f]=I
end
return I or dd
end dd:SetToggleKey(Enum.KeyCode [C.MenuBind ]or Enum.KeyCode .Zero )KILL.spawn(
function()
local f,c
while task.wait (2)do
local I,E=pcall(
function()
return dd.Size 
end)
if I and typeof(E)==("UDim2")then
local I,Y=math.floor (E.X .Offset +.5),math.floor (E.Y .Offset +.5)
if I==f and(Y==c and((I~=C.MenuW or Y~=C.MenuH )))then C.MenuW ,C.MenuH =I,Y s()task.delay (1.2,s)
end f,c=I,Y
end
end
end)do((
function()
local f=Z.mkTab (dd,{Title =("Home"),Icon =("house")})
local c=f:Section({Title =("Free version"),Box =true,BoxBorder =true,Opened =true})c:Paragraph({Title =("This is the FREE version of arveliohub");
[("Desc")]=("Combat, Movement, Inventory, Collect, Dungeon, Heroes and Misc tools are included.\
Boss Farm, World Farm, Fishing, Staff Watch and Server Search are full-version only.")})
local I=("Unknown")pcall(
function()
if identifyexecutor then
local f,c=identifyexecutor()I=tostring(f)..((c and((" ")..tostring(c))or ("")))
end
end)
local E=("rbxthumb://type=AvatarHeadShot&id=")..(tostring(l.UserId )..("&w=150&h=150"))
local Y=f:Section({Title =("Profile");
[("Box")]=true,BoxBorder =true,Opened =false})
local F=string.rep (("•"),7)
local b=false
local
function d()
local
function f(f)
local c=utf8.offset (f,2)
return c and f:sub(1,c-1)or f
end
if b then
return l.DisplayName ,string.format (("@%s  |  ID %d\
Account age: %d days\
Executor: %s"),l.Name ,l.UserId ,l.AccountAge ,I)
end
return f(l.DisplayName )..F,string.format (("@%s  |  ID %s\
Account age: %d days\
Executor: %s"),f(l.Name )..F,F,l.AccountAge ,I)
end
local o=Y:Paragraph({Title =(d()),Desc =select(2,d());
[("Image")]=("rbxasset://textures/ui/GuiImagePlaceholder.png");
[("ImageSize")]=56})Y:Toggle({Title =("Show nickname, ID and avatar");
[("Value")]=false,Callback =
function(f)b=f
local c,I=d()pcall(
function()o:SetTitle(c)o:SetDesc(I)o:SetImage(f and E or ("rbxasset://textures/ui/GuiImagePlaceholder.png"),56)
end)
end})
local V=f:Section({Title =("Privacy");
[("Box")]=true,BoxBorder =true;
[("Opened")]=false})V:Toggle({Title =("Hide my nickname above my head (only on my screen)"),Value =C.HideNick ,Callback =
function(f)C.HideNick =f s()
end})
local X={}
local D=false KILL.spawn(
function()
while task.wait (.7)do pcall(
function()
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if C.HideNick and f then
if c and c.DisplayDistanceType ~=Enum.HumanoidDisplayDistanceType .None then c.DisplayDistanceType =Enum.HumanoidDisplayDistanceType .None D=true
end
for f,c in ipairs(f:GetDescendants())do
if c:IsA(("BillboardGui"))and c.Enabled then
for f,I in ipairs(c:GetDescendants())do
if I:IsA(("TextLabel"))or I:IsA(("TextButton"))then
local f=I.Text 
if f~=("")and((f:find(l.Name ,1,true)or f:find(l.DisplayName ,1,true)))then c.Enabled =false X[#X+1]=c break
end
end
end
end
end
else
if D and c then c.DisplayDistanceType =Enum.HumanoidDisplayDistanceType .Viewer 
end D=false
for f=#X,1,-1 do
local c=X[f]
if c and c.Parent then c.Enabled =true
end X[f]=nil
end
end
end)
end
end)
end))()
end task.wait ()do((
function()
local f=Z.mkTab (dd,{Title =("Combat"),Icon =("swords")})
local I=f:Section({Title =("Auto Attack System");
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=true})
local E=I:Group({})t.AutoAttackEnabled =E:Toggle({Title =("Enable Auto Attack"),Value =C.AutoAttackEnabled ,Callback =
function(f)L(f)
end})E:Space()Z.Kb (E,{Title =("Auto Attack Key"),Value =C.AutoAttackBind ;
[("Callback")]=
function(f)C.AutoAttackBind =f s()
end})I:Slider({Title =("Attack Radius");
[("Step")]=1,Value ={Min =3,Max =60;
[("Default")]=C.AutoAttackRadius },Callback =
function(f)C.AutoAttackRadius =f s()
end})do
local f=I:Group({})t.AutoAttackSync =f:Toggle({Title =("Match weapon speed");
[("Desc")]=("Hit rate follows the equipped weapon (combo steps). Off = old fixed rate."),Value =C.AutoAttackSync ==true,Callback =
function(f)C.AutoAttackSync =f s()
end})
end I:Slider({Title =("Hit speed (Match weapon speed)"),Desc =("1.0 = full weapon speed. Lower = longer pause between hits (0.5 = twice as slow). Use it if the server rejects hits.");
[("Step")]=.1,Value ={Min =.1;
[("Max")]=1;
[("Default")]=math.clamp (tonumber(C.AutoAttackSyncSpeed )or 1,.1,1)};
[("Callback")]=
function(f)C.AutoAttackSyncSpeed =f s()
end})local n=f:Section({Title =("Auto Respawn (no damage)"),Box =true,BoxBorder =true,Opened =false})
n:Paragraph({Title =("Stuck attack loop"),Desc =("Watches enemy HP. If no enemy loses health for the chosen time, your character respawns.")})
t.CombatNoHitRespawnEnabled =n:Toggle({Title =("Respawn when nothing is damaged (dungeon only)"),Desc =("Inside a dungeon run: no enemy HP drop for the timeout while Auto Attack runs -> respawn"),Value =C.CombatNoHitRespawnEnabled ==true,Callback =
function(v)C.CombatNoHitRespawnEnabled =v and true or false s()j(("CombatNoHitRespawnEnabled"),v)
end})
n:Slider({Title =("No-hit timeout (s)"),Step =5,Value ={Min =30,Max =60,Default =math.clamp (tonumber(C.CombatNoHitRespawnTime )or 45,30,60)},Callback =
function(v)C.CombatNoHitRespawnTime =v s()
end})
n:Button({Title =("Check dungeon detection"),Callback =
function()
local ok,res=pcall(
function()
if not Z.DungeonSignals then
return("Auto Respawn not loaded")
end
local d=Z.DungeonSignals ()
local t={}
for _,k in ipairs({("lobby"),("chain"),("DungeonRun"),("HDRun"),("DraculaCastleRun"),("DungeonRoom"),("charRoom"),("xmasAnimals"),("hud"),("xmasBar")})do
t[#t+1]=k..("=")..tostring(d[k])
end
local det=Z.InDungeon and Z.InDungeon()or false
local lines={("inDungeon=")..tostring(det),table.concat (t,("  "))}
if type(d.names)==("table")and #d.names>0 then
lines[#lines+1]=("ws: ")..table.concat (d.names,(", "))
end
if type(d.attrs)==("table")and #d.attrs>0 then
lines[#lines+1]=("attrs: ")..table.concat (d.attrs,(", "))
end
return table.concat (lines,("\n"))
end)
local txt=ok and tostring(res)or("check failed: ")..tostring(res)
print(("[Auto Respawn] " )..txt)
pcall(
function()f:Notify({Title =("Auto Respawn detect");Content =txt;Duration =10})
end)
end})local Y=f:Section({Title =("Auto Cast"),Box =true,BoxBorder =true;
[("Opened")]=false})
local d=Y:Group({})t.AutoCastEnabled =d:Toggle({Title =("Auto Cast Q (ability)"),Value =C.AutoCastEnabled ;
[("Callback")]=
function(f)C.AutoCastEnabled =f s()
end})d:Space()Z.Kb (d,{Title =("Auto Cast Key");
[("Value")]=C.AutoCastBind ;
[("Callback")]=
function(f)C.AutoCastBind =f s()
end})Y:Slider({Title =("Cast Radius"),Step =1;
[("Value")]={Min =5;
[("Max")]=80;
[("Default")]=C.AutoCastRadius };
[("Callback")]=
function(f)C.AutoCastRadius =f s()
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
Z.CAST_PICK_VALUES=f
local c=Z.PickArray(f,C.CastPick)
t.CastPick =Y:Dropdown({Title =("Cast only on (none selected = everything)"),Desc =("Mobs, bosses, heroes. Pick any number");
[("Values")]=f;
[("Value")]=(#c>0)and c or nil;
[("Multi")]=true,AllowNone =true;
[("Callback")]=
function(v)
C.CastPick =Z.PickMap(v)s()
end})
end KILL.spawn(
function()
local f=0 pcall(
function()
local c=((F:WaitForChild(("Ability_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("AbilityCastResult"),30)KILL.track(c.OnClientEvent :Connect(
function(c,I,E,Y,F)
local b=tonumber(F)or 0
if E==true or b>0 then f=(os.clock ()+b)+.15
else f=os.clock ()+1
end
end))
end)
local I=game:GetService(("VirtualInputManager"))
local UIS=game:GetService(("UserInputService"))
local
function X(f)
if Z.abFight then
return true
end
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
if dx*dx+dz*dz<=r2 and(not Z.CastFilter or Z.CastFilter (I))then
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
if dx*dx+dz*dz<=r2 and(not Z.CastFilter or Z.CastFilter (E))then
return true
end
end
end
end
end
return false
end
local D,M=0,false pcall(
function()KILL.track(UIS.InputBegan :Connect(
function(f)
if f.KeyCode ==Enum.KeyCode .Q then D=os.clock ()
end
end))
end)
local
function sendQ_VIM()pcall(
function()I:SendKeyEvent(true,Enum.KeyCode .Q ,false,game)
end)task.wait (.06)pcall(
function()I:SendKeyEvent(false,Enum.KeyCode .Q ,false,game)
end)
end
local hasKeyPress=type(keypress)==("function")and type(keyrelease)==("function")
local
function sendQ_KP()
if hasKeyPress then
local ok=pcall(
function()keypress(81)task.wait (.06)keyrelease(81)
end)
if not ok then pcall(keyrelease,81)
end
end
end
while task.wait (.25)do
if C.AutoCastEnabled and os.clock ()>=f and not UIS:GetFocusedTextBox()then pcall(
function()
local c=l:GetAttribute(("EquippedAbility"))
if type(c)~=("string")then
return
end
if not X(tonumber(C.AutoCastRadius )or 40)then
return
end f=os.clock ()+1
local E=os.clock ()
if M and hasKeyPress then sendQ_KP()
else sendQ_VIM()
end task.wait (.1)
if D<E and hasKeyPress then M=not M
if M then sendQ_KP()
else sendQ_VIM()
end
end
end)
end
end
end)
local o=f:Section({Title =("Anti Knockback");
[("Box")]=true,BoxBorder =true,Opened =false})t.AntiKnockbackEnabled =o:Toggle({Title =("Enable Anti Knockback"),Value =C.AntiKnockbackEnabled ,Callback =
function(f)i(f)
end})o:Slider({Title =("Stiffness (Density)"),Step =10,Value ={Min =10,Max =1000,Default =C.AntiKnockbackDensity },Callback =
function(f)C.AntiKnockbackDensity =f s()T()
end})
local adSec=f:Section({Title =("Auto Dodge"),Box =true,BoxBorder =true,Opened =true})
local adGrp=adSec:Group({})t.AutoDodgeEnabled =adGrp:Toggle({Title =("Enable Auto Dodge"),Value =C.AutoDodgeEnabled ==true,Callback =
function(v)Z.AutoDodge(v)
end})adGrp:Space()Z.Kb(adGrp,{Title =("Auto Dodge Key"),Value =C.AutoDodgeBind ,Callback =
function(v)C.AutoDodgeBind =v s()
end})adSec:Slider({Title =("Detect Radius"),Step =1,Value ={Min =6,Max =40,Default =C.AutoDodgeRadius },Callback =
function(v)C.AutoDodgeRadius =v s()
end})adSec:Slider({Title =("Dodge Distance"),Step =1,Value ={Min =4,Max =30,Default =C.AutoDodgeDist },Callback =
function(v)C.AutoDodgeDist =v s()
end})adSec:Slider({Title =("Cooldown (s)"),Step =.1,Value ={Min =.2,Max =3,Default =math.clamp(tonumber(C.AutoDodgeCooldown)or .8,.2,3)},Callback =
function(v)C.AutoDodgeCooldown =v s()
end})
local mfSec=f:Section({Title =("Magnet Auto Farm"),Box =true,BoxBorder =true,Opened =false})
local mfGrp=mfSec:Group({})t.MagnetFarmEnabled =mfGrp:Toggle({Title =("Enable Magnet Auto Farm"),Desc =("Magnetizes to selected targets, auto dodges behind them, and auto attacks"),Value =C.MagnetFarmEnabled ==true,Callback =
function(v)Z.MagnetFarm(v)
end})mfGrp:Space()Z.Kb(mfGrp,{Title =("Magnet Farm Key"),Value =C.MagnetFarmBind ,Callback =
function(v)C.MagnetFarmBind =v s()
end})mfSec:Slider({Title =("Search Radius"),Step =25,Value ={Min =20,Max =5000,Default =math.clamp(tonumber(C.MagnetRadius)or 2000,20,5000)},Callback =
function(v)C.MagnetRadius =v s()
end})mfSec:Slider({Title =("Move Speed"),Step =5,Value ={Min =15,Max =40,Default =math.clamp(tonumber(C.MagnetSpeed)or 35,15,40)},Callback =
function(v)C.MagnetSpeed =v s()
end})mfSec:Slider({Title =("Safe Distance (studs)"),Desc =("Distance behind target to stay while attacking"),Step =1,Value ={Min =2,Max =25,Default =C.MagnetDist },Callback =
function(v)C.MagnetDist =v s()
end})t.MagnetMode =mfSec:Dropdown({Title =("Target Mode"),Desc =("Choose whether to farm nearest mob, nearest boss, or all"),Values ={("Nearest All"),("Nearest Mob"),("Nearest Boss")},Value =C.MagnetMode or ("Nearest All"),Multi =false,AllowNone =false,Callback =
function(v)
if type(v)==("table")then v=v.Title or v.Name or v.Value or next(v)
end
C.MagnetMode =tostring(v or ("Nearest All"))s()
if Z.MagnetReset then Z.MagnetReset()
end
end})do
local vals={("Chicken"),("Sheep"),("Cow"),("Pig"),("Wolf"),("Bear"),("Bat"),("Skeleton"),("Snail"),("Silverfish"),("Gargoyle"),("Frog"),("Tiger"),("Crocodile"),("Cobra"),("Gorilla"),("Moth"),("Phantom Dog"),("Chupacabra"),("Specter"),("Haunted Tree"),("Coral Turtle"),("Divecrab"),("Bloomlotl"),("Octopus"),("Reef Lobster"),("Coral Knight"),("Crow"),("Mimic"),("Wraith"),("King Chicken"),("Spider"),("Triple Head Cobra"),("Cursed Owl"),("Skullcrab"),("Pumpkin Golem"),("Headless Horseman"),("Living Pumpkin"),("Vex (Archmage)"),("Captain Blackpowder"),("Abyssor (Kraken)"),("Other enemies")}
Z.MAGNET_PICK_VALUES =vals
local cur=Z.PickArray(vals,C.MagnetPick)
t.MagnetPick =mfSec:Dropdown({Title =("Magnet targets (none selected = everything)"),Desc =("Mobs, bosses, heroes. Pick any number"),Values =vals,Value =(#cur>0)and cur or nil,Multi =true,AllowNone =true,Callback =
function(v)
C.MagnetPick =Z.PickMap(v)s()
end})
end
end))()
end task.wait ()do((
function()
local f=Z.mkTab (dd,{Title =("Movement"),Icon =("move")})
local c=f:Section({Title =("Fly System");
[("Box")]=true;
[("BoxBorder")]=true,Opened =true})
local I=c:Group({})t.FlyEnabled =I:Toggle({Title =("Enable Fly");
[("Value")]=C.FlyEnabled ;
[("Callback")]=
function(f)G(f)
end})I:Space()Z.Kb (I,{Title =("Fly Key");
[("Value")]=C.FlyBind ,Callback =
function(f)C.FlyBind =f s()
end})c:Slider({Title =("Fly Speed"),Step =5,Value ={Min =5,Max =40,Default =C.FlySpeed };
[("Callback")]=
function(f)C.FlySpeed =f s()
end})c:Slider({Title =("Vertical Speed");
[("Desc")]=("Up/down speed (Q/E and buttons)"),Step =1,Value ={Min =1;
[("Max")]=11;
[("Default")]=math.clamp (tonumber(C.FlyVert )or 6,1,11)},Callback =
function(f)C.FlyVert =f s()
end})t.FlyBtns =c:Toggle({Title =("Up/Down buttons (mobile)");
[("Desc")]=("On-screen ▲ ▼ while flying, instead of Q/E");
[("Value")]=C.FlyBtns ,Callback =
function(f)C.FlyBtns =f s()
if x.active then x.mkButtons ()
end
end})
local E=f:Section({Title =("Speed System"),Box =true,BoxBorder =true,Opened =true})
local Y=E:Group({})t.SpeedEnabled =Y:Toggle({Title =("Enable Speed");
[("Value")]=C.SpeedEnabled ,Callback =
function(f)W(f)
end})Y:Space()Z.Kb (Y,{Title =("Speed Key"),Value =C.SpeedBind ,Callback =
function(f)C.SpeedBind =f s()
end})E:Slider({Title =("Walk Speed");
[("Step")]=2,Value ={Min =16;
[("Max")]=70;
[("Default")]=C.WalkSpeed };
[("Callback")]=
function(f)C.WalkSpeed =f s()
if C.SpeedEnabled then
local c=l.Character 
local I=c and c:FindFirstChildOfClass(("Humanoid"))
if I then I.WalkSpeed =f
end
end
end})
end))()
end task.wait ()do((
function()
local f=Z.mkTab (dd,{Title =("Inventory"),Icon =("backpack")})
local c={Common ={("Leather Helmet"),("Leather Leggings");
("Leather Boots");
("Leather ChestPlate"),("Basic Katana"),("Basic Dagger");
("Basic Axe");
("Basic Great Axe"),("Basic Great Sword");
("Basic Hammer"),("Basic Scythe"),("Basic Spear"),("Basic Twinblade Axe");
("Primal Axe")},Rare ={("Iron Helmet"),("Iron Leggings"),("Iron Boots");
("Iron ChestPlate"),("Gold Helmet");
("Gold Leggings");
("Gold Boots"),("Gold ChestPlate"),("Emerald Helmet");
("Emerald ChestPlate");
("Emerald Leggings"),("Emerald Boots");
("Ruby Helmet"),("Ruby ChestPlate"),("Ruby Leggings"),("Ruby Boots");
("Diamond Helmet"),("Diamond ChestPlate");
("Diamond Leggings"),("Diamond Boots"),("Diamond Sword"),("Emerald Hammer"),("Ruby Sword"),("Ruby Spear");
("Ruby Twinblade Axe"),("Rune Sword"),("Quartz Hammer"),("Hunter Spear")},Epic ={("Rune Helmet"),("Rune Leggings");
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
("Crab Spear"),("Amethyst Sword"),("Spider Dagger"),("Coral Axe"),("Royal Axe")},Godly ={("Chicken Crown");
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
if type(C.AutoSellItems )==("table")then
for f,c in pairs(C.AutoSellItems )do c=tostring(c)
if E[c]then Y[c]=true
end
end
end
local
function F()
local f={}
for c in pairs(Y)do f[#f+1]=c
end table.sort (f)C.AutoSellItems =f
end F()
do
local ac=Z.AutoConsume
local healNames,consNames,healIdByName,consIdByName={},{},{},{}
if ac then
for f,I in ipairs(ac.healItems())do healNames[#healNames+1]=I.name healIdByName[I.name]=I.id
end
for f,I in ipairs(ac.consumableItems())do consNames[#consNames+1]=I.name consIdByName[I.name]=I.id
end
end
local
function selNames(v)
local out={}
if type(v)==("table")then
for k,x in pairs(v)do
if type(x)==("boolean")then
if x then out[#out+1]=tostring(k)
end
elseif type(x)==("string")then out[#out+1]=x
elseif type(x)==("table")then
local nm=x.Title or x.Name or x.Value
if nm~=nil then out[#out+1]=tostring(nm)
end
end
end
end
return out
end
local hSec=f:Section({Title =("Auto Heal"),Box =true,BoxBorder =true,Opened =true})
hSec:Paragraph({Title =("Auto Heal"),Desc =("Consumes healing items when HP drops below the start value, until it reaches the stop value.")})
local hGrp=hSec:Group({})
t.HealEnabled =hGrp:Toggle({Title =("Enable Auto Heal"),Value =C.HealEnabled ==true,Callback =
function(v)if Z.AutoHeal then Z.AutoHeal (v)
end
end})
hGrp:Space()
Z.Kb (hGrp,{Title =("Auto Heal Key"),Value =C.HealBind;Callback =
function(v)C.HealBind =v s()
end})
hSec:Slider({Title =("Heal at HP %"),Step =1,Value ={Min =5,Max =95,Default =math.clamp (tonumber(C.HealStart )or 50,5,95)},Callback =
function(v)C.HealStart =v s()
end})
hSec:Slider({Title =("Heal until HP %"),Step =1,Value ={Min =10,Max =100,Default =math.clamp (tonumber(C.HealStop )or 90,10,100)},Callback =
function(v)C.HealStop =v s()
end})
hSec:Toggle({Title =("Retreat before healing"),Desc =("Moves out of enemy range first, then eats, then returns to the fight"),Value =C.HealRetreat ~=false,Callback =
function(v)C.HealRetreat =v s()
end})
hSec:Button({Title =("Test heal now"),Callback =
function()
local ok,res=pcall(
function()
if not Z.AutoConsume or not Z.AutoConsume.testHeal then return false,("Auto Heal not loaded")end
return Z.AutoConsume.testHeal ()
end)
local phase,reason,busy,active="","",false,false
pcall(
function()
if Z.AutoConsume and Z.AutoConsume.state then phase,reason,busy,active=Z.AutoConsume.state ()
end
end)
local msg=("result=%s info=%s | phase=%s %s busy=%s active=%s"):format(tostring(ok),tostring(res),tostring(phase),tostring(reason),tostring(busy),tostring(active))
print(("[Auto Heal] " )..msg)
pcall(function()f:Notify({Title =("Auto Heal test");Content =msg;Duration =8})end)
end})
hSec:Button({Title =("Heal debug (console)"),Callback =
function()
local text="(Auto Heal debug not available)"
pcall(
function()
if Z.AutoConsume and Z.AutoConsume.debug then text=Z.AutoConsume.debug()end
end)
print(("[Auto Heal debug]\n")..text)
pcall(function()f:Notify({Title =("Auto Heal debug");Content =("printed to console");Duration =4})end)
end})
t.HealRetreat =hSec:Slider({Title =("Retreat distance (studs)"),Step =5,Value ={Min =10,Max =80,Default =math.clamp (tonumber(C.HealRetreatDist )or 25,10,80)},Callback =
function(v)C.HealRetreatDist =v s()
end})
if#healNames>0 then
local sel=(ac and ac.pickDisplay and ac.pickDisplay (("heal"),C.HealFood ))or{}
t.HealFood =hSec:Dropdown({Title =("Healing items (none = all)"),Values =healNames,Value =(#sel>0)and sel or nil;Multi =true,AllowNone =true,Callback =
function(v)
local out={}
for f,I in ipairs(selNames(v))do out[healIdByName[I]or I]=true
end C.HealFood =out s()
end})
end
local iSec=f:Section({Title =("Auto Item"),Box =true,BoxBorder =true,Opened =false})
iSec:Paragraph({Title =("Auto Item"),Desc =("Periodically consumes the selected consumable items (empty = all). Healing items are skipped while Auto Heal is on.")})
local iGrp=iSec:Group({})
t.AutoItemEnabled =iGrp:Toggle({Title =("Enable Auto Item"),Value =C.AutoItemEnabled ==true,Callback =
function(v)if Z.AutoItem then Z.AutoItem (v)
end
end})
iGrp:Space()
Z.Kb (iGrp,{Title =("Auto Item Key"),Value =C.AutoItemBind;Callback =
function(v)C.AutoItemBind =v s()
end})
iSec:Slider({Title =("Use every (sec)"),Step =1,Value ={Min =1,Max =60,Default =math.clamp (tonumber(C.AutoItemDelay )or 5,1,60)},Callback =
function(v)C.AutoItemDelay =v s()
end})
if#consNames>0 then
local sel=(ac and ac.pickDisplay and ac.pickDisplay (("item"),C.AutoItemList ))or{}
t.AutoItemList =iSec:Dropdown({Title =("Items to auto-use (none = all)"),Values =consNames,Value =(#sel>0)and sel or nil;Multi =true,AllowNone =true,Callback =
function(v)
local out={}
for f,I in ipairs(selNames(v))do out[consIdByName[I]or I]=true
end C.AutoItemList =out s()
end})
end
end
local b=f:Section({Title =("Auto Sell");
[("Box")]=true;
[("BoxBorder")]=true,Opened =true})b:Paragraph({Title =("How it works");
[("Desc")]=("Sells the weapons/armor you tick below (never equipped, hotbar, locked or favorited). Starts when you have N or more of them, or when free slots run low. Sells where you stand and never moves the character. If the server refuses, it retries in 60 s. Lists contain only items that drop from mobs and bosses.")})t.AutoSellOn =b:Toggle({Title =("Auto Sell"),Value =C.AutoSellOn ==true,Callback =
function(f)C.AutoSellOn =f s()
if Z.SellInit then Z.SellInit (f)
end
end})
for f,I in ipairs(I)do
local l,d=c[I],{}
for f,c in ipairs(l)do
if Y[c]then d[#d+1]=c
end
end
if#l>0 then b:Dropdown({Title =I..((" (")..(#l..(")"))),Values =l,Value =d;
[("Multi")]=true,AllowNone =true;
[("Callback")]=
function(f)
for f,c in ipairs(l)do Y[c]=nil
end
if type(f)==("table")then
for f,c in pairs(f)do
if type(c)==("table")then c=c.Title or c.Name or c.Value 
end c=tostring(c)
if E[c]then Y[c]=true
end
end
end F()s()
end})
end
end b:Slider({Title =("Sell when items to sell >="),Step =1;
[("Value")]={Min =1;
[("Max")]=50;
[("Default")]=math.clamp (tonumber(C.AutoSellMin )or 5,1,50)};
[("Callback")]=
function(f)C.AutoSellMin =f s()
end})b:Slider({Title =("Sell when free slots <=");
[("Step")]=1;
[("Value")]={Min =0,Max =20;
[("Default")]=math.clamp (tonumber(C.AutoSellFree )or 3,0,20)};
[("Callback")]=
function(f)C.AutoSellFree =f s()
end})b:Button({Title =("Sell now"),Icon =("coins");
[("Justify")]=("Center"),Callback =
function()
if Z.SellNow then Z.SellNow ()
end
end})
end))()
end task.wait ()do((
function()
local f=Z.mkTab (dd,{Title =("Collect"),Icon =("candy-cane")})
local c=f:Section({Title =("Auto Collect");
[("Box")]=true,BoxBorder =true,Opened =true})
local I=c:Group({})t.AutoCollectEnabled =I:Toggle({Title =("Enable Auto Collect"),Value =C.AutoCollectEnabled ,Callback =
function(f)R(f)
end})I:Space()Z.Kb (I,{Title =("Auto Collect Key");
[("Value")]=C.AutoCollectBind ;
[("Callback")]=
function(f)C.AutoCollectBind =f s()
end})c:Toggle({Title =("Collect all items"),Desc =("Ignores the filter");
[("Value")]=C.CollectAll ,Callback =
function(f)C.CollectAll =f s()
end})c:Slider({Title =("Pickup Radius"),Step =1,Value ={Min =2;
[("Max")]=50,Default =C.CollectRadius };
[("Callback")]=
function(f)C.CollectRadius =f s()
end})do
local f=c:Group({})f:Toggle({Title =("Extended range");
[("Desc")]=("Beyond prompt range (test)");
[("Value")]=C.CollectIgnoreRange ;
[("Callback")]=
function(f)C.CollectIgnoreRange =f s()
end})f:Space()f:Toggle({Title =("Walk to drops (optional)"),Value =C.CollectWalk ;
[("Callback")]=
function(f)C.CollectWalk =f s()
end})
end c:Slider({Title =("Walk Radius"),Step =5,Value ={Min =10,Max =120;
[("Default")]=C.CollectWalkRadius };
[("Callback")]=
function(f)C.CollectWalkRadius =f s()
end})
local E=f:Section({Title =("Dungeon room sweep");
[("Box")]=true,BoxBorder =true,Opened =false})E:Toggle({Title =("Collect drops before leaving a room"),Value =C.SweepEnabled ;
[("Callback")]=
function(f)C.SweepEnabled =f s()
end})E:Slider({Title =("Search radius"),Step =5;
[("Value")]={Min =10;
[("Max")]=200,Default =C.SweepRadius },Callback =
function(f)C.SweepRadius =f s()
end})E:Slider({Title =("Wait for drops to land (sec)");
[("Step")]=1;
[("Value")]={Min =0,Max =8;
[("Default")]=C.SweepGrace },Callback =
function(f)C.SweepGrace =f s()
end})E:Slider({Title =("Max sweep time per room (sec)");
[("Step")]=5,Value ={Min =5,Max =90;
[("Default")]=C.SweepMaxTime },Callback =
function(f)C.SweepMaxTime =f s()
end})
local Y=f:Section({Title =("Item Filter"),Box =true;
[("BoxBorder")]=true;
[("Opened")]=false})Y:Dropdown({Title =("Whole categories");
[("Values")]={("Material");
("Consumable"),("Armor");
("Weapon")},Value =(#C.CollectKinds >0)and C.CollectKinds or nil;
[("Multi")]=true,AllowNone =true;
[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I.Title or I.Name or I.Value 
end
if I~=nil then table.insert (c,tostring(I))
end
end
end C.CollectKinds =c s()
end})
local
function F(c,I)
local E,Y={},{}
for f,I in ipairs(H)do
if I.kind ==c then table.insert (E,I.name )Y[I.id ]=true
end
end
local F=f:Section({Title =("%s (%d)"):format(I,#E),Box =true,BoxBorder =true;
[("Opened")]=false})
local b={}
for f,c in ipairs(C.CollectItems )do
if Y[c]then table.insert (b,g(c))
end
end F:Dropdown({Title =I;
[("Values")]=E;
[("Value")]=(#b>0)and b or nil;
[("Multi")]=true;
[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
for f,I in ipairs(C.CollectItems )do
if not Y[I]then table.insert (c,I)
end
end
for f,I in ipairs(h(f))do table.insert (c,I)
end C.CollectItems =c s()
end})
end F(("Material"),("Materials"))F(("Consumable"),("Consumables"))
for f,c in ipairs(H)do
if c.kind ==("Chest")then F(("Chest"),("Chests"))break
end
end do
local c={{t =("Sword"),title =("Swords")},{t =("GreatSword"),title =("Great Swords")};
{t =("Katana"),title =("Katanas")},{t =("Dagger");
[("title")]=("Daggers")};
{t =("Axe");
[("title")]=("Axes")};
{t =("GreatAxe"),title =("Great Axes")},{t =("TwinbladeAxe");
[("title")]=("Twinblade Axes")},{t =("Hammer");
[("title")]=("Hammers")};
{t =("Scythe"),title =("Scythes")};
{t =("Spear");
[("title")]=("Spears")},{t =("Bow"),title =("Bows")}}
local I=0
for f,c in ipairs(H)do
if c.kind ==("Weapon")then I=I+1
end
end
local E=f:Section({Title =("Weapons (%d)"):format(I);
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})
local Y=true
for f,c in ipairs(c)do
local I,F={},{}
for f,E in ipairs(H)do
if E.kind ==("Weapon")and E.wtype ==c.t then table.insert (I,E.name )F[E.id ]=true
end
end
if#I>0 then Y=false
local f={}
for c,I in ipairs(C.CollectItems )do
if F[I]then table.insert (f,g(I))
end
end E:Dropdown({Title =("%s (%d)"):format(c.title ,#I),Values =I,Value =(#f>0)and f or nil,Multi =true,AllowNone =true,Callback =
function(f)
local c={}
for f,I in ipairs(C.CollectItems )do
if not F[I]then table.insert (c,I)
end
end
for f,I in ipairs(h(f))do table.insert (c,I)
end C.CollectItems =c s()
end})
end
end
end do
local c={}
for f,I in ipairs(q)do table.insert (c,z[I])
end
local I=f:Section({Title =("Armor (%d sets)"):format(#c);
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})
local E={}
for f,c in ipairs(C.CollectArmorSets )do
if z[c]then table.insert (E,z[c])
end
end I:Dropdown({Title =("Armor sets");
[("Values")]=c,Value =(#E>0)and E or nil,Multi =true;
[("AllowNone")]=true;
[("Callback")]=
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I.Title or I.Name or I.Value 
end
local E=I~=nil and y[tostring(I)]
if E then table.insert (c,E)
end
end
end C.CollectArmorSets =c s()
end})I:Dropdown({Title =("Pieces (empty = all)"),Values ={("Helmet"),("ChestPlate");
("Leggings"),("Boots")},Value =(#C.CollectArmorPieces >0)and C.CollectArmorPieces or nil;
[("Multi")]=true,AllowNone =true,Callback =
function(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I.Title or I.Name or I.Value 
end
if I~=nil then table.insert (c,tostring(I))
end
end
end C.CollectArmorPieces =c s()
end})
end
end))()
end task.wait ()do((
function()
local f=Z.mkTab (
function()
return Z.fold (("Farm"),("swords"))
end,{Title =("Dungeon"),Icon =("castle")})
local gSec=f:Section({Title =("Multi-Dungeon Auto Farm"),Box =true,BoxBorder =true,Opened =true})gSec:Paragraph({Title =("All Standard Dungeons"),Desc =("Farms Dark Dungeon, Dracula Castle, Sand Temple, Inferno and any active dungeon run.")})
local gGrp=gSec:Group({})t.DGEnabled =gGrp:Toggle({Title =("Enable Multi-Dungeon Farm"),Value =C.DGEnabled ,Callback =
function(v)dgApply(v)
end})gGrp:Space()Z.Kb (gGrp,{Title =("Dungeon Farm Key"),Value =C.DGBind ,Callback =
function(v)C.DGBind =v s()
end})t.DGDungeon =gSec:Dropdown({Title =("Select Dungeon"),Values ={("Auto (Any)"),("Dark Dungeon"),("Dracula Castle"),("Sand Temple"),("Inferno"),("Jungle / Cobra")},Value =C.DGDungeon or ("Auto (Any)"),Multi =false,AllowNone =false,Callback =
function(v)C.DGDungeon =v s()
end})gSec:Slider({Title =("Fly speed"),Step =1,Value ={Min =5,Max =40,Default =math.clamp (tonumber(C.DGSpeed )or 35,5,40)},Callback =
function(v)C.DGSpeed =v s()
end})gSec:Slider({Title =("Height above enemy"),Step =1,Value ={Min =-10,Max =20,Default =math.clamp (tonumber(C.DGHeight )or 8,-10,20)},Callback =
function(v)C.DGHeight =v s()
end})do
local g=gSec:Group({})g:Toggle({Title =("Relative height"),Desc =("Measured from the enemy, not the floor"),Value =C.DGRelTarget ,Callback =
function(v)C.DGRelTarget =v s()
end})g:Space()g:Toggle({Title =("Prioritize bosses"),Value =C.DGBossFirst ,Callback =
function(v)C.DGBossFirst =v s()
end})
end do
local g=gSec:Group({})g:Toggle({Title =("Face the enemy"),Value =C.DGFace ,Callback =
function(v)C.DGFace =v s()
end})g:Space()g:Toggle({Title =("Lie flat"),Desc =("Body horizontal, weapon down"),Value =C.DGProne ,Callback =
function(v)C.DGProne =v s()
end})
end do
local g=gSec:Group({})g:Toggle({Title =("Noclip while farming"),Value =C.DGNoclip ,Callback =
function(v)C.DGNoclip =v s()
end})g:Space()g:Toggle({Title =("Auto join from lobby"),Value =C.DGAutoJoin ,Callback =
function(v)C.DGAutoJoin =v s()
end})
end do
local g=gSec:Group({})g:Toggle({Title =("Auto Continue reward"),Value =C.DGAutoContinue ,Callback =
function(v)C.DGAutoContinue =v s()
end})g:Space()g:Toggle({Title =("Auto Again (repeat)"),Value =C.DGAutoAgain ,Callback =
function(v)C.DGAutoAgain =v s()
end})
end gSec:Toggle({Title =("Also repeat after defeat"),Value =C.DGRetryDefeat ,Callback =
function(v)C.DGRetryDefeat =v s()
end})
local c=f:Section({Title =("Dark Dungeon (Specialized)"),Box =true,BoxBorder =true,Opened =false})c:Paragraph({Title =("Before you start");
[("Desc")]=("Enter the first room yourself; specialized Dark Dungeon handles Voodoo Effigy, room unlock auto-advance, and exit walls.")})
local I=c:Group({})t.DKEnabled =I:Toggle({Title =("Enable Dark Dungeon Farm"),Value =C.DKEnabled ;
[("Callback")]=
function(f)Yd(f)
end})I:Space()Z.Kb (I,{Title =("Dark Dungeon Farm Key");
[("Value")]=C.DKBind ,Callback =
function(f)C.DKBind =f s()
end})c:Slider({Title =("Fly speed");
[("Desc")]=("Whole dungeon");
[("Step")]=1;
[("Value")]={Min =5,Max =40,Default =math.clamp (tonumber(C.DKSpeed )or 35,5,40)};
[("Callback")]=
function(f)C.DKSpeed =f s()
end})
local
function E(c,I)
local E=f:Section({Title =c;
[("Box")]=true;
[("BoxBorder")]=true;
[("Opened")]=false})E:Slider({Title =("Height");
[("Step")]=1;
[("Value")]={Min =-10;
[("Max")]=20,Default =Fd(C[I])};
[("Callback")]=
function(f)C[I]=f s()
end})
end E(("Dark · Shadow Dog"),("DKHeightDog"))E(("Dark · Jumping Spider"),("DKHeightSpider"))E(("Dark · Hellhound"),("DKHeightHound"))E(("Dark · Boss Voodoo Doll"),("DKHeightBoss"))
local Y=f:Section({Title =("Dark · Voodoo Effigy (death doll)"),Box =true,BoxBorder =true,Opened =false})Y:Toggle({Title =("Auto break my Effigy"),Value =C.DKEffigy ;
[("Callback")]=
function(f)C.DKEffigy =f s()
end})Y:Slider({Title =("Height above Effigy");
[("Step")]=1,Value ={Min =-10;
[("Max")]=20;
[("Default")]=Fd(C.DKHeightEffigy )};
[("Callback")]=
function(f)C.DKHeightEffigy =f s()
end})
local F=f:Section({Title =("Dark Dungeon Options"),Box =true;
[("BoxBorder")]=true,Opened =false})do
local f=F:Group({})f:Toggle({Title =("Relative height"),Desc =("Measured from the enemy, not the floor"),Value =C.DKRelTarget ,Callback =
function(f)C.DKRelTarget =f s()
end})f:Space()f:Toggle({Title =("Lie flat");
[("Desc")]=("Body horizontal, weapon down");
[("Value")]=C.DKProne ;
[("Callback")]=
function(f)C.DKProne =f s()
end})
end do
local f=F:Group({})f:Toggle({Title =("Face the enemy"),Value =C.DKFace ,Callback =
function(f)C.DKFace =f s()
end})f:Space()f:Toggle({Title =("Noclip while farming"),Value =C.DKNoclip ,Callback =
function(f)C.DKNoclip =f s()
end})
end do
local f=F:Group({})f:Toggle({Title =("Auto advance"),Desc =("Fly through the opened door");
[("Value")]=C.DKAutoAdvance ,Callback =
function(f)C.DKAutoAdvance =f s()
end})f:Space()f:Toggle({Title =("Auto repeat dungeon"),Value =C.DKAutoRepeat ,Callback =
function(f)C.DKAutoRepeat =f s()
end})
end F:Toggle({Title =("Also repeat after defeat"),Value =C.DKRetryDefeat ;
[("Callback")]=
function(f)C.DKRetryDefeat =f s()
end})
end))()
end task.wait ()do((
function()
local f=Z.mkTab (
function()
return Z.fold (("Farm"),("swords"))
end,{Title =("Dungeon Event"),Icon =("sparkles")})
local ySec=f:Section({Title =("Yeti Boss Auto Farm"),Box =true,BoxBorder =true,Opened =true})ySec:Paragraph({Title =("Yeti & Event Bosses"),Desc =("Targets Yeti Boss, The Grinch, Yule Mammoth, Nutcracker King and other event bosses in range.")})
local yGrp=ySec:Group({})t.DEYetiEnabled =yGrp:Toggle({Title =("Enable Yeti Boss Farm"),Value =C.DEYetiEnabled ,Callback =
function(v)deYetiApply(v)
end})yGrp:Space()Z.Kb (yGrp,{Title =("Yeti Boss Key"),Value =C.DEYetiBind ,Callback =
function(v)C.DEYetiBind =v s()
end})
local eSec=f:Section({Title =("Event Dungeon Auto Farm"),Box =true,BoxBorder =true,Opened =true})eSec:Paragraph({Title =("Yeti Peak & Christmas Dungeon"),Desc =("Handles Yeti Peak entrance, Grinch follow, Christmas pathing and Nutcracker King safe ground.")})
local eGrp=eSec:Group({})t.DEEnabled =eGrp:Toggle({Title =("Enable Event Dungeon Farm"),Value =C.DEEnabled ,Callback =
function(v)deApply(v)
end})eGrp:Space()Z.Kb (eGrp,{Title =("Event Dungeon Key"),Value =C.DEBind ,Callback =
function(v)C.DEBind =v s()
end})t.DEDungeon =eSec:Dropdown({Title =("Select Event"),Values ={("Yeti Peak"),("Christmas")},Value =C.DEDungeon or ("Yeti Peak"),Multi =false,AllowNone =false,Callback =
function(v)C.DEDungeon =v s()
end})eSec:Button({Title =("Fly to Yeti Peak Entrance"),Icon =("navigation"),Justify =("Center"),Callback =
function()
if Z.FlyYetiEntrance then Z.FlyYetiEntrance()
end
end})eSec:Slider({Title =("Fly speed"),Step =1,Value ={Min =5,Max =40,Default =math.clamp (tonumber(C.DESpeed )or 35,5,40)},Callback =
function(v)C.DESpeed =v s()
end})eSec:Slider({Title =("Height above enemy"),Step =1,Value ={Min =-10,Max =20,Default =math.clamp (tonumber(C.DEHeight )or 8,-10,20)},Callback =
function(v)C.DEHeight =v s()
end})eSec:Slider({Title =("Behind enemy offset"),Step =1,Value ={Min =0,Max =15,Default =math.clamp (tonumber(C.DEOffset )or 5,0,15)},Callback =
function(v)C.DEOffset =v s()
end})
local mSec=f:Section({Title =("Event Mechanics & Lobby"),Box =true,BoxBorder =true,Opened =false})do
local g=mSec:Group({})g:Toggle({Title =("Follow Grinch (ENTRANCE)"),Value =C.DEGrinchFollow ,Callback =
function(v)C.DEGrinchFollow =v s()
end})g:Space()g:Toggle({Title =("Auto Path Xmas"),Value =C.DEXmasPath ,Callback =
function(v)C.DEXmasPath =v s()
end})
end do
local g=mSec:Group({})g:Toggle({Title =("Boss Nutcracker King"),Desc =("Drops to safe ground while boss is Invulnerable"),Value =C.DENutcracker ,Callback =
function(v)C.DENutcracker =v s()
end})g:Space()g:Toggle({Title =("Auto join from lobby"),Value =C.DEAutoJoin ,Callback =
function(v)C.DEAutoJoin =v s()
end})
end do
local g=mSec:Group({})g:Toggle({Title =("Auto Continue reward"),Value =C.DEAutoContinue ,Callback =
function(v)C.DEAutoContinue =v s()
end})g:Space()g:Toggle({Title =("Auto Again (repeat)"),Value =C.DEAutoAgain ,Callback =
function(v)C.DEAutoAgain =v s()
end})
end mSec:Toggle({Title =("Also repeat after defeat"),Value =C.DERetryDefeat ,Callback =
function(v)C.DERetryDefeat =v s()
end})
local oSec=f:Section({Title =("Event Movement Options"),Box =true,BoxBorder =true,Opened =false})do
local g=oSec:Group({})g:Toggle({Title =("Relative height"),Desc =("Measured from the enemy, not the floor"),Value =C.DERelTarget ,Callback =
function(v)C.DERelTarget =v s()
end})g:Space()g:Toggle({Title =("Face the enemy"),Value =C.DEFace ,Callback =
function(v)C.DEFace =v s()
end})
end do
local g=oSec:Group({})g:Toggle({Title =("Lie flat"),Desc =("Body horizontal, weapon down"),Value =C.DEProne ,Callback =
function(v)C.DEProne =v s()
end})g:Space()g:Toggle({Title =("Noclip while farming"),Value =C.DENoclip ,Callback =
function(v)C.DENoclip =v s()
end})
end
end))()
end task.wait ()do((
function()
local f=Z.mkTab (
function()
return Z.fold (("Farm"),("swords"))
end,{Title =("Heroes");
[("Icon")]=("wand")})
local c=f:Section({Title =("Archmage Vex Auto Kill"),Box =true;
[("BoxBorder")]=true,Opened =true})
local I=c:Group({})t.VXEnabled =I:Toggle({Title =("Enable Vex Farm"),Value =C.VXEnabled ,Callback =
function(f)cd(f)
end})I:Space()Z.Kb (I,{Title =("Vex Farm Key"),Value =C.VXBind ;
[("Callback")]=
function(f)C.VXBind =f s()
end})c:Toggle({Title =("Auto repeat"),Desc =("Place Rift Key when Vex is gone");
[("Value")]=C.VXAutoRift ;
[("Callback")]=
function(f)C.VXAutoRift =f s()
end})c:Slider({Title =("Height above Vex");
[("Step")]=1,Value ={Min =0,Max =10;
[("Default")]=Id(C.VXHeight )};
[("Callback")]=
function(f)C.VXHeight =f s()
end})c:Slider({Title =("Fly speed"),Step =1;
[("Value")]={Min =5,Max =20;
[("Default")]=math.clamp (tonumber(C.VXSpeed )or 20,5,20)};
[("Callback")]=
function(f)C.VXSpeed =f s()
end})do
local f=c:Group({})f:Toggle({Title =("Starfall escape");
[("Desc")]=("Fly to a safe zone if the channel isn't broken in time"),Value =C.VXSafe ,Callback =
function(f)C.VXSafe =f s()
end})f:Space()f:Toggle({Title =("Lie flat"),Desc =("Body horizontal, weapon down");
[("Value")]=C.VXProne ,Callback =
function(f)C.VXProne =f s()
end})
end c:Toggle({Title =("Face the boss");
[("Value")]=C.VXFace ;
[("Callback")]=
function(f)C.VXFace =f s()
end})
local E=f:Section({Title =("Captain Blackpowder Auto Kill"),Box =true;
[("BoxBorder")]=true;
[("Opened")]=false})E:Paragraph({Title =("Before you start");
[("Desc")]=("Start the fight yourself (quest, level 300+). Once the Captain is on the ship the script flies above him. Use Auto Heal with Castle only turned off.")})
local Y=E:Group({})t.CPEnabled =Y:Toggle({Title =("Enable Captain Auto Kill"),Value =C.CPEnabled ,Callback =
function(f)Ed(f)
end})Y:Space()Z.Kb (Y,{Title =("Captain Auto Kill Key");
[("Value")]=C.CPBind ,Callback =
function(f)C.CPBind =f s()
end})E:Slider({Title =("Fly speed"),Step =1;
[("Value")]={Min =5;
[("Max")]=30;
[("Default")]=math.clamp (tonumber(C.CPSpeed )or 20,5,30)},Callback =
function(f)C.CPSpeed =f s()
end})E:Slider({Title =("Height above the Captain");
[("Step")]=1;
[("Value")]={Min =0;
[("Max")]=10,Default =math.clamp (tonumber(C.CPHeight )or 8,0,10)},Callback =
function(f)C.CPHeight =f s()
end})do
local f=E:Group({})f:Toggle({Title =("Lie flat"),Desc =("Body horizontal, weapon down");
[("Value")]=C.CPProne ;
[("Callback")]=
function(f)C.CPProne =f s()
end})f:Space()f:Toggle({Title =("Face the boss");
[("Value")]=C.CPFace ,Callback =
function(f)C.CPFace =f s()
end})
end
end))()
end task.wait ()do((
function()
local f=Z.mkTab (dd,{Title =("Misc"),Icon =("gauge")})
local c=f:Section({Title =("Performance"),Box =true,BoxBorder =true,Opened =true})
c:Paragraph({Title =("Client optimization"),Desc =("Performance Mode disables shadows, post-processing, particles, lights and water waves. Boost FPS lowers render quality and shadows. Both restore your original settings when turned off or when the script is killed.")})
t.PerfMode =c:Toggle({Title =("Performance Mode"),Desc =("Reduce visual effects for smoother gameplay"),Value =C.PerfMode ==true,Callback =
function(v)Z.PerfMode (v)
end})
c:Space()
t.FpsBoost =c:Toggle({Title =("Boost FPS"),Desc =("Lower rendering quality and disable shadows/effects"),Value =C.FpsBoost ==true,Callback =
function(v)Z.FpsBoost (v)
end})
c:Space()
t.RenderReduce =c:Toggle({Title =("Reduce Rendering"),Desc =("Turn off shadows, post-effects, particles/emitters, terrain decorations and lighting outlines for max FPS"),Value =C.RenderReduce ==true,Callback =
function(v)Z.RenderReduce (v)
end})
local wSec=f:Section({Title =("Weapon"),Box =true,BoxBorder =true,Opened =false})
wSec:Paragraph({Title =("Auto Equip Weapon"),Desc =("Re-equips a weapon from your Backpack when your hands are empty.")})
t.AutoEquipEnabled =wSec:Toggle({Title =("Auto Equip Weapon"),Desc =("Keep a weapon equipped automatically"),Value =C.AutoEquipEnabled ==true,Callback =
function(v)Z.AutoEquipWeapon (v)
end})
do
local c=f:Section({Title =("Misc Features"),Box =true;
[("BoxBorder")]=true;
[("Opened")]=true})
local I=c:Group({})t.InfJumpEnabled =I:Toggle({Title =("Enable Infinite Jump"),Value =C.InfJumpEnabled ,Callback =
function(f)Q(f)
end})I:Space()Z.Kb (I,{Title =("Inf Jump Key"),Value =C.InfJumpBind ,Callback =
function(f)C.InfJumpBind =f s()
end})
local E=c:Group({})t.NoclipEnabled =E:Toggle({Title =("Enable Noclip"),Value =C.NoclipEnabled ;
[("Callback")]=
function(f)N(f)
end})E:Space()Z.Kb (E,{Title =("Noclip Key");
[("Value")]=C.NoclipBind ;
[("Callback")]=
function(f)C.NoclipBind =f s()
end})t.AutoLootEnabled =c:Toggle({Title =("Auto Loot");
[("Desc")]=("Skip the reward screen"),Value =C.AutoLootEnabled ;
[("Callback")]=
function(f)C.AutoLootEnabled =f s()
end})c:Button({Title =("Reset Loot Stats"),Icon =("rotate-ccw");
[("Justify")]=("Center");
[("Callback")]=
function()(getgenv()).kw_loot ={coins =0;
[("xp")]=0,items ={}}
end})
local b=f:Section({Title =("Loot farmed");
[("Box")]=true,BoxBorder =true;
[("Opened")]=false})t.LootStatsPar =b:Paragraph({Title =("Total"),Desc =("Nothing yet")})
local d=1
local
function o(f,c)
local I=t.LootStatsPar 
if c~=d then
local E,Y=pcall(
function()
return b:Paragraph({Title =("Total"),Desc =f})
end)
if E and Y then
if I then pcall(
function()I:Destroy()
end)
end t.LootStatsPar =Y d=c
return
end
end
if I then pcall(
function()I:SetDesc(f)
end)
end
end KILL.spawn(
function()
local f=V..("/lootstats.json")
local c=getgenv()
if type(c.kw_loot )~=("table")then c.kw_loot ={coins =0,xp =0;
[("items")]={}}pcall(
function()
if isfile(f)then
local I=Y:JSONDecode(readfile(f))
if type(I)==("table")and type(I.items )==("table")then c.kw_loot ={coins =tonumber(I.coins )or 0;
[("xp")]=tonumber(I.xp )or 0;
[("items")]=I.items }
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
return I and(I[f]and I[f].Display )
end)
if c and(type(E)==("string")and E~=(""))then
return E
end
return tostring(f)
end
local
function b(f)
local c=(((tostring(math.floor (tonumber(f)or 0))):reverse()):gsub(("(%d%d%d)"),("%1,"))):reverse()
return(c:gsub(("^,"),("")))
end
local l=true
local d,X={},{}
local
function D(f,c,I)
local E=f[c]
if E and(os.clock ()-E.t <120 and E.n >0)then
local f=math.min (E.n ,I)E.n =E.n -f
return f
end
return 0
end
local
function M(f,c,I)
local E=f[c]
if not E or os.clock ()-E.t >=120 then E={n =0,t =0}f[c]=E
end E.n =E.n +I E.t =os.clock ()
end
local
function p(f,I)
local E=c.kw_loot E.items [f]=((tonumber(E.items [f])or 0))+I l=true
end pcall(
function()
local f=((F:WaitForChild(("Reward_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("ShowRewardPopup"),30)KILL.track(f.OnClientEvent :Connect(
function(f)
if type(f)~=("table")then
return
end
for f,I in ipairs(f)do
if type(I)==("table")then
local f=c.kw_loot 
local E=tonumber(I.Amount )or 1
if I.Kind ==("Coins")then f.coins =((tonumber(f.coins )or 0))+E l=true
elseif I.Kind ==("XP")then f.xp =((tonumber(f.xp )or 0))+math.max (E,tonumber(I.Boosted )or 0)l=true
elseif((I.Kind ==("Item")or I.Kind ==("Weapon")))and I.Id then
local f=tostring(I.Id )
local c=E-D(X,f,E)
if c>0 then p(f,c)M(d,f,c)
end
end
end
end
end))
end)pcall(
function()
local f=((F:WaitForChild(("UI_Engine"),30)):WaitForChild(("Remotes"),30)):WaitForChild(("NewItemPickup"),30)KILL.track(f.OnClientEvent :Connect(
function(f)
if type(f)~=("table")then
return
end
if f.id then f={f}
end
for f,c in ipairs(f)do
if type(c)==("table")and c.id then
local f=tostring(c.id )
local I=tonumber(c.count )or 1
local E=I-D(d,f,I)
if E>0 then p(f,E)M(X,f,E)
end
end
end
end))
end)
local s,a=nil,0
while task.wait (1)do
local I=c.kw_loot 
if I~=s then s=I l=true
end
if l then l=false
local c={}
if((tonumber(I.coins )or 0))>0 then c[#c+1]=("Coins: ")..b(I.coins )
end
if((tonumber(I.xp )or 0))>0 then c[#c+1]=("XP: ")..b(I.xp )
end
local F={}
for f,c in pairs(I.items )do F[#F+1]={E(f);
tonumber(c)or 0}
end table.sort (F,
function(f,c)
if f[2]~=c[2]then
return f[2]>c[2]
end
return f[1]<c[1]
end)
for f=1,math.min (#F,25),1 do c[#c+1]=F[f][1]..((" x")..b(F[f][2]))
end
if#F>25 then c[#c+1]=("... +")..((#F-25)..(" more"))
end
local d=#c>0 and table.concat (c,("\
"))or ("Nothing yet")o(d,math.max (#c,1))
if os.clock ()-a>5 then a=os.clock ()pcall(
function()
if not isfolder(V)then makefolder(V)
end writefile(f,Y:JSONEncode(I))
end)
else l=true
end
end
end
end)KILL.spawn(
function()
local f,c=pcall(
function()
local f=F:WaitForChild(("Reward_Engine"),30)
local c=f and f:WaitForChild(("Modules"),30)
local I=c and c:WaitForChild(("RewardScreen"),30)
return I and require(I)
end)
local I=getgenv()
if I.kw_rewardHook then
return
end
if not f or type(c)~=("table")or type(c.Show )~=("function")then I.kw_rewardHook =true KILL.spawn(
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
while task.wait (.1)do
if C.AutoLootEnabled and c.Enabled then
if os.clock ()-F>.3 then F=os.clock ()Y=Y%#E+1 pcall(
function()
local f=workspace.CurrentCamera .ViewportSize 
local c,F=f.X *E[Y][1],f.Y *E[Y][2]I:SendMouseButtonEvent(c,F,0,true,game,0)I:SendMouseButtonEvent(c,F,0,false,game,0)
end)
end
else F=0
end
end
end)
return
end I.kw_rewardHook =true
local E=c.Show 
local
function Y(f,c,I)
if C.AutoLootEnabled and(type(I)==("table")and I.pages )then task.delay (.25,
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
function()c.Show =
function(f,c,I)
if Y(f,c,I)then
return
end
return E(f,c,I)
end
end)
end
end)
end
local srSec=f:Section({Title = ("Stuck Recovery"),Box =true,BoxBorder =true,Opened =false})
srSec:Paragraph({Title = ("Unstick tools"),Desc = ("Fix Stuck clears your velocity and moves you to the nearest open spot. Auto Fix Stuck does it automatically.")})
local srGrp=srSec:Group({})
srGrp:Button({Title = ("Fix Stuck"),Desc = ("Unstick your character now"),Icon = ("life-buoy"),Justify = ("Center"),Callback =
function()
if Z.FixStuck then pcall(Z.FixStuck) end
end})
srGrp:Space()
Z.Kb(srGrp,{Title = ("Fix Stuck Key"),Value = C.FixStuckBind,Callback =
function(v)C.FixStuckBind =v s()
end})
t.AutoFixStuckEnabled =srSec:Toggle({Title = ("Auto Fix Stuck"),Desc = ("Automatically unstick when movement is blocked"),Value =C.AutoFixStuckEnabled ==true,Callback =
function(v)if Z.AutoFixStuck then Z.AutoFixStuck(v) end end})
srSec:Slider({Title = ("Stuck detect time (s)"),Step =0.5,Value ={Min =1,Max =15,Default =math.clamp(tonumber(C.AutoFixStuckDelay)or 4,1,15)},Callback =
function(v)C.AutoFixStuckDelay =v s()
end})
end))()
end task.wait ()do((
function()
local c=Z.mkTab (dd,{Title =("Settings"),Icon =("settings")})
local I=c:Section({Title =("Menu");
[("Box")]=true,BoxBorder =true;
[("Opened")]=true})Z.Kb (I,{Title =("Menu Toggle Key"),Value =C.MenuBind ,Callback =
function(f)C.MenuBind =f s()pcall(
function()dd:SetToggleKey(Enum.KeyCode [f]or Enum.KeyCode .Zero )
end)
end})
local E=I:Group({})t.NotifyEnabled =E:Toggle({Title =("Notifications"),Value =C.NotifyEnabled ==true,Callback =
function(f)C.NotifyEnabled =f s()
end})
if not Z.Mobile then E:Space()t.KeyWidget =E:Toggle({Title =("Keybind UI (drag me)"),Desc =("Show/hide the draggable keybind overlay");
[("Value")]=C.KeyWidget ==true;
[("Callback")]=
function(f)C.KeyWidget =f s()
local c=t.KW 
if c and c.refresh then pcall(c.refresh )
end
end})
end
do
local
function accClean(v)
local h=((tostring(v or (""))):gsub(("[^%x]"),("")))
if#h~=6 then
return ("DC3232")
end
return h:upper()
end
local
function accColor(h)
return Color3.fromRGB (tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5,6),16))
end
local
function accHex(col)
return string.format (("%02X%02X%02X"),math.floor (col.R *255+.5),math.floor (col.G *255+.5),math.floor (col.B *255+.5))
end
local ok=pcall(
function()
t.AccentCol =I:Colorpicker({Title =("Menu accent color"),Default =accColor (accClean (C.AccentCol )),Callback =
function(col)
if typeof(col)==("Color3")then
local h=accHex (col)
C.AccentCol =h
if Z.SetAccent then pcall(Z.SetAccent ,h)
end
s()
end
end})
end)
if not ok then
t.AccentCol =I:Input({Title =("Menu accent color (hex RRGGBB)"),Value =accClean (C.AccentCol ),Placeholder =("DC3232"),Callback =
function(v)
local h=(tostring(v or (""))):gsub(("[^%x]"),(""))
if#h==6 then
h=h:upper()C.AccentCol =h
if Z.SetAccent then pcall(Z.SetAccent ,h)
end
s()
end
end})
end
I:Button({Title =("Reset accent (red)"),Icon =("rotate-ccw"),Justify =("Center"),Callback =
function()
C.AccentCol =("DC3232")
if Z.SetAccent then pcall(Z.SetAccent ,("DC3232"))
end
if t.AccentCol then pcall(
function()
if t.AccentCol .Set then t.AccentCol :Set(accColor (("DC3232")),false)
end
end)
end
s()
end})
end
local Y=c:Section({Title =("ESP"),Box =true,BoxBorder =true,Opened =false})
local enSec=Y:Group({})t.EspEntityEnabled=enSec:Toggle({Title =("Entity ESP"),Desc =("Highlight + name, HP% and distance for mobs, bosses, heroes and enemy players"),Value =C.EspEntityEnabled ==true,Callback =
function(f)Z.EntityEsp (f)
end})
local enSub=Y:Group({})t.EspEntityMob=enSub:Toggle({Title =("Mobs"),Value =C.EspEntityMob ~=false,Callback =
function(f)C.EspEntityMob =f s()Z.EntityEspTick ()
end})enSub:Space()t.EspEntityBoss=enSub:Toggle({Title =("Bosses"),Value =C.EspEntityBoss ~=false,Callback =
function(f)C.EspEntityBoss =f s()Z.EntityEspTick ()
end})enSub:Space()t.EspEntityHero=enSub:Toggle({Title =("Heroes"),Value =C.EspEntityHero ~=false,Callback =
function(f)C.EspEntityHero =f s()Z.EntityEspTick ()
end})enSub:Space()t.EspEntityPlayer=enSub:Toggle({Title =("Enemy players"),Value =C.EspEntityPlayer ~=false,Callback =
function(f)C.EspEntityPlayer =f s()Z.EntityEspTick ()
end})Y:Slider({Title =("Entity max distance (studs)"),Step =50,Value ={Min =50,Max =5000,Default =math.clamp (tonumber(C.EspEntityDist )or 1000,50,5000)},Callback =
function(f)C.EspEntityDist =f s()Z.EntityEspTick ()
end})
Y:Paragraph({Title =("Portal ESP");
[("Desc")]=("Outlines the Vex and Abyssor portals through walls. Only portals closer than the distance below are outlined.")})t.EspPortals =Y:Toggle({Title =("Portal ESP"),Value =C.EspPortals ;
[("Callback")]=
function(f)Z.PortalEsp (f)
end})
local F=Y:Group({})F:Toggle({Title =("Vex portal");
[("Desc")]=("green outline by default");
[("Value")]=C.EspVex ==true;
[("Callback")]=
function(f)C.EspVex =f s()
end})F:Space()F:Toggle({Title =("Abyssor portal");
[("Desc")]=("blue outline by default");
[("Value")]=C.EspKraken ==true,Callback =
function(f)C.EspKraken =f s()
end})Y:Slider({Title =("Max distance (studs)");
[("Step")]=50;
[("Value")]={Min =100,Max =5000;
[("Default")]=math.clamp (tonumber(C.EspDist )or 1000,100,5000)};
[("Callback")]=
function(f)C.EspDist =f s()
end})t.EspArrows =Y:Toggle({Title =("Portal arrows"),Desc =("Arrows around the crosshair point to the Vex and Abyssor portals, with the distance"),Value =C.EspArrows ,Callback =
function(f)Z.PortalArrows (f)
end})Y:Slider({Title =("Arrow ring radius (px)"),Step =10,Value ={Min =40;
[("Max")]=300,Default =math.clamp (tonumber(C.EspArrowR )or 90,40,300)},Callback =
function(f)C.EspArrowR =f s()
end})Y:Slider({Title =("Arrow max distance (studs)");
[("Desc")]=("Arrows show the portal direction from far away, independent of Max distance above");
[("Step")]=500;
[("Value")]={Min =500,Max =20000,Default =math.clamp (tonumber(C.EspArrowD )or 15000,500,20000)};
[("Callback")]=
function(f)C.EspArrowD =f s()
end})
local b={EspVexCol =("36E07A");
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
return Color3.fromRGB (tonumber(f:sub(1,2),16),tonumber(f:sub(3,4),16),tonumber(f:sub(5,6),16))
end
local
function o(f)
return string.format (("%02X%02X%02X"),math.floor (f.R *255+.5),math.floor (f.G *255+.5),math.floor (f.B *255+.5))
end
local
function V(f,c,I)
local E=pcall(
function()t[("Col_")..I]=f:Colorpicker({Title =c,Default =d(l(C[I],b[I]));
[("Callback")]=
function(f)
if typeof(f)==("Color3")then C[I]=o(f)s()
end
end})
end)
if not E then f:Input({Title =c..(" (hex RRGGBB)"),Value =l(C[I],b[I]),Placeholder =("RRGGBB"),Callback =
function(f)
local c=(tostring(f or (""))):gsub(("[^%x]"),(""))
if#c==6 then C[I]=c:upper()s()
end
end})
end
end V(Y,("Vex portal outline color"),("EspVexCol"))V(Y,("Abyssor portal outline color"),("EspKrakenCol"))Y:Button({Title =("Reset ESP colors");
[("Icon")]=("rotate-ccw"),Justify =("Center");
[("Callback")]=
function()
for f,c in pairs(b)do C[f]=c
local I=t[("Col_")..f]
if I then pcall(
function()
if I.Set then I:Set(d(c))
elseif I.Update then I:Update(d(c))
end
end)
end
end s()f:Notify({Title =("ESP");
[("Content")]=("Colors reset.");
[("Duration")]=2})
end})
local X=c:Section({Title =("Configurations");
[("Box")]=true,BoxBorder =true;
[("Opened")]=true})
X:Paragraph({Title =("Config manager");
[("Desc")]=("Save your whole setup as a named config, then load it again without redoing every setting. Autoload applies the selected config automatically after a rejoin or teleport.")})
local cfgName=X:Input({Title =("Config name");
[("Value")]=(""),Placeholder =("e.g. farm-main")})
local cfgPick=X:Dropdown({Title =("Select config");
[("Values")]={"(no configs)"};
[("Value")]=("(no configs)")})
local
function cfgSelected()
local f=cfgPick and cfgPick.Value 
if type(f)==("table")then f=f[1]
end f=tostring (f or(""))
if f==("(no configs)")then
return ""
end
return f
end
local
function cfgCurrent()
return cfgClean (cfgName and cfgName.Value or(""))
end
local cfgDesc=X:Paragraph({Title =(""),
[("Desc")]=("")})
local
function cfgRefresh(pick)
local f=cfgList ()
local c={}
if#f==0 then c={"(no configs)"}
else
for I,name in ipairs(f)do c[#c+1]=name
end
end pcall(
function()cfgPick:SetValues (c)
end)
local I=cfgAutoloadName ()
if#f==0 then
pcall(
function()cfgPick:Set ("(no configs)",false)
end)
elseif pick and(pick~=(""))then
pcall(
function()cfgPick:Set (pick,false)
end)
else
pcall(
function()cfgPick:Set (f[1],false)
end)
end cfgDesc:SetTitle (("Autoload: ")..(I~=("")and I or ("none")))cfgDesc:SetDesc (("Stored configs: ")..(tostring (#f)))
end
local
function cfgDone(f,c,I)
task.defer (
function()f:Notify({Title =c,Content =I,Duration =3})
end)
end
local
function cfgConfirm(title,desc,label,risky,onConfirm)
local real=Z.Win and Z.Win._real
if not(real and type(real.AddDialog)==("function"))then
onConfirm()
return
end
local id=("cfg_%d_%d"):format(math.floor(os.clock()*1000)%1e7,math.random(1,9999))
pcall(
function()
real:AddDialog(id,{Title =title;Description =desc,AutoDismiss =true,OutsideClickDismiss =true,FooterButtons ={
{Title =("Cancel");Variant =("Secondary");Order =1},{Title =label;Variant =risky and ("Destructive")or ("Primary");Order =2;Callback =
function()onConfirm()
end}}})
end)
end
local M=X:Group({})M:Button({Title =("Create / save current settings"),Icon =("save"),Justify =("Center"),Callback =
function()
local c=cfgCurrent ()
if not c then f:Notify({Title =("Config"),Content =("Enter a config name first."),Duration =3})return
end
local
function save()
local I,E=cfgSave (c)
if I then cfgRefresh (c)cfgDone (f,("Config"),("Saved: ")..(tostring (E)))
else f:Notify({Title =("Config"),Content =tostring (E),Duration =3})
end
end
if isfile(cfgPath (c))then
cfgConfirm(("Overwrite config?"),(("A config named \"%s\" already exists. Saving will replace its stored settings."):format(c)),("Overwrite"),false,save)
else
save()
end
end})M:Space()M:Button({Title =("Load selected config"),Icon =("download"),Justify =("Center"),Callback =
function()
local I,E=cfgSelected ()
if I==("")then f:Notify({Title =("Config"),Content =("Select a config first."),Duration =3})return
end
if not isfile(cfgPath (I))then f:Notify({Title =("Config"),Content =("Config not found."),Duration =3})return
end
cfgConfirm(("Load config?"),(("This stops every running feature and applies the settings stored in \"%s\"."):format(I)),("Load"),false,
function()
if Z.StopAll then pcall(Z.StopAll)
end
local ok,res=cfgLoad (I)
if not ok then f:Notify({Title =("Config"),Content =tostring (res),Duration =3})return
end
if Z.Restore then pcall(Z.Restore)
end cfgRefresh (I)cfgDone (f,("Config"),("Loaded: ")..(tostring (res)))
end)
end})M:Space()M:Button({Title =("Overwrite selected config"),Icon =("file-down"),Justify =("Center"),Callback =
function()
local c=cfgSelected ()
if c==("")then f:Notify({Title =("Config"),Content =("Select a config first."),Duration =3})return
end
if not isfile(cfgPath (c))then f:Notify({Title =("Config"),Content =("Config not found."),Duration =3})return
end
cfgConfirm(("Overwrite config?"),(("The settings stored in \"%s\" will be replaced with your current setup. This cannot be undone."):format(c)),("Overwrite"),true,
function()
local I,E=cfgSave (c)
if I then cfgRefresh (c)cfgDone (f,("Config"),("Overwritten: ")..(tostring (E)))
else f:Notify({Title =("Config"),Content =tostring (E),Duration =3})
end
end)
end})M:Space()M:Button({Title =("Delete selected config"),Icon =("trash-2"),Risky =true,Justify =("Center"),Callback =
function()
local c=cfgSelected ()
if c==("")then f:Notify({Title =("Config"),Content =("Select a config first."),Duration =3})return
end
if not isfile(cfgPath (c))then f:Notify({Title =("Config"),Content =("Config not found."),Duration =3})return
end
cfgConfirm(("Delete config?"),(("The file \"%s\" will be removed. This cannot be undone."):format(c)),("Delete"),true,
function()
local I,E=cfgDelete (c)
if I then cfgRefresh ()cfgDone (f,("Config"),("Deleted: ")..(tostring (c)))
else f:Notify({Title =("Config"),Content =tostring (E),Duration =3})
end
end)
end})M:Space()M:Button({Title =("Set selected as autoload"),Icon =("pin"),Justify =("Center"),Callback =
function()
local c=cfgSelected ()
if c==("")then f:Notify({Title =("Config"),Content =("Select a config first."),Duration =3})return
end
if not isfile(cfgPath (c))then f:Notify({Title =("Config"),Content =("Config not found."),Duration =3})return
end
local cur=cfgAutoloadName ()
cfgConfirm(("Set autoload?"),((cur~=("")and ("Autoload changes from \"%s\" to \"%s\". This config will load automatically after a rejoin or teleport."):format(cur,c))or ("This config will load automatically after a rejoin or teleport.")),("Set autoload"),false,
function()
local I,E=cfgAutoloadSet (c)
if I then cfgRefresh (c)cfgDone (f,("Config"),("Autoload: ")..(tostring (c)))
else f:Notify({Title =("Config"),Content =tostring (E),Duration =3})
end
end)
end})M:Space()M:Button({Title =("Clear autoload"),Icon =("pin-off"),Justify =("Center"),Callback =
function()
local cur=cfgAutoloadName ()
if cur==("")then f:Notify({Title =("Config"),Content =("No autoload config is set."),Duration =3})return
end
cfgConfirm(("Clear autoload?"),(("\"%s\" will no longer load automatically on rejoin or teleport."):format(cur)),("Clear"),false,
function()
cfgAutoloadSet (nil)cfgRefresh ()cfgDone (f,("Config"),("Autoload cleared"))
end)
end})M:Space()M:Button({Title =("Refresh config list"),Icon =("refresh-cw"),Justify =("Center"),Callback =
function()
local n=#cfgList ()
cfgConfirm(("Refresh config list?"),(("Re-reads the config folder from disk. %d config(s) found."):format(n)),("Refresh"),false,
function()cfgRefresh ()cfgDone (f,("Config"),("List refreshed"))
end)
end})
local p=X:Group({})t.AutoHideMenu =p:Toggle({Title =("Hide menu on load"),Desc =("The menu starts closed every time the script loads"),Value =C.AutoHideMenu ==true,Callback =
function(v)C.AutoHideMenu =v s()
local key=(C.MenuBind ==("Zero")and ("0"))or tostring (C.MenuBind or ("0"))
pcall(
function()f:Notify({Title =("Hide menu on load"),Content =v and (("Menu will start hidden. Press [%s] to open."):format(key))or ("Menu will open on load."),Duration =3,Force =true})
end)
end})p:Space()t.AutoExec =p:Toggle({Title =("Auto execute after teleport"),Desc =("Re-runs the script on the next server and autoloads your saved config"),Value =C.AutoExec ==true,Callback =
function(v)
C.AutoExec =v s()
if v then
local c,I=false,nil
if Z.QueueExec then c,I=Z.QueueExec ()
end
if c then f:Notify({Title =("Auto Execute"),Content =("Queued for the next server."),Duration =3})
else f:Notify({Title =("Auto Execute"),Content =tostring (I or ("queue_on_teleport is not supported here.")),Duration =4})
end
elseif Z.ClearQueue then pcall(Z.ClearQueue)
end
end})p:Space()t.AutoExecURL =p:Input({Title =("Script URL"),Desc =("Leave empty to use the default arveliohub payload URL"),Value =tostring (C.AutoExecURL or("")),Placeholder =("https://..."),Callback =
function(c)C.AutoExecURL =tostring (c or(""))s()
if C.AutoExec and Z.QueueExec then pcall(Z.QueueExec)
end
end})X:Space()X:Button({Title =("Kill Script"),Desc =("Unload the menu and stop every running feature"),Icon =("power"),Risky =true,Justify =("Center"),Callback =
function()
if Z.Kill then Z.Kill ()
end
end})cfgRefresh ()
end))()
end
