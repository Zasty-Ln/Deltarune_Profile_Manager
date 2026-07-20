function Start-DPMGame
{
    param($Game)

    if(!(Test-Path $Game.FullName))
    {
        Write-Host ""
        Show-DPMError "La carpeta no existe." -ForegroundColor Red
        return
    }

    $exe = Join-Path $Game.FullName "DELTARUNE.exe"

    if(!(Test-Path $exe))
    {
        Write-Host ""
        Show-DPMError "No se encontró DELTARUNE.exe." -ForegroundColor Red
        return
    }

    Write-Host ""
    Write-Host "Abriendo..." -ForegroundColor Yellow

    $process = Start-Process $exe -PassThru

    $process.WaitForExit()
}

Export-ModuleMember -Function Start-DPMGame