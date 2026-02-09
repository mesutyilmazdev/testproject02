' Masaustune "Guvenli Kisi Tanima" kisayolu olusturur.
' Kurulum.bat tarafindan cagrilir; tek basina da calistirilabilir.
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
desktopPath = shell.SpecialFolders("Desktop")
Set shortcut = shell.CreateShortcut(desktopPath & "\Guvenli Kisi Tanima.lnk")
shortcut.TargetPath = scriptDir & "\run.bat"
shortcut.WorkingDirectory = scriptDir
shortcut.Description = "Guvenli Kisi Tanima"
shortcut.Save
