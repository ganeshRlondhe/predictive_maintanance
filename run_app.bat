@echo off
cd backend
.venv\Scripts\activate.bat
echo Starting API server...
python -m uvicorn app:app --reload --port 8000
pause
