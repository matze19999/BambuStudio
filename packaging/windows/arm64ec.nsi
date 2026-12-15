Unicode true
Name "Bambu Studio 02.09.02.62 for Windows ARM64EC"
RequestExecutionLevel user
InstallDir "$LOCALAPPDATA\Programs\Bambu Studio ARM64EC"
OutFile "${SETUP_OUTPUT}"
SetCompressor /SOLID lzma

!include "MUI2.nsh"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "Bambu Studio with the Bambu Lab network plug-in"
    InitPluginsDir
    SetOutPath "$PLUGINSDIR"
    DetailPrint "Downloading the network plug-in from Bambu Lab"
    nsExec::ExecToStack `"$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$$ErrorActionPreference='Stop'; $$zip=Join-Path (Get-Location) 'plugin.zip'; curl.exe --fail --silent --show-error --location 'https://public-cdn.bblmw.com/upgrade/studio/plugins/02.09.02.50/8c6a3bef27/win_arm_02.09.02.50.zip' --output $$zip; if ($$LASTEXITCODE) { exit 3 }; if ([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes($$zip))).Replace('-','') -ne '17C2C9ED89957E2E5C81B2D8AD3A103FF2BB9874C6E52905F6620EAF456C5C33') { exit 2 }; Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::ExtractToDirectory($$zip, (Join-Path (Get-Location) 'vendor'))"`
    Pop $0
    Pop $1
    DetailPrint $1
    StrCmp $0 0 installFiles
        MessageBox MB_ICONSTOP "Bambu Lab's network plug-in could not be downloaded or verified (error $0). Check your connection and run Setup again." /SD IDOK
        SetErrorLevel 1
        Quit
    installFiles:
        SetOutPath "$INSTDIR"
        File /r "${APP_DIR}\*"
        CreateDirectory "$INSTDIR\configuration\plugins"
        CopyFiles /SILENT "$PLUGINSDIR\vendor\*.dll" "$INSTDIR\configuration\plugins"
        IfErrors copyFailed
        CreateShortcut "$SMPROGRAMS\Bambu Studio ARM64EC.lnk" "$INSTDIR\bambu-studio.exe"
        Goto done
    copyFailed:
        MessageBox MB_ICONSTOP "Setup could not write the network plug-in. Close Bambu Studio and run Setup again." /SD IDOK
        SetErrorLevel 1
        Quit
    done:
SectionEnd
