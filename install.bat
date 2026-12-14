@echo off
setlocal
set "SKILLS_WINDOWS=1"
for /f "delims=" %%G in ('git --exec-path 2^>nul') do set "gitBash=%%G/../../../bin/bash.exe"
if not exist "%gitBash%" (
  echo Install Git for Windows and put git on PATH. 1>&2
  exit /b 1
)
if "%~1"=="" goto run
for %%A in (codex claude both -h --help) do if "%~1"=="%%A" goto run
echo Usage: install.bat [codex^|claude^|both] 1>&2
exit /b 2
:run
"%gitBash%" "%~dp0install.sh" "%~1"
exit /b %errorlevel%
