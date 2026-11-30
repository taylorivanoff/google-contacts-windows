; Startup + google-contacts-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Contacts" '"$INSTDIR\Google Contacts.exe"'
  WriteRegStr HKCU "Software\Classes\google-contacts-windows" "" "URL:Google Contacts"
  WriteRegStr HKCU "Software\Classes\google-contacts-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-contacts-windows\shell\open\command" "" '"$INSTDIR\Google Contacts.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Contacts"
  DeleteRegKey HKCU "Software\Classes\google-contacts-windows"
!macroend
