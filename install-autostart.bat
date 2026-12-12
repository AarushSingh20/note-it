@echo off
cd /d "%~dp0"
if not exist .env (
  echo .env file not found. Run start.bat once first so it is created, then run this again.
  pause
  exit /b 1
)
if not exist .venv python -m venv .venv
.venv\Scripts\python -m pip install -q -r requirements.txt
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:APPDATA+'\Microsoft\Windows\Start Menu\Programs\Startup\YT Study Notes server.lnk'); $s.TargetPath='wscript.exe'; $s.Arguments='\"%~dp0run-hidden.vbs\"'; $s.WorkingDirectory='%~dp0'; $s.Save()"
echo.
echo Done. The server will now start by itself, hidden, every time you log in to Windows.
echo Close any server window that is open now, then double-click run-hidden.vbs to start it without restarting.
pause