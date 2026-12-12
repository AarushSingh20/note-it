@echo off
cd /d %~dp0
if not exist .env (
  copy .env.example .env
  echo Paste your Gemini key in the file that opens, save it, then close Notepad.
  notepad .env
)
if not exist .venv python -m venv .venv
.venv\Scripts\python -m pip install -q -r requirements.txt
.venv\Scripts\python -m uvicorn main:app --host 127.0.0.1 --port 8000
pause
