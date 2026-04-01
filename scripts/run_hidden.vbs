Dim WshShell
Set WshShell = CreateObject("WScript.Shell")
' ИЗМЕНИТЬ ПУТЬ ПОД СЕБЯ:
WshShell.Run "cmd.exe /c ""C:\Your\Path\To\cer_status.bat""", 0, True
Set WshShell = Nothing