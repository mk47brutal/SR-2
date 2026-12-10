@echo off
setlocal EnableExtensions
title SR2 RP - MPStorage Inspection

set "OUT=%~dp0MPStorage_INSPECTION.txt"
set "MP=%LOCALAPPDATA%\THQ\Saints Row 2\Juiced\mp\MPStorage.mpdt_pc"

> "%OUT%" echo ============================================================
>>"%OUT%" echo SR2 MPStorage INSPECTION
>>"%OUT%" echo ============================================================
>>"%OUT%" echo Generated: %date% %time%
>>"%OUT%" echo Path: %MP%
>>"%OUT%" echo.

if not exist "%MP%" (
  >>"%OUT%" echo RESULT: MPStorage.mpdt_pc was not found.
  >>"%OUT%" echo Start Saints Row 2 with Juiced and use multiplayer once, then run this again.
  echo MPStorage.mpdt_pc was not found.
  echo Report: "%OUT%"
  exit /b 0
)

for %%A in ("%MP%") do (
  >>"%OUT%" echo Size: %%~zA bytes
  >>"%OUT%" echo Modified: %%~tA
)

>>"%OUT%" echo.
>>"%OUT%" echo SHA256:
powershell -NoProfile -ExecutionPolicy Bypass -Command "(Get-FileHash -Algorithm SHA256 -LiteralPath '%MP%').Hash" >>"%OUT%" 2>&1

>>"%OUT%" echo.
>>"%OUT%" echo ASCII STRINGS (4+ printable characters):
powershell -NoProfile -ExecutionPolicy Bypass -Command "$b=[IO.File]::ReadAllBytes('%MP%'); $s=New-Object Text.StringBuilder; foreach($x in $b){ if($x -ge 32 -and $x -le 126){[void]$s.Append([char]$x)} else { if($s.Length -ge 4){$s.ToString()}; $s.Clear() } }; if($s.Length -ge 4){$s.ToString()}" >>"%OUT%" 2>&1

>>"%OUT%" echo.
>>"%OUT%" echo FIRST 256 BYTES:
powershell -NoProfile -ExecutionPolicy Bypass -Command "$b=[IO.File]::ReadAllBytes('%MP%'); ($b[0..([Math]::Min(255,$b.Length-1))] ^| %% { '{0:X2}' -f $_ }) -join ' '" >>"%OUT%" 2>&1

echo.
echo Inspection complete.
echo Report: "%OUT%"
echo.
pause
