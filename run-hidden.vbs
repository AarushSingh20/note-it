Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
sh.CurrentDirectory = fso.GetParentFolderName(WScript.ScriptFullName)
' window style 0 = hidden; output goes to server.log
sh.Run "cmd /c .venv\Scripts\python.exe -m uvicorn main:app --host 127.0.0.1 --port 8000 > server.log 2>&1", 0, False