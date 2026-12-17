Unicode True
!include "MUI2.nsh"
Name "NM Hub Intelligence 1.0.2"
OutFile "NM-Hub-Intelligence-Setup-1.0.2.exe"
InstallDir "$LOCALAPPDATA\Programs\NM Hub Intelligence"
InstallDirRegKey HKCU "Software\d74fdc7b-8a5e-52a8-a896-30579ea39080" "InstallLocation"
RequestExecutionLevel user
SetCompressor /SOLID lzma
VIProductVersion "1.0.2.0"
VIAddVersionKey "ProductName" "NM Hub Intelligence"
VIAddVersionKey "ProductVersion" "1.0.2"
VIAddVersionKey "FileVersion" "1.0.2"
VIAddVersionKey "FileDescription" "Instalador de NM Hub Intelligence"
VIAddVersionKey "LegalCopyright" "NMHealth"
!define MUI_WELCOMEPAGE_TEXT "Antes de atualizar, faça uma cópia de segurança dos dados e feche NM Hub Intelligence, inclusive na bandeja do Windows. Os arquivos de dados serão mantidos."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\NM Hub Intelligence.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "PortugueseBR"
Section
 SetShellVarContext current
 SetOutPath "$INSTDIR"
 IfFileExists "$INSTDIR\NM Hub Intelligence.exe" 0 ready
 ClearErrors
 FileOpen $0 "$INSTDIR\NM Hub Intelligence.exe" a
 IfErrors locked
 FileClose $0
 Goto ready
 locked:
 MessageBox MB_ICONSTOP|MB_OK "Feche NM Hub Intelligence e tente novamente." /SD IDOK
 SetErrorLevel 2
 Abort
 ready:
 SetOverwrite on
 File /r "app\*.*"
 WriteUninstaller "$INSTDIR\Uninstall NM Hub Intelligence.exe"
 WriteRegStr HKCU "Software\d74fdc7b-8a5e-52a8-a896-30579ea39080" "InstallLocation" "$INSTDIR"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "DisplayName" "NM Hub Intelligence 1.0.2"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "DisplayVersion" "1.0.2"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "DisplayIcon" "$INSTDIR\NM Hub Intelligence.exe"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "InstallLocation" "$INSTDIR"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "UninstallString" '"$INSTDIR\Uninstall NM Hub Intelligence.exe" /currentuser'
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080" "Publisher" "NMHealth"
 CreateShortcut "$DESKTOP\NM Hub Intelligence.lnk" "$INSTDIR\NM Hub Intelligence.exe"
 CreateShortcut "$SMPROGRAMS\NM Hub Intelligence.lnk" "$INSTDIR\NM Hub Intelligence.exe"
SectionEnd
Section "Uninstall"
 SetShellVarContext current
 Delete "$DESKTOP\NM Hub Intelligence.lnk"
 Delete "$SMPROGRAMS\NM Hub Intelligence.lnk"
 !include "files.nsh"
 Delete "$INSTDIR\Uninstall NM Hub Intelligence.exe"
 RMDir "$INSTDIR\locales"
 RMDir "$INSTDIR\resources"
 RMDir "$INSTDIR"
 DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\d74fdc7b-8a5e-52a8-a896-30579ea39080"
 DeleteRegValue HKCU "Software\d74fdc7b-8a5e-52a8-a896-30579ea39080" "InstallLocation"
SectionEnd
