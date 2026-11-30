_G._DEBUG             = false               -- Required by the new lua posix
local posix           = require("posix")

require("strict")
local hook    = require("Hook")
local function l_load_hook(t)
   local dbg = os.getenv("HOOK_DEBUG") 
   if (dbg == "TRUE") then
      io.stderr:write("DEBUG loading module: ",t.modFullName,", from: ",t.fn,"\n")
   end
end

local function l_unload_hook(t)
   local dbg = os.getenv("HOOK_DEBUG") 
   if (dbg == "TRUE") then
      io.stderr:write("DEBUG unloading module: ",t.modFullName,", from: ",t.fn,"\n")
   end
end

hook.register("load",   l_load_hook)
hook.register("unload", l_unload_hook)
