
Get-Service -Name "*GoTo*", "*LogMeIn*" -ErrorAction SilentlyContinue | Stop-Service -Force -ErrorAction SilentlyContinue

Start-Sleep -Seconds 5

$oldApps = Get-WmiObject -Class Win32_Product | Where-Object { $_.Name -like "*LogMeIn*" -or $_.Name -like "*GoTo*Resolve*" }
foreach ($app in $oldApps) {
    $app.Uninstall() | Out-Null
}
