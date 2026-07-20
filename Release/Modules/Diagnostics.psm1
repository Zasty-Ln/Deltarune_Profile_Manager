function Test-DPMEnvironment
{
    $result = @()

    $checks = @(
        @{
            Name = "Config.json"
            Path = ".\Config.json"
        },
        @{
            Name = "Backups"
            Path = ".\Backups"
        },
        @{
            Name = "Logs"
            Path = ".\Logs"
        }
    )

    foreach($check in $checks)
    {
        $result += [PSCustomObject]@{

            Name = $check.Name

            Exists = Test-Path $check.Path

        }
    }

    return $result
}

Export-ModuleMember -Function Test-DPMEnvironment
function Show-DPMEnvironment
{
    $checks = Test-DPMEnvironment

    Clear-Host

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host " DIAGNOSTICO" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""

    foreach($check in $checks)
    {
        if($check.Exists)
        {
            Write-Host "[OK]  $($check.Name)" -ForegroundColor Green
        }
        else
        {
            Write-Host "[ERROR] $($check.Name)" -ForegroundColor Red
        }
    }

    Write-Host ""

    Wait-DPM "Pulsa ENTER para continuar"
}

Export-ModuleMember -Function Show-DPMEnvironment