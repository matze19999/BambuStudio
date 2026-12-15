@echo off
setlocal
cd /d "%~dp0..\.."
set GIT_CONFIG_COUNT=0
set PATH=C:\Strawberry\perl\bin;%PATH%
call "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -arch=arm64 -host_arch=arm64
if errorlevel 1 exit /b 1
cmake -S deps -B deps/build-ec -G "Visual Studio 17 2022" -A ARM64EC -DDESTDIR="%CD%/deps/build-ec/stage" -DDEP_DEBUG=OFF
if errorlevel 1 exit /b 1
cmake --build deps/build-ec --config Release --parallel 8
if errorlevel 1 exit /b 1
cmake -S . -B build-arm64ec -G "Visual Studio 17 2022" -A ARM64EC -DPKG_CONFIG_EXECUTABLE="C:/Program Files/pkgconf-3.0.11/pkg-config.exe" -DBBL_RELEASE_TO_PUBLIC=1 -DBBL_INTERNAL_TESTING=0 -DCMAKE_PREFIX_PATH="%CD%/deps/build-ec/stage/usr/local" -DCMAKE_INSTALL_PREFIX="%CD%/install-arm64ec" -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 exit /b 1
cmake --build build-arm64ec --target install --config Release --parallel 8
