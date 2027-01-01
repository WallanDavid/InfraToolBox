# verificar-ping-em-massa.ps1
# Testa vários hosts e mostra quem tá online

$hosts = @("8.8.8.8", "1.1.1.1", "google.com")

foreach ($alvo in $hosts) {
    if (Test-Connection -ComputerName $alvo -Count 1 -Quiet) {
        Write-Host "$alvo está ONLINE" -ForegroundColor Green
    } else {
        Write-Host "$alvo está OFFLINE" -ForegroundColor Red
    }
}
