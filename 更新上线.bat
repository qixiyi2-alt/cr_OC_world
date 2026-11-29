@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

set KEY=%USERPROFILE%\.ssh\oc_world_deploy

echo [1/4] 重新生成网页
pushd "..\notes"
python build_html.py
if errorlevel 1 ( echo 生成失败 & popd & pause & exit /b 1 )
popd

echo [2/4] 覆盖发布文件
copy /Y "..\notes\世界观设定集.html" "index.html" >nul

echo [3/4] 提交
git add -A
git -c user.name="李先生" -c user.email="1627397857@qq.com" commit -m "更新设定集 %DATE% %TIME%" || echo （没有改动，跳过提交）

echo [4/4] 推送
set GIT_SSH_COMMAND=ssh -i "%KEY%" -o IdentitiesOnly=yes
git push origin main
if errorlevel 1 ( echo 推送失败 & pause & exit /b 1 )

echo.
echo 已推送。GitHub Pages 约 30-90 秒后生效。
pause
