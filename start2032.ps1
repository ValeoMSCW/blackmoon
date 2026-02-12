# start.ps1 - Твоё меню

function Show-Menu {
    Clear-Host
    Write-Host ""
    Write-Host "🔥 ТВОЙ СКРИПТ-ПОМОЩНИК" -ForegroundColor Cyan
    Write-Host "=========================="
    Write-Host ""
    Write-Host "1. Запустить Massgrave (активатор Windows)" -ForegroundColor Yellow
    Write-Host "2. Открыть сайт Massgrave" -ForegroundColor Green
    Write-Host "3. Твой будущий скрипт" -ForegroundColor Green
    Write-Host "4. Выход" -ForegroundColor Red
    Write-Host ""
}

do {
    Show-Menu
    $choice = Read-Host "Выбери номер"
    
    switch ($choice) {
        '1' {
            Write-Host ""
            Write-Host "▶ Запускаю Massgrave..." -ForegroundColor White -BackgroundColor Blue
            Write-Host ""
            irm https://get.activated.win | iex
            pause
        }
        '2' {
            Write-Host ""
            Write-Host "▶ Открываю сайт..." -ForegroundColor Green
            Start-Process "https://massgrave.dev"
            pause
        }
        '3' {
            Write-Host ""
            Write-Host "▶ Сюда добавишь свой скрипт позже" -ForegroundColor Green
            pause
        }
    }
} until ($choice -eq '4')