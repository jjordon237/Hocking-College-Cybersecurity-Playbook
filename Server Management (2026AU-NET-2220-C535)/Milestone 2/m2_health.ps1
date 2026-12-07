# NET2220 Milestone 2: read-only checks for Windows Server 2022.
# Review every line. Run using your instructor-approved PowerShell settings.
# This reports current state. It does not install, start, stop, or repair anything.

Write-Output "`nIdentity, hostname, and date"
whoami
hostname
Get-Date | Out-String | Write-Output

Write-Output "`nRequired services"
foreach ($serviceName in @('W3SVC', 'LanmanServer')) {
    try {
        Get-Service -Name $serviceName -ErrorAction Stop |
            Select-Object Name, Status, DisplayName |
            Format-Table -AutoSize | Out-String | Write-Output
    }
    catch {
        Write-Warning ("Service check failed for {0}: {1}" -f $serviceName, $_.Exception.Message)
    }
}

Write-Output "`nFree space on all volumes, including volumes without drive letters"
try {
    Get-Volume -ErrorAction Stop |
        Sort-Object DriveLetter, FileSystemLabel |
        Select-Object DriveLetter, FileSystemLabel, FileSystem, HealthStatus,
            @{Name='SizeGiB'; Expression={[math]::Round($_.Size / 1GB, 2)}},
            @{Name='FreeGiB'; Expression={[math]::Round($_.SizeRemaining / 1GB, 2)}} |
        Format-Table -AutoSize | Out-String -Width 160 | Write-Output
}
catch {
    Write-Warning ("Volume check failed: {0}" -f $_.Exception.Message)
}

Write-Output "`nListening TCP ports"
try {
    Get-NetTCPConnection -State Listen -ErrorAction Stop |
        Sort-Object LocalPort, LocalAddress |
        Select-Object LocalAddress, LocalPort, OwningProcess |
        Format-Table -AutoSize | Out-String | Write-Output
}
catch {
    Write-Warning ("TCP-listener check failed: {0}" -f $_.Exception.Message)
}

Write-Output "Review the output above. Listening ports alone do not prove remote access."
