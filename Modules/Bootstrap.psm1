function Initialize-DPMBootstrap
{
    Clear-Host

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host " BOOTSTRAP" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan

    $Results = @()

    $Results += Invoke-DPMBootstrapStep "Logger" {

        Initialize-DPMLogger

    }

    $Results += Invoke-DPMBootstrapStep "Backups" {

        Initialize-DPMBackup

    }

    $Results += Invoke-DPMBootstrapStep "Configuracion" {

        Initialize-DPMConfig

    }

    Write-Host ""

    $Failed = $Results | Where-Object { !$_.Success }

    if($Failed.Count -gt 0)
    {
        Write-Host ""
        Write-Host "Bootstrap finalizado con errores." -ForegroundColor Red

        Wait-DPM "Pulsa ENTER para salir."

        exit
    }

    Write-Host ""
    Write-Host "Bootstrap completado correctamente." -ForegroundColor Green

    Start-Sleep -Milliseconds 500
}

Export-ModuleMember -Function Initialize-DPMBootstrap
function Test-DPMProjectFolders
{
    $folders = @(
        "Backups",
        "Logs"
    )

    foreach($folder in $folders)
    {
        if(!(Test-Path ".\$folder"))
        {
            Write-Host "[CREAR] $folder" -ForegroundColor Yellow
        }
        else
        {
            Write-Host "[ OK ] $folder" -ForegroundColor Green
        }
    }
}
function Test-DPMConfig
{
    if(Test-Path ".\Config.json")
    {
        Write-Host "[ OK ] Config.json" -ForegroundColor Green
    }
    else
    {
        Write-Host "[ERROR] Config.json" -ForegroundColor Red
    }
}
function Invoke-DPMBootstrapStep
{
    param(
        [string]$Name,
        [scriptblock]$Action
    )

    $Start = Get-Date

    $Result = Invoke-DPMAction $Action

    $Elapsed = (Get-Date) - $Start

    if($Result.Success)
    {
        Write-Host ("[ OK ] {0,-15} {1} ({2:N0} ms)" -f `
            $Name,
            $Result.Message,
            $Elapsed.TotalMilliseconds) `
            -ForegroundColor Green
    }
    else
    {
        Write-Host ("[FAIL] {0,-15} {1}" -f `
            $Name,
            $Result.Message) `
            -ForegroundColor Red
    }

    return $Result
}