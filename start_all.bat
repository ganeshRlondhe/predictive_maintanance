@echo off
echo Starting Backend API...
start cmd /k "cd backend && .venv\Scripts\activate.bat && python -m uvicorn app:app --reload --port 8000"
echo Starting Frontend...
start cmd /k "cd frontend && python -m http.server 3000"
echo All servers started! Backend: localhost:8000  Frontend: localhost:3000
pause
