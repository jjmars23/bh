@echo off
setlocal DisableDelayedExpansion
set "VALAFOLDER=%~dp0"
set "VALAZIP=%~1"
echo Vala portable setup - checking your downloaded ZIP...
powershell.exe -NoLogo -NoProfile -Command ^
 "$ErrorActionPreference='Stop';" ^
 "$zip=$env:VALAZIP; if(!$zip){foreach($dir in @($env:VALAFOLDER,(Join-Path $env:USERPROFILE 'Downloads'))){$zip=Get-ChildItem -LiteralPath $dir -Filter 'Vala-Windows-x64*.zip' -File -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName; if($zip){break}}};" ^
 "if(!$zip){throw 'ZIP missing. Put this CMD beside Vala-Windows-x64.zip or drag the ZIP onto this CMD.'};" ^
 "Write-Host 'Checking' $zip; if((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne '950c1b1f431c426c97eaaf340d5a05eb90d1a00f7a0dec1c937c709fb2410677'){throw 'Incorrect or incomplete ZIP. Download the original Vala-Windows-x64.zip release again.'};" ^
 "$dest=Join-Path $env:LOCALAPPDATA ('ValaPortable-'+(Get-Date -Format yyyyMMdd-HHmmss)); if(Test-Path -LiteralPath $dest){throw 'Destination exists. Try again in a few seconds.'};" ^
 "Write-Host 'Extracting to' $dest; Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::ExtractToDirectory($zip,$dest);" ^
 "$root=Join-Path $dest 'Vala'; Set-Location -LiteralPath $root; foreach($file in @('runtime\python.exe','runtime\python312.dll','prepare.py','check.py','Vala.exe','bin\patricia.exe','runtime\Lib\torch\lib\torch_cpu.dll')){if(!(Test-Path -LiteralPath $file -PathType Leaf)){throw ('Missing after extraction: '+$file+'. Check Windows Security protection history or ask your administrator.')}};" ^
 "$py=Join-Path $root 'runtime\python.exe'; Write-Host 'Preparing personal files. Internet access required.'; & $py -B -u -X utf8 prepare.py; if($LASTEXITCODE -ne 0){throw 'Preparation failed. See the error above.'};" ^
 "Write-Host 'Testing the UCI engine...'; & $py -B -u -X utf8 check.py; if($LASTEXITCODE -ne 0){if(Test-Path engine.log){Get-Content engine.log -Tail 15}; throw 'UCI check failed.'}; Write-Host 'In Arena select:' (Join-Path $root 'Vala.exe'); if($env:VALA_TEST -ne '1'){Invoke-Item -LiteralPath $root}"
if errorlevel 1 goto failed
echo PASS - Vala is ready.
if not "%VALA_TEST%"=="1" pause
exit /b 0
:failed
echo Setup stopped. Read the error above. No administrator access is required.
if not "%VALA_TEST%"=="1" pause
exit /b 1
