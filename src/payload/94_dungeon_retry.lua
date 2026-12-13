-- 94_dungeon_retry: shared dungeon result listener / auto-repeat
local
function ld(f,c,I)
return math.clamp (tonumber(f)or c,c,I)
end task.spawn (
function()
local c=F:WaitForChild(("Dungeons_Engine"),30)
local I=c and c:WaitForChild(("Remotes"),10)
local E=I and I:WaitForChild(("Result"),10)
local Y=I and I:WaitForChild(("Choice"),10)
if not((E and Y))then
return
end
local b,l=0,false E.OnClientEvent :Connect(
function(c,I)
if c~=("state")or type(I)~=("table")then
return
end
local E,F
local d=C.DFEnabled and C.DFAutoRepeat 
local o=C.DKEnabled and C.DKAutoRepeat 
if I.key ==("DraculaCastle")then
return
elseif I.key ==("Dark")then E,F=o,C.DKRetryDefeat 
elseif I.key ~=nil then E,F=d,C.DFRetryDefeat 
else E,F=(d or o),(C.DFRetryDefeat or C.DKRetryDefeat )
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
end)
end)
