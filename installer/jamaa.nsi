; برنامج تنصيب جمعة. البناء: makensis -DSOURCE=<مجلد التطبيق> -DICON=<icon.ico> -DOUTPUT=<Jamaa-Setup.exe> jamaa.nsi
; التنصيب في حساب المستخدم، بلا صلاحيات المدير: هكذا التحديث التلقائي يقدر يبدل الملفات.
Unicode true
SetCompressor /SOLID lzma
!include MUI2.nsh

!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Jamaa"

Name "جمعة"
OutFile "${OUTPUT}"
InstallDir "$LOCALAPPDATA\Programs\Jamaa"
RequestExecutionLevel user
BrandingText " "
ShowInstDetails nevershow
ShowUninstDetails nevershow

!define MUI_ICON "${ICON}"
!define MUI_UNICON "${ICON}"
!define MUI_WELCOMEFINISHPAGE_BITMAP "side.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "side.bmp"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Jamaa.exe"
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Arabic"

; نطلب من التطبيق يغلق وحدو باش يحفظ عالم اللعبة، ومن بعد نغلقوه إذا بقى
!macro CloseApp
  nsExec::Exec 'taskkill /IM Jamaa.exe'
  Pop $0
  ${If} $0 == 0
    Sleep 4000
    nsExec::Exec 'taskkill /F /IM Jamaa.exe'
    Pop $0
    Sleep 500
  ${EndIf}
!macroend

Section
  !insertmacro CloseApp
  SetOutPath "$INSTDIR"
  File /r "${SOURCE}\*"
  File "/oname=jamaa.ico" "${ICON}"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  ; الأيقونة من ملف منفصل: تتبدل مع التنصيب بلا ما نمسو Jamaa.exe
  CreateShortcut "$DESKTOP\جمعة.lnk" "$INSTDIR\Jamaa.exe" "" "$INSTDIR\jamaa.ico"
  CreateShortcut "$SMPROGRAMS\جمعة.lnk" "$INSTDIR\Jamaa.exe" "" "$INSTDIR\jamaa.ico"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayName" "جمعة"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\jamaa.ico"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoRepair" 1
SectionEnd

; الإعدادات وعوالم السيرفر تبقى في %APPDATA%\Jamaa
Section "Uninstall"
  !insertmacro CloseApp
  SetOutPath "$TEMP"
  Delete "$DESKTOP\جمعة.lnk"
  Delete "$SMPROGRAMS\جمعة.lnk"
  DeleteRegKey HKCU "${UNINSTALL_KEY}"
  DeleteRegKey HKCU "Software\Classes\jamaa"
  ${If} ${FileExists} "$INSTDIR\Jamaa.exe"
    RMDir /r "$INSTDIR"
  ${EndIf}
SectionEnd
