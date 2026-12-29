@echo off
rem Double-click to run all tests on Windows
where py >nul 2>nul
if errorlevel 1 (python "%~dp0run.py" %*) else (py "%~dp0run.py" %*)
pause
