@echo off
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)
set "SRC=%~dp0"
copy /Y "%SRC%Application\SafeExamBrowser.exe" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.Client.exe" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.Configuration.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.Monitoring.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.WindowsApi.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.UserInterface.Shared.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.UserInterface.Desktop.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.UserInterface.Mobile.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Application\SafeExamBrowser.Browser.dll" "C:\Program Files\SafeExamBrowser\Application\"
copy /Y "%SRC%Configuration\SafeExamBrowser.Configuration.dll" "C:\Program Files\SafeExamBrowser\Configuration\"
copy /Y "%SRC%Service\SafeExamBrowser.Lockdown.dll" "C:\Program Files\SafeExamBrowser\Service\"
echo Da cap nhat toan bo file mod vao C:\Program Files\SafeExamBrowser thanh cong!
pause
