@echo off
cd backend
.venv\Scripts\activate.bat
echo Testing backend...
python models.py
python predict_failure.py
echo === Backend test complete - DB created ===
pause
