@echo off
setlocal

where gcc >nul 2>nul
if %errorlevel%==0 (
    echo [BUILD] Compiling with GCC...
    gcc -std=c11 -Wall -Wextra -O2 -Iinclude src\main.c src\marks_input.c src\calculator.c src\reports.c src\storage.c src\ui_utils.c -o c015_exam_system.exe
    if %errorlevel% neq 0 exit /b %errorlevel%
    echo [TEST] Compiling and running unit tests...
    gcc -std=c11 -Wall -Wextra -O2 -Iinclude tests\test_runner.c src\marks_input.c src\calculator.c src\reports.c src\storage.c src\ui_utils.c -o test_runner.exe
    if %errorlevel% neq 0 exit /b %errorlevel%
    test_runner.exe
    if %errorlevel% neq 0 exit /b %errorlevel%
    echo [DONE] Run c015_exam_system.exe to start the application.
    exit /b 0
)

where clang >nul 2>nul
if %errorlevel%==0 (
    echo [BUILD] Compiling with Clang...
    clang -std=c11 -Wall -Wextra -O2 -Iinclude src\main.c src\marks_input.c src\calculator.c src\reports.c src\storage.c src\ui_utils.c -o c015_exam_system.exe
    if %errorlevel% neq 0 exit /b %errorlevel%
    clang -std=c11 -Wall -Wextra -O2 -Iinclude tests\test_runner.c src\marks_input.c src\calculator.c src\reports.c src\storage.c src\ui_utils.c -o test_runner.exe
    if %errorlevel% neq 0 exit /b %errorlevel%
    test_runner.exe
    exit /b %errorlevel%
)

echo [ERROR] Neither gcc nor clang was found on PATH.
echo Install MinGW-w64 (GCC) or LLVM Clang, or run in VS Code / Code::Blocks / OnlineGDB.
exit /b 1
