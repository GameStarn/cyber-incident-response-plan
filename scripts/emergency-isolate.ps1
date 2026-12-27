# Скрипт экстренного сдерживания (Containment) для Windows
# Запускать от имени Администратора при обнаружении Ransomware или DDoS

Write-Host "=== ЭКСТРЕННОЕ РЕАГИРОВАНИЕ НА ИНЦИДЕНТ ===" -ForegroundColor Red
$choice = Read-Host "Выберите действие: [1] Отключить сеть (Ransomware) | [2] Заблокировать IP (DDoS/Атака)"

if ($choice -eq "1") {
    Write-Host "Отключение всех активных сетевых адаптеров..." -ForegroundColor Yellow
    Get-NetAdapter | Where-Object {$_.Status -eq "Up"} | Disable-NetAdapter -Confirm:$false
    Write-Host "УСПЕХ: Хост изолирован от сети. Не выключайте питание ПК!" -ForegroundColor Green
}
elseif ($choice -eq "2") {
    $badIP = Read-Host "Введите IP-адрес атакующего для блокировки"
    New-NetFirewallRule -DisplayName "IR-Block-$badIP" -Direction Inbound -RemoteAddress $badIP -Action Block
    Write-Host "УСПЕХ: Входящий трафик с $badIP заблокирован в Брандмауэре Windows." -ForegroundColor Green
}
else {
    Write-Host "Неверный выбор. Операция отменена."
}
