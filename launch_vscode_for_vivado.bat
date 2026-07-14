@echo off
setlocal enabledelayedexpansion

set "filepath=%~1"
set "clean_path=!filepath:/=\!"
for %%f in ("!clean_path!") do set "current_dir=%%~dpf"
if "!current_dir:~-1!"=="\" set "current_dir=!current_dir:~0,-1!"

:find_project
if not exist "!current_dir!" goto :not_found
for %%i in ("!current_dir!\*.xpr") do (
    if exist "%%i" (
        set "project_path=!current_dir!"
        goto :found_project
    )
)
for %%f in ("!current_dir!") do set "parent_dir=%%~dpf"
if "!parent_dir:~-1!"=="\" set "parent_dir=!parent_dir:~0,-1!"
if "!parent_dir!"=="!current_dir!" goto :not_found
set "current_dir=!parent_dir!"
goto :find_project

:not_found
set "project_path=!current_dir!"
:found_project

:: 关键：用 start 和 -n 打开新窗口
start "" "D:\Users\Microsoft VS Code\Code.exe" -n "!project_path!"

endlocal