-- 96_tab_api: tab/section helpers
function Z.mkTab(f,c)
if type(f)==("function")then f=f()
end
local I=f:Tab(c)Z._tabs =Z._tabs or{}Z._tabs [#Z._tabs +1]=I
if Z.LAZY [c.Title ]and C.LazyTabs ~=false then
return Z.LazyWrap (I,c.Title )
end
return I
end Z._folds ={}
