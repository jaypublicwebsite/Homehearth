## Table of contents
* [General info](#general-info)
* [Technologies](#technologies)
* [Setup](#setup)
* [Running the game](#running-the-game)

## General info
This project has been developed using Visual Studio 2019, and it also builds with Visual Studio 2026.
It is mainly written in C++ and currently uses the DirectX 11 API for rendering. Whilst still in the early stages, it will one day change the way we look at game engine architecture and expand across all platorms known to mankind. It will feature an absolute non-latency, lagfree multiplayer networking system built from scratch using a completely new relationary multi-threaded system. Feel free to browse the Git repository and try this out for yourself.
	
## Technologies
This project is created with:
* Visual Studio 2019 (v142 toolset) or Visual Studio 2026 (v145 toolset)
* DirectX: 11.0
* Premake5 (5.0.0-alpha16, included in `ThirdParty/Premake5`)
	
## Setup
To run this project, clone and install it locally using:

```
$ git clone https://github.com/Swizzman/DV1573_Stort_Spel
```

Install Visual Studio with the **Desktop development with C++** workload, which includes the MSVC compiler and a Windows SDK.

The solution and project files are not stored in the repository. Generate them by running the script for your Visual Studio version:

| Visual Studio | Script |
|---|---|
| 2019 | `build_project.bat` |
| 2026 | `build_project_vs2026.bat` |

Then open `Workspace.sln` and build. Run the script again whenever you add or remove source files, because Premake picks up files when it generates the projects. `clean_project.bat` removes the generated files and all build output.

The bundled Premake has no built-in Visual Studio 2026 target, so `premake5.lua` defines a `vs2026` target. It generates the same project format as `vs2019`, set to the VS2026 compiler (v145).

## Running the game
Homehearth is multiplayer, so the game needs the server (`NetServer`) to be running before it can connect. To start both with F5:

1. Right-click the solution and choose **Configure Startup Projects**.
2. Select **Multiple startup projects** and set both `NetServer` and `Game` to **Start**.
3. Move `NetServer` above `Game` so the server starts first.

The game connects to `127.0.0.1` on port `4950` by default. To stop the server, type `/stop` in its console window.

Each build copies the runtime DLLs (assimp and irrKlang) from `Assets/Dlls` next to the executables. If you start an executable outside Visual Studio, start it from its project folder (`Game/` or `NetServer/`), because shaders and assets are loaded relative to that folder.
