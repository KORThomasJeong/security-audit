@echo off
REM Security Audit Skill 설치 스크립트 (Windows)
REM 사용법: install.bat [프로젝트경로]
REM
REM 프로젝트 경로를 지정하면 해당 프로젝트에 설치하고,
REM 지정하지 않으면 글로벌(%USERPROFILE%\.claude\commands\)에 설치합니다.

setlocal

set "SCRIPT_DIR=%~dp0"
set "SKILL_FILE=%SCRIPT_DIR%security-audit.md"
set "GUIDE_FILE=%SCRIPT_DIR%SECURITY_SKILL_GUIDE.md"

if not exist "%SKILL_FILE%" (
    echo [ERROR] security-audit.md not found in %SCRIPT_DIR%
    exit /b 1
)

if not "%~1"=="" (
    REM 프로젝트 로컬 설치
    set "TARGET_DIR=%~1\.claude\commands"
    set "DOCS_DIR=%~1\docs"
    echo [INFO] Installing to project: %~1
) else (
    REM 글로벌 설치
    set "TARGET_DIR=%USERPROFILE%\.claude\commands"
    set "DOCS_DIR="
    echo [INFO] Installing globally to %TARGET_DIR%
)

if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"
copy /Y "%SKILL_FILE%" "%TARGET_DIR%\security-audit.md" >nul
echo [OK] Skill installed: %TARGET_DIR%\security-audit.md

if defined DOCS_DIR (
    if exist "%GUIDE_FILE%" (
        if not exist "%DOCS_DIR%" mkdir "%DOCS_DIR%"
        copy /Y "%GUIDE_FILE%" "%DOCS_DIR%\SECURITY_SKILL_GUIDE.md" >nul
        echo [OK] Guide installed: %DOCS_DIR%\SECURITY_SKILL_GUIDE.md
    )
)

echo.
echo === Installation Complete ===
echo Run '/security-audit' in Claude Code to start.
