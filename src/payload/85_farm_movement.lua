-- 85_farm_movement: farm-time fly/noclip toggles
local
function r(f)
return math.clamp (tonumber(f)or 0,-10,20)
end
local m={flyByFarm =false;
[("noclipByUs")]=false}
local
function U()
if not C.FlyEnabled then m.flyByFarm =true G(true)j(("FlyEnabled"),true)
elseif not x.active then k()
end
end
local
function fd()
if m.flyByFarm and not((C.DGEnabled or C.DEEnabled or C.DEYetiEnabled or C.VXEnabled or C.DKEnabled or C.BSEnabled or C.CPEnabled or C.MagnetFarmEnabled ))then m.flyByFarm =false
if C.FlyEnabled then G(false)j(("FlyEnabled"),false)
end
end
end
Z._farmFlyOn =U
Z._farmFlyOff =fd
