Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
rotatorPath = fso.BuildPath(scriptDir, "rotate-theme.mjs")
Set shell = CreateObject("WScript.Shell")
shell.Run "node """ & rotatorPath & """", 0, False
