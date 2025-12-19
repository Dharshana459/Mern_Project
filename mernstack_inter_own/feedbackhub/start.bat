@echo off
echo Starting FeedbackHub Application...

echo.
echo Starting Backend Server...
start "Backend" cmd /k "cd server && npm start"

timeout /t 3 /nobreak > nul

echo.
echo Starting Frontend Client...
start "Frontend" cmd /k "cd client && npm run dev"

echo.
echo Both servers are starting...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:5173
echo.
pause