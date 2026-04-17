@echo off
title 3D粒子交互系统
cd /d "%~dp0"
echo ========================================
echo   3D 粒子交互系统 - 手势控制
echo ========================================
echo.
echo 正在启动本地服务器...
start http://localhost:8080
python -m http.server 8080
pause
