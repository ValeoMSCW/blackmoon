# Сохрани это как loader.ps1 и залей на GitHub RAW

if (-not $args) {
    Write-Host ''
    Write-Host '📦 Твой инструмент | Помощь: ' -NoNewline
    Write-Host 'https://твойсайт.ru' -ForegroundColor Green
    Write-Host ''
}

try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

# Ссылки на ТВОЙ главный скрипт (меню)
$URLs = @(
    'https://raw.githubusercontent.com/ValeoMSCW/blackmoon/refs/heads/main/start2032.ps1',
    'https://git.твойсайт.ru/start.ps1'  # если будет второй адрес
)

Write-Progress -Activity "Загрузка..." -Status "Подожди секунду"

foreach ($URL in $URLs) {
    try {
        $script = Invoke-RestMethod $URL
        break
    } catch {
        continue
    }
}

Write-Progress -Activity "Загрузка..." -Status "Готово" -Completed

if (-not $script) {
    Write-Host "❌ Ошибка загрузки! Проверь ссылки." -ForegroundColor Red
    return
}

# Сохраняем во временную папку
$tempFile = "$env:TEMP\menu_$([Guid]::NewGuid().Guid).ps1"
Set-Content -Path $tempFile -Value $script

# Запускаем
Unblock-File -Path $tempFile
& $tempFile
Remove-Item $tempFile