@echo off
setlocal EnableExtensions
title CarControl RECOVER
rem Force-stop veziyyetini temizleyir, accessibility ve alarmi berpa edir.
rem Masin her acilanda bir defe ise salinir.

set "P=az.namazov.carcontrol"
set "ACC=%P%/%P%.CarAccessibilityService"
set "OUT=%~dp0recover.txt"
set "ADB="

if exist "%~dp0adb.exe" set "ADB=%~dp0adb.exe"
if not defined ADB if exist "%~dp0platform-tools\adb.exe" set "ADB=%~dp0platform-tools\adb.exe"
if not defined ADB for %%I in (adb.exe) do if not "%%~$PATH:I"=="" set "ADB=%%~$PATH:I"
if not defined ADB if exist "%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" set "ADB=%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe"

echo ==== RECOVER %date% %time% > "%OUT%"

if not defined ADB (
  echo [XETA] adb.exe tapilmadi. adb-ni skriptin yanina qoyun.
  goto :end
)

echo ADB: "%ADB%"
"%ADB%" start-server >> "%OUT%" 2>&1
"%ADB%" wait-for-device

set "S="
for /f "skip=1 tokens=1,2" %%a in ('"%ADB%" devices') do if not defined S if "%%b"=="device" set "S=%%a"

if not defined S (
  echo [XETA] Cihaz tapilmadi. USB kabelini ve USB debugging-i yoxlayin.
  goto :end
)

set "A="%ADB%" -s %S%"
echo Cihaz: %S%
echo Cihaz: %S% >> "%OUT%"

echo [1/5] Icazeler verilir...
%A% shell pm grant %P% android.permission.WRITE_SECURE_SETTINGS >> "%OUT%" 2>&1
for %%O in (PROJECT_MEDIA SYSTEM_ALERT_WINDOW RUN_IN_BACKGROUND RUN_ANY_IN_BACKGROUND START_FOREGROUND WAKE_LOCK) do %A% shell cmd appops set %P% %%O allow >> "%OUT%" 2>&1
%A% shell dumpsys deviceidle whitelist +%P% >> "%OUT%" 2>&1
%A% shell dumpsys deviceidle whitelist +com.zerotier.one >> "%OUT%" 2>&1
%A% shell am set-standby-bucket %P% active >> "%OUT%" 2>&1

echo [2/5] Accessibility xidmeti berpa edilir...
%A% shell "S=$(settings get secure enabled_accessibility_services); case $S in *CarAccessibilityService*) ;; *) if [ \"$S\" = \"null\" ] || [ -z \"$S\" ]; then settings put secure enabled_accessibility_services %ACC%; else settings put secure enabled_accessibility_services $S:%ACC%; fi ;; esac; settings put secure accessibility_enabled 1" >> "%OUT%" 2>&1

echo [3/5] Force-stop veziyyeti temizlenir ve tetbiq acilir...
%A% shell am start -n %P%/.CaptureActivity >> "%OUT%" 2>&1
%A% shell am start -n %P%/.MainActivity >> "%OUT%" 2>&1

echo [4/5] Alarm yeniden qurulur...
ping -n 6 127.0.0.1 >nul
%A% shell am broadcast -a android.intent.action.BOOT_COMPLETED -n %P%/.BootReceiver >> "%OUT%" 2>&1
ping -n 6 127.0.0.1 >nul

echo [5/5] Yoxlama...
%A% shell "dumpsys package %P% | grep -E 'versionName|stopped='" > "%TEMP%\rc1.txt" 2>&1
type "%TEMP%\rc1.txt" >> "%OUT%"
%A% shell "dumpsys alarm | grep -c 'az.namazov.carcontrol/.WakeAlarm'" > "%TEMP%\rc2.txt" 2>&1
type "%TEMP%\rc2.txt" >> "%OUT%"
%A% shell "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58" > "%TEMP%\rc3.txt" 2>&1
type "%TEMP%\rc3.txt" >> "%OUT%"
%A% shell "ps -A | grep -c carcontrol" > "%TEMP%\rc4.txt" 2>&1
type "%TEMP%\rc4.txt" >> "%OUT%"
%A% shell "settings get secure enabled_accessibility_services" > "%TEMP%\rc5.txt" 2>&1
type "%TEMP%\rc5.txt" >> "%OUT%"

echo.
echo --- NETICE ---
findstr /C:"versionName" "%TEMP%\rc1.txt"
findstr /C:"stopped=false" "%TEMP%\rc1.txt" >nul && (echo   [OK] Force-stop temizlendi) || (echo   [XETA] Hala stopped=true)
set "AL="
set "PT="
set "PR="
for /f %%c in ('type "%TEMP%\rc2.txt"') do set "AL=%%c"
for /f %%c in ('type "%TEMP%\rc3.txt"') do set "PT=%%c"
for /f %%c in ('type "%TEMP%\rc4.txt"') do set "PR=%%c"
if "%AL%"=="0" (echo   [XETA] Alarm yoxdur) else (echo   [OK] Alarm var)
if "%PT%"=="0" (echo   [XETA] Port 7000 baglidir) else (echo   [OK] Port 7000 aciqdir)
if "%PR%"=="0" (echo   [XETA] Proses yoxdur) else (echo   [OK] Proses isleyir)
findstr /C:"CarAccessibilityService" "%TEMP%\rc5.txt" >nul && (echo   [OK] Accessibility var) || (echo   [XETA] Accessibility yoxdur)
echo.
echo Log: recover.txt

:end
echo.
pause
endlocal
