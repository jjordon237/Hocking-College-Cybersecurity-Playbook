# NET2220 Milestone 3 - Backup and health checks

$Bucket = $env:BACKUP_BUCKET
if ([string]::IsNullOrWhiteSpace($Bucket)) {
    Write-Output "FAIL - set BACKUP_BUCKET before running"
    exit 1
}
$Source = 'C:\CourseLab'
$Stamp = (Get-Date).ToUniversalTime().ToString('yyyyMMddTHHmmssZ')
$Prefix = "windows/$Stamp"
$MinFree = 10
$Failed = $false

whoami
hostname
Get-Date

# Dated S3 backup using the EC2 instance role
try {
    Write-S3Object -BucketName $Bucket `
        -Folder $Source -KeyPrefix $Prefix `
        -Recurse -ErrorAction Stop

    Write-Output "Backup: PASS - $Prefix"
}
catch {
    Write-Output "Backup: FAIL - $($_.Exception.Message)"
    $Failed = $true
}

# Required service checks
foreach ($ServiceName in @('W3SVC', 'LanmanServer')) {
    try {
        $Service = Get-Service -Name $ServiceName -ErrorAction Stop

        if ($Service.Status -eq 'Running') {
            Write-Output "${ServiceName}: PASS - running"
        }
        else {
            Write-Output "${ServiceName}: FAIL - not running"
            $Failed = $true
        }
    }
    catch {
        Write-Output "${ServiceName}: FAIL - check unsuccessful"
        $Failed = $true
    }
}

# Storage volume reporting and free-space checks
try {
    $Volumes = @(Get-Volume -ErrorAction Stop)

    $Volumes | Select-Object DriveLetter, FileSystemLabel,
        FileSystem, HealthStatus, Size, SizeRemaining |
        Format-Table -AutoSize

    $DataVolumes = @($Volumes | Where-Object {
        $_.DriveLetter -and $_.Size -gt 0 -and $_.FileSystem
    })

    if ($DataVolumes.Count -eq 0) {
        Write-Output "Disk: FAIL - no usable volumes found"
        $Failed = $true
    }

    foreach ($Volume in $DataVolumes) {
        $Free = [math]::Round(
            100 * $Volume.SizeRemaining / $Volume.Size, 2
        )

        if ($Free -ge $MinFree) {
            Write-Output "Disk $($Volume.DriveLetter): PASS - $Free% free"
        }
        else {
            Write-Output "Disk $($Volume.DriveLetter): FAIL - $Free% free"
            $Failed = $true
        }
    }
}
catch {
    Write-Output "Volume check: FAIL - $($_.Exception.Message)"
    $Failed = $true
}

# Report listening TCP ports
try {
    Get-NetTCPConnection -State Listen -ErrorAction Stop |
        Sort-Object LocalPort, LocalAddress |
        Select-Object LocalAddress, LocalPort, OwningProcess |
        Format-Table -AutoSize
}
catch {
    Write-Output "TCP listener check: FAIL"
    $Failed = $true
}

# Overall result
if ($Failed) {
    Write-Output "FAIL - one or more checks failed"
    exit 1
}
else {
    Write-Output "PASS - backup and health checks successful"
    exit 0
}
