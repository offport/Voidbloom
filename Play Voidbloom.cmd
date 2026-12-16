@echo off
rem Opens Voidbloom full screen in Chrome (or Edge), which supports controller vibration.
rem The autoplay switch lets sound start from a controller button without a click first.
set "GAME=%~dp0index.html"
set "URL=file:///%GAME:\=/%"
set "ARGS=--app="%URL%" --start-fullscreen --autoplay-policy=no-user-gesture-required --user-data-dir="%LOCALAPPDATA%\Voidbloom\browser""
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" %ARGS% & exit /b)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" %ARGS% & exit /b)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" %ARGS% & exit /b)
echo Chrome or Edge was not found. Open index.html in one of them for controller vibration.
pause
