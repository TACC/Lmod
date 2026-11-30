family("modenv")
local mroot = os.getenv("MODULEPATH_ROOT")

prepend_path("MODULEPATH", pathJoin(mroot,"EESSI"))

depends_on("EESSI")

add_property("lmod","sticky")
