# 3DMMEx

3DMMEx is a source port of [Microsoft 3D Movie Maker](https://github.com/microsoft/Microsoft-3D-Movie-Maker) that aims to preserve the classic 3D Movie Maker experience while adding minor enhancements for an improved user experience.

3DMMEx builds upon the amazing work of the [3DMMForever](https://github.com/foone/3DMMForever) project.

## Features

* Cross-platform support
  * SDL2 graphics/input support
  * Linux and macOS platform support
* Portability improvements
  * Supports compiling with Visual Studio 2022, Clang and GCC
  * 64-bit support: supports compiling for x64 and ARM64
  * Inline assembly language code replaced with portable C++
  * Unit tests
* Usability improvements
  * Improved mouse input handling
  * New keyboard shortcuts for scrolling in browser dialogs
  * High-quality sound import

## Getting Started

Windows and macOS users can download a release from the [releases page](https://github.com/benstone/3DMMEx/releases). Unpack the ZIP file and run 3DMOVIE.EXE / 3D Movie Maker. Linux users can follow the build instructions below to compile from source.

3DMMEx will default to running in full-screen mode. You can switch to windowed mode by pressing Alt-Enter.

On Windows you can change application settings by pressing Ctrl-Shift-I to open the Product Information dialog box. There is no settings UI for Linux/macOS yet, so to change settings you will need to edit the configuration file and restart. This file is located in:

* Windows: `%APPDATA%\3DMMEx\3dmovie.ini`
* macOS: `~/Library/Application Support/3DMMEx/3dmovie.ini`
* Linux: `${XDG_CONFIG_HOME}/3DMMEx/3dmovie.ini` or `~/.config/3DMMEx/3dmovie.ini`

For help with making a movie, check out the Help Machine in the Studio or the tutorials in the Projects Room.

## Build

### Requirements

* CMake 3.28+
* Ninja build
* Windows:
  * Visual Studio 2022
    * Desktop development with C++ workload
    * Clang (optional)
* Linux:
  * GCC
  * Development libraries for SDL2, SDL2_ttf, D-Bus and Fontconfig
  * GStreamer development libraries (optional: enables video playback)
  * Zenity (optional: used for dialog boxes)
  * [Comic Sans MS font](https://corefonts.sourceforge.net/) (optional but strongly recommended!)
  * Installing dependencies:
    * Ubuntu: `sudo apt install build-essential cmake ninja-build pkg-config libsdl2-dev libsdl2-ttf-dev libdbus-1-dev libfontconfig1-dev`
    * For video playback, also install `libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev`
    * For native message box dialogs, install `zenity` (only required for non-X11 systems)
    * Native file dialogs require an XDG Desktop Portal backend. You can disable this by setting the CMake option `NFD_PORTAL=OFF`.
* macOS:
  * Xcode tools
  * vcpkg
    * vcpkg will download and build SDL2, Fontconfig, FluidSynth, and their dependencies.
    * Some dependencies require autotools when building. You can install that with Homebrew: `brew install autoconf autoconf-archive automake libtool`

### Building

Use CMake to build the project. The project includes a CMakePresets.json file that specifies [build presets](https://cmake.org/cmake/help/latest/manual/cmake-presets.7.html).

#### Building on Windows

* Open the Developer Command Prompt for Visual Studio 2022 (or use a tool such as [VCVars](https://github.com/bruxisma/VCVars) to add the build tools to your path)
* Run `cmake --preset <preset-name>`:
  * x86 Debug build: `x86-msvc-debug`
    * Debug builds are recommended for local development and testing, as they have additional runtime checking that helps to identify bugs.
  * x86 Release build: `x86-msvc-relwithdebinfo`
  * There are additional presets for x64 builds and compiling with Clang instead of the Visual C++ compiler
* Run `cmake --build build\<preset-name> --target install`
  * The `--target install` is optional but recommended. This will create a directory `dist\<preset-name>` with the directory layout required for 3DMM to run.
  * Kauai development tools (eg. Chelp, Ched) are not built by default. You can build them by building the `tools` target.
* To run tests, run `ctest --test-dir build\<preset-name>`
* To build a release package, run `cmake --build build\<preset-name> --target dist`
  * A ZIP archive containing a portable install is created in the build directory.
  * If WiX is installed, an MSI package is also created.

#### Building on macOS

* Set `VCPKG_ROOT` to your vcpkg checkout
* Run `cmake --preset <preset-name>`
  * Apple Silicon / ARM64: `arm64-macos-debug` or `arm64-macos-relwithdebinfo`
  * Intel: `x86_64-macos-debug` or `x86_64-macos-relwithdebinfo`
* Run `cmake --build build/<preset-name> --target install`
* To run 3DMM, run `dist/<preset-name>/3D Movie Maker.app`
  * The current deployment target is macOS 12.0 and later

#### Building on Linux

* Make sure CMake 3.28 or newer and Ninja are installed. Some Linux distributions ship an older CMake; the version requirement applies even if the `cmake` package is installed.
* Configure and build:
  ```sh
  cmake --preset sdl-relwithdebinfo
  cmake --build build/sdl-relwithdebinfo --target install
  ```
  Use `sdl-debug` instead of `sdl-relwithdebinfo` for a Debug build.
* To run tests, run `ctest --test-dir build/sdl-relwithdebinfo`.
* To run 3DMM, run `./dist/sdl-relwithdebinfo/3dmovie`.

## Contributing

See [CONTRIBUTING.MD](CONTRIBUTING.md) for information on how to contribute to 3DMMEx.

If you have questions, please create a GitHub issue or post in the project's [Discussions page](https://github.com/benstone/3DMMEx/discussions).

## Legal stuff

The following sections have been carried over from the original 3D Movie Maker [GitHub repository](https://github.com/microsoft/Microsoft-3D-Movie-Maker) released by Microsoft in May 2022.

### Code cleanup

This code was restored from the Microsoft corporate archives and cleared for release.

* Developer names and aliases were removed, with the exception of current employees who worked on the
  original release who consented to keeping their names in place
* The archive consisted of several CDs, some of which were for alternate builds or products, and
  have been excluded
* The code does not build with today's engineering tools, and is released as-is.

### Trademarks

This project may contain trademarks or logos for projects, products, or services. Authorized use of Microsoft
trademarks or logos is subject to and must follow
[Microsoft's Trademark & Brand Guidelines](https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks/usage/general).
Use of Microsoft trademarks or logos in modified versions of this project must not cause confusion or imply Microsoft sponsorship.
Any use of third-party trademarks or logos are subject to those third-party's policies.

This repo includes a build from 1995 of BRender from Argonaut software. Approval to open source BRender as MIT was given in an email from Jez San, former CEO of Argonaut. Other versions of BRender exist at <https://github.com/foone/BRender-v1.3.2> and <https://github.com/foone/BRender-1997> Thanks to Jez and the whole BRender team for their hard work on this amazing engine. A full historical list of BRender contributors is available at <https://github.com/foone/BRender-v1.3.2/blob/main/README.md>

This repo does NOT include the SoftImage SDK "./DKIT" from 1992.

Jez also offered this interesting BRender anecdote in an email:

```
When Sam Littlewood designed BRender, he didn’t write the code. And then document it.  
The way most things were built at the time.
First, he wrote the manual.  The full documentation
That served as the spec.  Then the coding started.
```
