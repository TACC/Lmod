family("modenv")
local mroot = os.getenv("MODULEPATH_ROOT")
append_path("MODULEPATH",pathJoin(mroot, "HPC"))

add_property("lmod","sticky")
