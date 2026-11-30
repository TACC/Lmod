-- -*- lua -*-

--------------------------------------------------------------------------
-- Lmod License
--------------------------------------------------------------------------
--
--  Lmod is licensed under the terms of the MIT license reproduced below.
--  This means that Lmod is free software and can be used for both academic
--  and commercial purposes at absolutely no cost.
--
--  ----------------------------------------------------------------------
--
--  Copyright (C) 2008-2025 Robert McLay
--
--  Permission is hereby granted, free of charge, to any person obtaining
--  a copy of this software and associated documentation files (the
--  "Software"), to deal in the Software without restriction, including
--  without limitation the rights to use, copy, modify, merge, publish,
--  distribute, sublicense, and/or sell copies of the Software, and to
--  permit persons to whom the Software is furnished to do so, subject
--  to the following conditions:
--
--  The above copyright notice and this permission notice shall be
--  included in all copies or substantial portions of the Software.
--
--  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
--  EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
--  OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
--  NONINFRINGEMENT.  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS
--  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN
--  ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
--  CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
--  THE SOFTWARE.
--
--------------------------------------------------------------------------

local sys_lua_path = "@sys_lua_path@"
if (sys_lua_path:sub(1,1) == "@") then
   sys_lua_path = package.path
end

local sys_lua_cpath = "@sys_lua_cpath@"
if (sys_lua_cpath:sub(1,1) == "@") then
   sys_lua_cpath = package.cpath
end

package.path   = sys_lua_path
package.cpath  = sys_lua_cpath

_G._DEBUG      = false
local posix    = require("posix")
local realpath = require("posix.stdlib").realpath
local arg_0    = realpath(arg[0])

local i,j = arg_0:find(".*/")
local LuaCommandName_dir = "./"
if (i) then
   LuaCommandName_dir = arg_0:sub(1,j)
end

package.path  = LuaCommandName_dir .. "../tools/?.lua;"      ..
                LuaCommandName_dir .. "../tools/?/init.lua;" ..
                LuaCommandName_dir .. "../shells/?.lua;"     ..
                LuaCommandName_dir .. "?.lua;"               ..
                sys_lua_path
package.cpath = LuaCommandName_dir .. "../lib/?.so;"..
                sys_lua_cpath

require("strict")
require("fileOps")

function main()
   local icnt     = 1
   local myFile   = arg[icnt]; icnt = icnt + 1
   local noFile   = arg[icnt]; icnt = icnt + 1
   local myDir    = arg[icnt]; icnt = icnt + 1
   local myLink   = arg[icnt]; icnt = icnt + 1
   local myLnkDir = arg[icnt]; icnt = icnt + 1

   local result   = not (not isFile(myLink) )

   io.stderr:write("isFile(myFile):   ",tostring(isFile(myFile)),"\n")
   io.stderr:write("isFile(noFile):   ",tostring(isFile(noFile)),"\n")
   io.stderr:write("isFile(myDir):    ",tostring(isFile(myDir)),"\n")
   io.stderr:write("isFile(myLnkDir): ",tostring(isFile(myLnkDir)),"\n")
   io.stderr:write("isFile(myLink):   ",tostring(result),"\n")
   io.stderr:write("exists(myFile):   ",tostring(exists(myFile)),"\n")
   io.stderr:write("exists(noFile):   ",tostring(exists(noFile)),"\n")
   io.stderr:write("exists(myDir):    ",tostring(exists(myDir)),"\n")
   io.stderr:write("isDir(myDir):     ",tostring(isDir(myDir)),"\n")
   io.stderr:write("isDir(myFile):    ",tostring(isDir(myFile)),"\n")
   io.stderr:write("isDir(myLink):    ",tostring(isDir(myLink)),"\n")
   io.stderr:write("isDir(noFile):    ",tostring(isDir(noFile)),"\n")
   io.stderr:write("isDir(myLnkDir):  ",tostring(isDir(myLnkDir)),"\n")
end
main()
