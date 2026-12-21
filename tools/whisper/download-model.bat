@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "MODEL=%SCRIPT_DIR%ggml-small.bin"
set "PART=%MODEL%.part"
set "URL=https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin"

if exist "%MODEL%" (
  echo Model sudah ada: %MODEL%
  exit /b 0
)

echo Mengunduh %URL% ...
curl.exe -L --fail --progress-bar -o "%PART%" "%URL%"
if errorlevel 1 (
  echo Gagal mengunduh model.
  if exist "%PART%" del /q "%PART%"
  exit /b 1
)

move /Y "%PART%" "%MODEL%" >nul
echo Selesai: %MODEL%
exit /b 0
