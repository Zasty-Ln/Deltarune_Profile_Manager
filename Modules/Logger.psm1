function Write-DPMLog
{
    param(
        [string]$Level,
        [string]$Message
    )

    $logFolder = Join-Path $PSScriptRoot "..\Logs"

    if (!(Test-Path $logFolder))
    {
        New-Item `
            -ItemType Directory `
            -Path $logFolder `
            -Force | Out-Null
    }

    $logFile = Join-Path $logFolder "$(Get-Date -Format 'yyyy-MM-dd').log"

    $time = Get-Date -Format "HH:mm:ss"

    try
    {
        Add-Content `
            $logFile `
            "[$time] [$Level] $Message"
    }
    catch
    {
        return New-DPMResult `
            "Logger" `
            $false `
            $_.Exception.Message `
            "Error"
    }

    return New-DPMResult `
        "Logger" `
        $true `
        "Log escrito correctamente." `
        "Info"
}

function Initialize-DPMLogger
{
    $path = ".\Logs"

    try
    {
        if(!(Test-Path $path))
        {
            New-Item `
            -ItemType Directory `
            -Path $path `
            -Force | Out-Null

            return New-DPMResult `
                "Logger" `
                $true `
                "Carpeta creada." `
                "Info"
        }

        return New-DPMResult `
            "Logger" `
            $true `
            "Carpeta existente." `
            "Info"
    }
    catch
    {
        return New-DPMResult `
            "Logger" `
            $false `
            $_.Exception.Message `
            "Error"
    }
}

Export-ModuleMember -Function `
    Write-DPMLog,
    Initialize-DPMLogger