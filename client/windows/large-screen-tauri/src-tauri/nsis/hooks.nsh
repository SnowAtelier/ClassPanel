!macro NSIS_HOOK_POSTINSTALL
  ; Tauri 在更新安装或部分静默安装流程中会跳过快捷方式；这里兜底创建开始菜单快捷方式。
  CreateDirectory "$SMPROGRAMS\雪屋"
  CreateShortcut "$SMPROGRAMS\雪屋\雪屋.lnk" "$INSTDIR\${MAINBINARYNAME}.exe"
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  Delete "$SMPROGRAMS\雪屋\雪屋.lnk"
  RMDir "$SMPROGRAMS\雪屋"
!macroend
