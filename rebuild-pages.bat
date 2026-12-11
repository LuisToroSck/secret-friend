@echo off
setlocal

cd /d "%~dp0"
if errorlevel 1 (
  echo ERROR: Could not change to the project folder.
  exit /b 1
)

echo Rebuilding the GitHub Pages site...
call npm run build
if errorlevel 1 (
  echo ERROR: The build failed. Review the output above.
  exit /b 1
)

if not exist "docs\index.html" (
  echo ERROR: docs\index.html was not generated.
  exit /b 1
)

git add docs package.json src\data\participants.js rebuild-pages.bat
if errorlevel 1 (
  echo ERROR: The build succeeded, but Git could not stage the deployment files.
  exit /b 1
)

echo.
echo Build completed and deployment files staged. Review the files below before committing:
git status --short
echo.
echo Example:
echo   git commit -m "Update participants site"
echo   git push

exit /b 0
