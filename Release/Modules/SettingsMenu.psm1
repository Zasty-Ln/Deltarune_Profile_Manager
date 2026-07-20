function Show-DPMSettingsMenu
{
    Clear-Host

    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host " CONFIGURACION" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan

    Write-Host ""
    Write-Host "[1] Abrir carpeta de Backups"
    Write-Host "[2] Abrir carpeta de Logs"
    Write-Host "[3] Abrir Config.json"
    Write-Host "[4] Ejecutar diagnostico"
    Write-Host "[B] Volver"

    Write-Host ""

    return (Read-Host "Seleccione una opcion")
}

Export-ModuleMember -Function Show-DPMSettingsMenu