Unicode true
!include "MUI2.nsh"
!include "LogicLib.nsh"

!define APPNAME "小游戏大厅"
!define APPEXE "GameHub.exe"
!define VERSION "3.0.0"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\GameHubLxh0823"
!define WV2KEY "SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"

Name "${APPNAME}"
OutFile "GameHub-Setup-${VERSION}.exe"
InstallDir "$LOCALAPPDATA\Programs\${APPNAME}"
InstallDirRegKey HKCU "Software\GameHubLxh0823" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
BrandingText "${APPNAME} ${VERSION}"
Icon "icon.ico"
UninstallIcon "icon.ico"

; ---- 站点风格皮肤：深蓝底、蓝紫霓虹侧栏 ----
!define SKIN_BG   0x0A0F1E
!define SKIN_BG2  0x131B3D
!define SKIN_TEXT 0xDCE6FF
!define SKIN_DIM  0x8FA3C8
!define MUI_BGCOLOR "0A0F1E"
!define MUI_TEXTCOLOR "DCE6FF"
!define MUI_WELCOMEFINISHPAGE_BITMAP "sidebar.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "sidebar.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP "header.bmp"
!define MUI_HEADERIMAGE_UNBITMAP "header.bmp"
!define MUI_HEADERIMAGE_RIGHT
!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define MUI_ABORTWARNING
!define MUI_DIRECTORYPAGE_TEXT_TOP "安装程序将把 ${APPNAME} 安装到下面的文件夹。要安装到其他位置,请点击“浏览”选择文件夹。"
!define MUI_FINISHPAGE_RUN "$INSTDIR\${APPEXE}"
!define MUI_FINISHPAGE_RUN_TEXT "立即运行 ${APPNAME}"
!define MUI_FINISHPAGE_LINK "访问在线游戏大厅"
!define MUI_FINISHPAGE_LINK_LOCATION "https://turret-shooter-production.up.railway.app/"
!define MUI_FINISHPAGE_LINK_COLOR "4A9EFF"
!define MUI_WELCOMEPAGE_TITLE "欢迎使用 ${APPNAME}"
!define MUI_WELCOMEPAGE_TEXT "联机炮台、3D 枪战、纸飞机守卫战，还有一大堆经典小游戏，都在这里。$\r$\n$\r$\n本向导会把 ${APPNAME} 安装到你的电脑上。点击“下一步”继续。"
!define MUI_FINISHPAGE_TITLE "安装完成"
!define MUI_FINISHPAGE_TEXT "${APPNAME} 已经安装好了，桌面和开始菜单里都有快捷方式。$\r$\n$\r$\n点击“完成”退出安装向导。"
!define MUI_PAGE_CUSTOMFUNCTION_SHOW SkinInner
!insertmacro MUI_PAGE_WELCOME
!define MUI_PAGE_CUSTOMFUNCTION_SHOW SkinDir
!insertmacro MUI_PAGE_DIRECTORY
!define MUI_PAGE_CUSTOMFUNCTION_SHOW SkinInst
!insertmacro MUI_PAGE_INSTFILES
!define MUI_PAGE_CUSTOMFUNCTION_SHOW SkinInner
!insertmacro MUI_PAGE_FINISH
!define MUI_PAGE_CUSTOMFUNCTION_SHOW un.SkinInst
!insertmacro MUI_UNPAGE_CONFIRM
!define MUI_PAGE_CUSTOMFUNCTION_SHOW un.SkinInst
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "SimpChinese"


; ---- 皮肤辅助函数：把窗口和各控件刷成深色 ----
!macro SkinFrame
  SetCtlColors $HWNDPARENT ${SKIN_TEXT} ${SKIN_BG}
  GetDlgItem $0 $HWNDPARENT 1028
  SetCtlColors $0 ${SKIN_DIM} ${SKIN_BG}
  FindWindow $R9 "#32770" "" $HWNDPARENT
  SetCtlColors $R9 ${SKIN_TEXT} ${SKIN_BG}
!macroend
!macro SkinCtl id fg bg
  GetDlgItem $0 $R9 ${id}
  ${If} $0 <> 0
    SetCtlColors $0 ${fg} ${bg}
  ${EndIf}
!macroend

Function SkinInner
  !insertmacro SkinFrame
FunctionEnd

Function SkinDir
  !insertmacro SkinFrame
  !insertmacro SkinCtl 1006 ${SKIN_TEXT} ${SKIN_BG}
  !insertmacro SkinCtl 1019 ${SKIN_TEXT} ${SKIN_BG2}
  !insertmacro SkinCtl 1020 ${SKIN_DIM} ${SKIN_BG}
  !insertmacro SkinCtl 1023 ${SKIN_DIM} ${SKIN_BG}
  !insertmacro SkinCtl 1024 ${SKIN_DIM} ${SKIN_BG}
FunctionEnd

Function SkinInst
  !insertmacro SkinFrame
  !insertmacro SkinCtl 1006 ${SKIN_TEXT} ${SKIN_BG}
  !insertmacro SkinCtl 1016 ${SKIN_TEXT} ${SKIN_BG2}
FunctionEnd

Function un.SkinInst
  !insertmacro SkinFrame
  !insertmacro SkinCtl 1006 ${SKIN_TEXT} ${SKIN_BG}
  !insertmacro SkinCtl 1016 ${SKIN_TEXT} ${SKIN_BG2}
FunctionEnd

Section "Install"
  ; 本程序使用系统自带的 Edge WebView2(Win10/11 一般已内置)
  ReadRegStr $0 HKLM "${WV2KEY}" "pv"
  ReadRegStr $1 HKCU "Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" "pv"
  ${If} $0 == ""
  ${AndIf} $1 == ""
    MessageBox MB_OK|MB_ICONINFORMATION "未检测到 Microsoft Edge WebView2 运行时。\n程序可能无法启动,请先安装:\nhttps://developer.microsoft.com/microsoft-edge/webview2/"
  ${EndIf}

  SetOutPath "$INSTDIR"
  File "GameHub.exe"
  WriteUninstaller "$INSTDIR\uninstall.exe"
  CreateShortcut "$DESKTOP\${APPNAME}.lnk" "$INSTDIR\${APPEXE}"
  CreateDirectory "$SMPROGRAMS\${APPNAME}"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\${APPNAME}.lnk" "$INSTDIR\${APPEXE}"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\卸载 ${APPNAME}.lnk" "$INSTDIR\uninstall.exe"
  WriteRegStr HKCU "Software\GameHubLxh0823" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "${APPNAME}"
  WriteRegStr HKCU "${UNKEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\${APPEXE}"
  WriteRegStr HKCU "${UNKEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
  WriteRegDWORD HKCU "${UNKEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNKEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  ; 只删除自己安装的文件,不递归删除安装目录(用户可能选了已有文件夹)
  Delete "$INSTDIR\${APPEXE}"
  Delete "$INSTDIR\uninstall.exe"
  RMDir "$INSTDIR"
  Delete "$DESKTOP\${APPNAME}.lnk"
  RMDir /r "$SMPROGRAMS\${APPNAME}"
  RMDir /r "$LOCALAPPDATA\GameHub"
  DeleteRegKey HKCU "${UNKEY}"
  DeleteRegKey HKCU "Software\GameHubLxh0823"
SectionEnd
