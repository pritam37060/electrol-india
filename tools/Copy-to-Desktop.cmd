@echo off
if not exist "%~dp0..\index.html" (
 echo Run this command from inside the complete Electrol-India.Com project folder.
 pause
 exit /b 1
)
for %%D in ("%~dp0..") do set "ELECTROL_COPY_SOURCE=%%~fD"
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $target=Join-Path ([Environment]::GetFolderPath('Desktop')) 'Electrol India.Com'; if(Test-Path -LiteralPath $target){throw 'Desktop target already exists; it was not overwritten.'}; Copy-Item -LiteralPath $env:ELECTROL_COPY_SOURCE -Destination $target -Recurse; Write-Output ('Created '+$target)"
pause
