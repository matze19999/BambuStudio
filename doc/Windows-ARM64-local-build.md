# Windows ARM64 local build

Prerequisites used: Windows 11 ARM64, Visual Studio Community 2022 17.14 with NativeDesktop and ARM64 tools, Strawberry Perl 5.42.3.1, pkgconf 3.0.11. The script assumes their default installation paths. Run build_windows_arm64.cmd from the repository root. Output: install-arm64. No GitHub Actions required.

This builds native ARM64, not ARM64EC. All 36 packaged EXE/DLL files were checked for PE machine AA64. Release install target completed successfully. The application was launched with a separate --datadir test directory; the German setup wizard and WebView2 homepage rendered successfully. Slicing and printer/cloud communication were not tested. The proprietary Bambu network plugin is not included; an x64 plugin cannot be loaded by this native ARM64 process.

Local build fixes: use an available FFmpeg 7.1 monthly archive with SHA256 verification; disable GLUT discovery for TIFF tools; include Windows headers outside OpenMeshCraft's namespace; extract Node.js with CMake; select ARM64 GMP/MPFR imports explicitly rather than Strawberry Perl's x64 libraries. The build host tools Node and pnpm remain x64 and run under Windows emulation; the delivered application and DLLs are ARM64.
