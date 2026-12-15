@echo off
setlocal
set GIT_CONFIG_COUNT=0
set PATH=C:\Strawberry\perl\bin;C:\Strawberry\c\bin;%PATH%
call "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -arch=arm64 -host_arch=arm64
if errorlevel 1 exit /b 1
cmake -S deps -B deps/build -G "Visual Studio 17 2022" -A ARM64 -DDESTDIR="%CD%/deps/build/BambuStudio_dep" -DCMAKE_BUILD_TYPE=Release -DDEP_DEBUG=OFF
if errorlevel 1 exit /b 1
cmake --build deps/build --config Release --parallel 8
if errorlevel 1 exit /b 1
cmake -S . -B build-arm64 -G "Visual Studio 17 2022" -A ARM64 -DPKG_CONFIG_EXECUTABLE="C:/Program Files/pkgconf-3.0.11/pkg-config.exe" -DGMP_LIBRARY_RELEASE="%CD%/deps/build/BambuStudio_dep/usr/local/lib/libgmp-10.lib" -DGMP_LIBRARY_DEBUG="%CD%/deps/build/BambuStudio_dep/usr/local/lib/libgmp-10.lib" -DMPFR_LIBRARIES="%CD%/deps/build/BambuStudio_dep/usr/local/lib/libmpfr-6.lib" -DBBL_RELEASE_TO_PUBLIC=1 -DBBL_INTERNAL_TESTING=0 -DCMAKE_PREFIX_PATH="%CD%/deps/build/BambuStudio_dep/usr/local" -DCMAKE_INSTALL_PREFIX="%CD%/install-arm64" -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 exit /b 1
cmake --build build-arm64 --target install --config Release --parallel 8
exit /b %errorlevel%
