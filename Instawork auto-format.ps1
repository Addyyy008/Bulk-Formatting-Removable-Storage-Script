Write-Host "$ Yo Remember Already Inserted Removable Storage Device Will Also Be Formatted After Pressing Enterr"

Write-Host "Press ENTER to start formatting..."
Read-Host | Out-Null

Write-Host "$ Ready to Format Bro"
Write-Host "Start Inserting Any Kind of Removable Storage Device"
Write-Host "HAppY FoRmAtTing bY Lobo..."
Write-Host ""

$seenDrives = @()
$formatCount = 0

while ($true) {

    $removableDrives = Get-WmiObject Win32_LogicalDisk | Where-Object { $_.DriveType -eq 2 }

    foreach ($drive in $removableDrives) {

        if (-not $seenDrives -contains $drive.DeviceID) {

            Format-Volume -DriveLetter $drive.DeviceID.TrimEnd(":") -FileSystem $drive.FileSystem -Confirm:$false -Force | Out-Null

            $formatCount++
            Write-Host "$ Formatted bro ($formatCount)"
        }
    }

    $seenDrives = $removableDrives.DeviceID
    Start-Sleep -Seconds 2
}
