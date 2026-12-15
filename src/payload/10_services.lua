-- 10_services: shared Roblox services, LocalPlayer and Camera
local c=game:GetService(("Players"))
local I=game:GetService(("RunService"))
local E=game:GetService(("UserInputService"))
local Y=game:GetService(("HttpService"))
local F=game:GetService(("ReplicatedStorage"))
local b=game:GetService(("CollectionService"))
local l=c.LocalPlayer 

-- Kill switch registry: every long-lived task/connection the payload creates is
-- registered here so "Kill Script" can stop it without touching other scripts.
if type(getgenv)==("function")then
local ok,env=pcall(getgenv)
if ok and type(env)==("table")then env.ARVELIOHUB_KILLED=nil
end
end
local KILL={conns={},threads={},killed=false}
function KILL.track(conn)
if conn then KILL.conns[#KILL.conns+1]=conn
end
return conn
end
function KILL.spawn(fn,...)
local co=task.spawn(fn,...)
if co then KILL.threads[#KILL.threads+1]=co
end
return co
end
function KILL.off()
KILL.killed=true
for i=#KILL.conns,1,-1 do
local conn=KILL.conns[i]
pcall(
function()
if conn.Connected then conn:Disconnect()
end
end)
end KILL.conns={}
local current=coroutine.running()
for i=#KILL.threads,1,-1 do
local co=KILL.threads[i]
if co and co~=current then pcall(task.cancel,co)
end
end KILL.threads={}
end
