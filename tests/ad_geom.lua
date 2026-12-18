-- Self-check for the Auto Dodge box math (no Roblox API).
-- Run: python -c "import lupa;lupa.LuaRuntime().execute(open('tests/ad_geom.lua').read())"
local function inBox(pos,cf,size,pad)
local r=cf:PointToObjectSpace(pos)
return math.abs(r.X)<=size.X *.5+pad and math.abs(r.Y)<=size.Y *.5+pad and math.abs(r.Z)<=size.Z *.5+pad
end
-- Stand-in for CFrame with axis-aligned box: center + size only.
local function cfNew(x,y,z)
local self={}
function self:PointToObjectSpace(p)
return {X=p.X-x,Y=p.Y-y,Z=p.Z-z}
end
return self
end
local box=cfNew(0,0,-10) -- spans z -15..-5, x -3..3, y -4..4 (size 6,8,10)
local size={X=6,Y=8,Z=10}
assert(inBox({X=0,Y=0,Z=-10},box,size,0),"box center is inside")
assert(inBox({X=2.9,Y=3.9,Z=-14.9},box,size,0),"near corner is inside")
assert(not inBox({X=3.1,Y=0,Z=-10},box,size,0),"just outside X is outside")
assert(not inBox({X=0,Y=0,Z=-4.9},box,size,0),"just past the back edge is outside")
assert(inBox({X=3.1,Y=0,Z=-10},box,size,0.5),"padding widens the box")
assert(not inBox({X=0,Y=0,Z=-4.4},box,size,0.5),"padding still stops at 0.5")
-- threat sits ahead of a player at the origin: player at origin is outside
-- that box, but a player at z=-8 is inside and must be asked to move.
assert(not inBox({X=0,Y=0,Z=0},box,size,2.5),"origin is clear of the box")
assert(inBox({X=0,Y=0,Z=-8},box,size,2.5),"player inside the box triggers")
-- Vertical escape: how far up clears the box we stand in.
local function upNeed(pos,cf,size,pad)
local r=cf:PointToObjectSpace(pos)
if math.abs(r.X)>size.X*.5+pad or math.abs(r.Z)>size.Z*.5+pad then
return 0
end
local need=size.Y*.5+4-r.Y
return need>0 and need or 0
end
assert(upNeed({X=0,Y=0,Z=-10},box,size,3)==8,"standing in the box needs 8 up")
assert(upNeed({X=0,Y=0,Z=0},box,size,3)==0,"clear on XZ needs no climb")
assert(upNeed({X=0,Y=5,Z=-10},box,size,3)==3,"already high only needs 3 more")
assert(upNeed({X=0,Y=9,Z=-10},box,size,3)==0,"above the padded box needs no climb")
print("ad_geom: 12 checks passed")
