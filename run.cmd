@echo off
rem Double-click to run all tests on Windows
where py >nul 2>nul && (py "%~dp0run.py" %*) || (python "%~dp0run.py" %*)
pause
