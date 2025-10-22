@echo off
REM Visual Studio ortam değişkenlerini yükle
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

REM Derleme
ml64 /c asm.asm
IF ERRORLEVEL 1 (
    echo [!] Derleme hatası oluştu.
    goto :end
)

REM Linkleme
link asm.obj /subsystem:console /entry:main
IF ERRORLEVEL 1 (
    echo [!] Linkleme hatası oluştu.
    goto :end
)

echo [✓] Derleme ve linkleme tamamlandı. asm.exe oluşturuldu.

:end
pause
