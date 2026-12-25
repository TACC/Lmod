-- -*- lua -*-
local name    = myModuleName()
local version = myModuleVersion()
help(string.format("%s %s\nBuilt with GCC 13.2\n", name, version))

whatis("Name: " .. name)
whatis("Version: " .. version)
whatis("Description: " .. name .. " built with GCC 13.2")

setenv("BUG_HOME", pathJoin("/path/to/bug", name, version))
