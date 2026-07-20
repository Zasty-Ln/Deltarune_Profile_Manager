function Show-DPMError
{
    param(
        [string]$Message
    )

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red

    Write-Host ""
    Write-Host $Message -ForegroundColor Yellow
    Write-Host ""

    Wait-DPM "Pulsa ENTER para continuar"
}

Export-ModuleMember -Function Show-DPMError
function Invoke-DPMAction
{
    param(
        [scriptblock]$Action
    )

    try
    {
        return & $Action
    }
    catch
    {
        return New-DPMResult `
            "Action" `
            $false `
            $_.Exception.Message `
            "Fatal"
    }
}

Export-ModuleMember -Function Invoke-DPMAction