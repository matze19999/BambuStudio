# Bambu Studio for Windows 11 ARM64EC

This local build targets Windows on Arm and uses the x64 Bambu Lab network plug-in through ARM64EC. Use Visual Studio 2022 with the ARM64 and ARM64EC C++ tools, CMake, Strawberry Perl and pkgconf. The build script uses the default installation paths from the local ARM64 build instructions.

Run `packaging\windows\build-arm64ec.cmd`. Then build the Setup executable with NSIS 3.13 from the repo root:

```powershell
& 'C:/Program Files (x86)/NSIS/makensis.exe' "/DAPP_DIR=$PWD/install-arm64ec" "/DSETUP_OUTPUT=$PWD/BambuStudio-02.09.02.62-Windows-ARM64EC-Setup.exe" packaging/windows/arm64ec.nsi
```

You can also pass absolute paths for both definitions. Setup downloads the pinned network plug-in archive from the Bambu Lab CDN, verifies SHA-256, and writes the DLLs to the installed application's `configuration\plugins` directory. That folder keeps the plug-in and settings separate from other Bambu Studio installations. The plug-in binaries are not included in the release assets.
