@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo  象棋引擎.zip 分片合并工具
echo ============================================
echo.

set P1=象棋引擎.zip.001
set P2=象棋引擎.zip.002
set P3=象棋引擎.zip.003
set OUT=象棋引擎_合并.zip

for %%F in ("%P1%" "%P2%" "%P3%") do (
    if not exist "%%F" (
        echo [错误] 缺少分片: %%~F
        echo 请把三个分片和本脚本放在同一个文件夹里。
        pause
        exit /b 1
    )
)

echo 正在合并三个分片...
copy /b "%P1%" + "%P2%" + "%P3%" "%OUT%" >nul
if errorlevel 1 (
    echo [错误] 合并失败
    pause
    exit /b 1
)

echo 合并完成: %OUT%
echo.
echo 正在校验 SHA256...
certutil -hashfile "%OUT%" SHA256 | find /i "3c3a53c5d45f13223ca94ffa410f3b97697e2ca37e5cee4c173c6cd06fd71676" >nul
if errorlevel 1 (
    echo [警告] SHA256 与原始文件不一致，请重新下载分片。
) else (
    echo [OK] SHA256 校验通过，合并结果与原始 zip 完全一致。
)
echo.
pause
