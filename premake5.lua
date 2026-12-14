-- Visual Studio 2026 support.
-- The bundled Premake (5.0.0-alpha16) only knows actions up to vs2019. VS2026 still
-- reads that project format, so "vs2026" reuses the vs2019 generator with the
-- VS2026 compiler toolset (v145).
if not premake.action.get("vs2026") then
    local vs2019 = premake.action.get("vs2019")
    newaction(table.merge(vs2019, {
        trigger     = "vs2026",
        shortname   = "Visual Studio 2026",
        description = "Generate Visual Studio 2026 project files",
        toolset     = "msc-v145",
        vstudio     = { versionName = "Version 18" }
    }))
end

-- Solution configuration file.
workspace "Workspace"
    system "Windows"
    architecture "x86_64"
    flags { 
        "MultiProcessorCompile" 
    }
    
    configurations {
        "Debug",
        "Release"
    }
	-- Set the startup project.
    startproject "Game"
		targetname "Homehearth"



outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

-- Subprojects.
include "Game"
include "NetServer"
include "Engine"



-- Clean.
newaction {
    trigger = "clean",
    description = "Remove all binaries and intermediate binaries, and vs files.",
    execute = function()
        print("Removing binaries")
        os.rmdir("Engine/build/bin")
        os.rmdir("Game/build/bin")
        os.rmdir("NetServer/build/bin")

        print("Removing intermediate binaries")
        os.rmdir("Engine/build/bin-int")
        os.rmdir("Game/build/bin-int")
        os.rmdir("NetServer/build/bin-int")

        print("Removing project files")
        os.rmdir("./.vs")
        os.remove("**.sln")
        os.remove("**.vcxproj")
        os.remove("**.vcxproj.filters")
        os.remove("**.vcxproj.user")
        print("Done")
    end
}