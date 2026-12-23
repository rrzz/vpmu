@echo off
rem Builds Beetlejuice's set from your own update file (build-rom.ps1); drop the file on this to skip the question
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build-rom.ps1" %1
pause
