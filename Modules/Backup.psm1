function New-DPMBackup
{
    param($Game)

    $ProfilePath = Get-DPMSaveFolder $Game

    if (!(Test-Path $ProfilePath))
    {
        return New-DPMResult `
            "Backup" `
            $false `
            "No existe el perfil del juego." `
            "Warning"
    }

    $backupRoot = Join-Path $PSScriptRoot "..\Backups"

    if (!(Test-Path $backupRoot))
    {
        New-Item -ItemType Directory -Path $backupRoot | Out-Null
    }

    $gameFolder = Join-Path $backupRoot $Game.Name

    if (!(Test-Path $gameFolder))
    {
        New-Item -ItemType Directory -Path $gameFolder | Out-Null
    }

    $timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

    $destination = Join-Path $gameFolder $timestamp

    Copy-DPMFolder $ProfilePath $destination

    Write-DPMLog "INFO" "Backup creado: $($Game.Name) ($timestamp)"
    return New-DPMResult `
    "Backup" `
    $true `
    "Backup creado correctamente." `
    "Info"
}

function Remove-DPMOldBackups
{
    param($Game)

    $gameFolder = Join-Path (Join-Path $PSScriptRoot "..\Backups") $Game.Name

    if (!(Test-Path $gameFolder))
    {
        return
    }

    $backups = Get-ChildItem $gameFolder -Directory |
               Sort-Object CreationTime

    while ($backups.Count -gt 10)
    {
        Remove-Item $backups[0].FullName -Recurse -Force

        Write-DPMLog "INFO" "Backup eliminado: $($backups[0].Name)"

        $backups = Get-ChildItem $gameFolder -Directory |
                   Sort-Object CreationTime
    }
}

function Get-DPMBackups
{
    param($Game)

    $gameFolder = Join-Path (Join-Path $PSScriptRoot "..\Backups") $Game.Name

    if (!(Test-Path $gameFolder))
    {
        return @()
    }

    return Get-ChildItem $gameFolder -Directory |
           Sort-Object CreationTime -Descending
}

function Restore-DPMBackup
{
    param(
        $Game,
        $BackupFolder
    )

    $ProfilePath = Get-DPMSaveFolder $Game

    if (!(Test-DPMBackup $BackupFolder.FullName))
{
    Write-DPMLog "ERROR" "Backup corrupto: $($BackupFolder.Name)"

    Write-Host ""
    Write-Host "El backup está dañado." -ForegroundColor Red

    return
}

    Copy-DPMFolder $BackupFolder.FullName $ProfilePath

    Write-DPMLog "INFO" "Backup restaurado: $($BackupFolder.Name)"
    
}

function Test-DPMBackup
{
    param(
        [string]$BackupPath
    )

    if (!(Test-Path $BackupPath))
    {
        return $false
    }

    $files = Get-ChildItem $BackupPath -File

    if ($files.Count -eq 0)
    {
        return $false
    }

    return $true
}

function Initialize-DPMBackup
{
    $path = ".\Backups"

    try
    {
        if(!(Test-Path $path))
        {
            New-Item `
            -ItemType Directory `
            -Path $path `
            -Force | Out-Null

            return New-DPMResult `
                "Backup" `
                $true `
                "Carpeta creada." `
                "Info"
        }

        return New-DPMResult `
            "Backup" `
            $true `
            "Carpeta existente." `
            "Info"
    }
    catch
    {
        return New-DPMResult `
            "Backup" `
            $false `
            $_.Exception.Message `
            "Error"
    }
}

Export-ModuleMember -Function `
    New-DPMBackup,
    Remove-DPMOldBackups,
    Get-DPMBackups,
    Restore-DPMBackup,
    Test-DPMBackup,
    Initialize-DPMBackup