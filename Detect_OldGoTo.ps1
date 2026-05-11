
$oldApp = Get-WmiObject -Class Win32_Product | Where-Object { $_.Name -like "*LogMeIn*" -or $_.Name -like "*GoTo*Resolve*" }

if ($oldApp) {
    Write-Output "Old GoTo agent detected"
    exit 1  # Non-compliant — triggers remediation
} else {
    Write-Output "No old GoTo agent found"
    exit 0  # Compliant — nothing to do
}
