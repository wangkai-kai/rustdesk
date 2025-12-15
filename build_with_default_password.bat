@echo off
echo Building RustDesk with default password: Admin1234
echo.

REM 设置环境变量确保默认密码
set RUSTDESK_DEFAULT_PASSWORD=Admin1234

REM 编译项目
echo Building...
cargo build --release --features "flutter,hwcodec,vram"

echo.
echo Build completed!
echo The default password has been set to: Admin1234
echo.
echo The executable will be located in: target\release\rustdesk.exe
echo.
pause