@echo off
setlocal

set "ROOT=%~dp0"
set "SOLUTION=%ROOT%SavePatcher.sln"
set "PROJECT=%ROOT%SavePatcher\SavePatcher.csproj"
set "OUTPUT=%ROOT%bin"

if not exist "%SOLUTION%" (
    echo Solution not found: %SOLUTION%
    exit /b 1
)

if not exist "%PROJECT%" (
    echo Project not found: %PROJECT%
    exit /b 1
)

echo Restore %SOLUTION%...
dotnet restore "%SOLUTION%"
if errorlevel 1 exit /b %errorlevel%

echo Build %SOLUTION%...
dotnet build "%SOLUTION%" -c Release --no-restore
if errorlevel 1 exit /b %errorlevel%

echo Publish SavePatcher x64...
dotnet publish "%PROJECT%" -c Release -r win-x64 -o "%OUTPUT%\SavePatcher x64"
if errorlevel 1 exit /b %errorlevel%

echo Publish SavePatcher x86...
dotnet publish "%PROJECT%" -c Release -r win-x86 -o "%OUTPUT%\SavePatcher x86"
if errorlevel 1 exit /b %errorlevel%

echo Build finished.

endlocal
