function Wait-DPM
{
    Write-Host ""
    Read-Host "Pulsa ENTER para continuar"
}

function Write-DPMHeader
{
    $Version = Get-DPMVersion

    Clear-Host

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host " DELTARUNE PROFILE MANAGER" -ForegroundColor Cyan
    Write-Host (" Version {0} - {1}" -f `
        $Version.Version,
        $Version.Codename) -ForegroundColor DarkGray
    Write-Host "==========================================" -ForegroundColor Cyan
}

function New-DPMResult
{
    param(
        [string]$Name,

        [bool]$Success,

        [string]$Message,

        [string]$Severity = "Info"
    )

    return [PSCustomObject]@{

        Name = $Name

        Success = $Success

        Message = $Message

        Severity = $Severity

    }
}

Export-ModuleMember -Function `
    Wait-DPM,
    Write-DPMHeader,
    New-DPMResult