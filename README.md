# Pony Engine Samples
Samples of projects on Pony Engine https://github.com/ZorPastaman/PonyEngine

Main branch always uses develop branch of the engine. Switch to a release branch to use a specific version of the engine.

All the samples load the engine automatically via CMake fetch content.
Every sample is a CMake preset.

## Prerequisites

- CMake 4.5;
- C\++ 23 compiler;
- Platform SDKs.

## Host and Target platoform requirements:

- CHAR_BIT == 8
- sizeof(float) == 4
- std::numeric_limits<float>::is_iec559 == true
- sizeof(double) == 8
- std::numeric_limits<double>::is_iec559 == true

## Supported platforms

List of supported platforms out of the box:

| Platform \ Compiler | MSVC   |
|:--------------------|:------:|
| Windows             | ✓      |

Tested versions:

- Windows 11 26H2, WindowsSDK 10.0.26100.0
- MSVC 14.52

## How to use

1. Download the repo.
2. Build and install a sample preset that you want.

See below how build and install according to a chosen method.

### Command line

1. Open the root folder of this repo in a command line.
2. Execute this chain of commands:
```
cmake --list-presets                 # Shows all the possible presets. Choose among them.
cmake --preset <preset>              # Configures the chosen preset.
cmake --build --preset <preset>      # Builds the chosen preset.
cmake --install "Build/Sample"       # Installs the chosen preset.
"Install/Sample/PonyEngineGame"      # Launches the built project.
```

### Visual Studio

1. Open the repo folder in Visual Studio.
2. Select a preset.
3. Select `PonyEngineGame.exe (Install)` as a target to run.
4. Run the target.

![VSUsage](ReadmeResources/VSUsage.png)

## Presets

All the presets follow this logic in naming:

`<SampleName> <Platform> <Sub-Platform> <Compiler> - <Build type>`

Sub-platform options depend on a platform. For example, for `Windows` they are `Console` and `GUI`.

The samples don't have to support all the possible variants of build targets. In many cases it would be an overkill.
For example, many samples support only `Console` sub-platform on `Windows` cause they don't need to show something graphically
and it lets keep the sample very simple.

By default, all the engine modules are static libs, and those libs are linked to the application. 
But they can be grouped together into DLLs, and those DLLs will be linked to the application.
It's controlled via CMake variable `PONY_MAKE_GROUPS`. The groups are predefined and follow relationship logic: all the logging modules are grouped together, all the resource modules are grouped together etc.

### Platforms

#### `Windows`

Sub-platforms:

1. `Console` - creates a console application for `Windows`.
2. `GUI` - creates a normal `Windows` application.

### Compilers

#### `MSVC`

MSVC requires some preparation before using CMake. You must set vc variables via `vcvarsall.bat`.
The details are here: https://learn.microsoft.com/en-us/cpp/build/building-on-the-command-line?view=msvc-170

If you use Visual Studio, it will do all the required preparations automatically.

### Build types

| Build type  | Debug   | Sybmols | Optimized | Engine log level | Game log level | Engine log stacktrace level | Game log stacktrace level | Make groups |
|:------------|:--------|:--------|:----------|:-----------------|:---------------|:----------------------------|:--------------------------|:-----------:|
| Debug       | &check; | &check; | -         | Debug            | Debug          | Error                       | Error                     | &check;     |
| Optimized   | &check; | &check; | &check;   | Info             | Info           | Fatal                       | Fatal                     | &check;     |
| Release     | -       | &check; | &check;   | Warning          | Info           | Fatal                       | Fatal                     | -           |
| Shipping    | -       | -       | &check;   | Error            | Error          | Fatal                       | Fatal                     | -           |

## How it works

The root [CMakeLists.txt](CMakeLists.txt) and [Presets](CMakePresets.json) run builds this way.

Pony Engine provides some tools that must be built for a host platform. Mainly, they are used to build game resources.
But because CMake doesn't allow to mix builds for two different target platforms, the tools are built via ExternalProject inside a sample build.
The tools toolchains are set in the presets for every host platform. Find variables like this `PONY_TOOLS_TOOLCHAIN_<PLATFORM>`.
If a platform toolchain isn't set, the toolchain isn't used.

All the engine modules that are supported by a target platform are turned on and built but sample targets have dependecies only on those engine modules that they actually use.

Main CMakeLists automatically adds a target of a selected sample. That's why they all have the target name `Sample`.
One of the most important parts is [EngineModulePostConfiguration](CMake/EngineModulePostConfiguration.cmake). 
It applies flags to built targets, creates DLL groups if requested and links the built modules to the application.

## Samples

| Sample group               | Description                                                                            |
|:---------------------------|:---------------------------------------------------------------------------------------|
| [Basic](Basic)             | Shows very basic usage of the engine. It's a great starting point to learn the engine. |
| [Application](Application) | Shows how to use different features of the application module.                         |
| [Time](Time)               | Shows how to use the time module.                                                      |
| [Log](Log)                 | Shows how to use the log module.                                                       |
| [Job](Job)                 | Shows how to use the job module.                                                       |
| [World](World)             | Shows how to use the world module.                                                     |
| [File](File)               | Shows how to use the file module.                                                      |
| [Resource](Resource)       | Shows how to use the resource module.                                                  |

The samples don't cover all the functions of the engine. Please, refer to the engine documentation for more.

## License

This repo is licensed under the [MIT License](LICENSE.md).
