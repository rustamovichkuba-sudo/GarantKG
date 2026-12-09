# Обновление фронтенда на GitHub Pages
# Собирает frontend и коммитит dist в корень main (источник Pages)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot

Write-Host "1/5 Сборка frontend (base /GarantKG/)..." -ForegroundColor Cyan
Push-Location "$root\frontend"
$env:VITE_BASE_URL = "/GarantKG/"
npx vite build
if ($LASTEXITCODE -ne 0) { throw "Сборка не удалась" }
Pop-Location

Write-Host "2/5 Копирование dist в корень..." -ForegroundColor Cyan
if (Test-Path "$root\assets") { Remove-Item -Recurse -Force "$root\assets" }
Copy-Item "$root\frontend\dist\index.html" "$root\" -Force
Copy-Item "$root\frontend\dist\404.html" "$root\" -Force
Copy-Item "$root\frontend\dist\.nojekyll" "$root\" -Force
Copy-Item -Recurse "$root\frontend\dist\assets" "$root\assets" -Force

Write-Host "3/5 Коммит..." -ForegroundColor Cyan
git -C $root add index.html 404.html .nojekyll assets/
git -C $root commit -m "deploy: update GitHub Pages build" --allow-empty

Write-Host "4/5 Push..." -ForegroundColor Cyan
git -C $root push origin main

Write-Host "5/5 Готово! Через 1-2 минуты обновится:" -ForegroundColor Green
Write-Host "   https://rustamovichkuba-sudo.github.io/GarantKG/" -ForegroundColor Yellow
