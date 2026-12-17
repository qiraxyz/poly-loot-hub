-- 94_dungeon_retry: shared dungeon result listener / auto-repeat
local
function ld(f,c,I)
return math.clamp (tonumber(f)or c,c,I)
end KILL.spawn(
function()
local c=F:WaitForChild(("Dungeons_Engine"),30)
local I=c and c:WaitForChild(("Remotes"),10)
local E=I and I:WaitForChild(("Result"),10)
local Y=I and I:WaitForChild(("Choice"),10)
if not((E and Y))then
return
end
local b,l=0,false KILL.track(E.OnClientEvent :Connect(
function(c,I)
if c~=("state")or type(I)~=("table")then
return
end
local E,F
local dg=C.DGEnabled and C.DGAutoAgain 
local de=C.DEEnabled and C.DEAutoAgain 
local o=C.DKEnabled and C.DKAutoRepeat 
if I.key ==("Dark")then E,F=(o or dg),(C.DKRetryDefeat or C.DGRetryDefeat )
elseif I.key ==("Xmas")or I.key ==("YetiPeak")or I.key ==("Grinch")or I.key ==("Christmas")then E,F=de,C.DERetryDefeat 
elseif I.key ~=nil then E,F=(dg or de),(C.DGRetryDefeat or C.DERetryDefeat )
else E,F=(dg or de or o),(C.DGRetryDefeat or C.DERetryDefeat or C.DKRetryDefeat )
end
if not E then
return
end
if I.mine ==("again")or I.state ==("starting")then
return
end
if I.outcome ==("defeat")and not F then
return
end
if I.cost and I.cost .ok ==false then
if not l then l=true f:Notify({Title =("Dungeon Farm"),Content =("Auto repeat: not enough tickets/cost");
[("Duration")]=4})
end
return
end l=false
if I.session ==nil or os.clock ()-b<3 then
return
end b=os.clock ()
local V=I.session task.delay (1.5,
function()pcall(
function()Y:FireServer(("again"),V)
end)
end)
end))
end)
