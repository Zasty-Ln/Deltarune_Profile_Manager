function Show-DPMMenu
{
    param($Games)

    Write-DPMHeader

    Write-Host ""
    Write-Host "Juegos encontrados" -ForegroundColor Yellow
    Write-Host ""

    $i = 1

    foreach($game in $Games)
    {
        Write-Host "[$i] $($game.Name)" -ForegroundColor Green
        $i++
    }
    Write-Host ""
    Write-Host "------------------------------------------"

    Write-Host ""
    Write-Host "[R] Recargar juegos"

    Write-Host "[S] Configuración"

    Write-Host "[Q] Salir"

    $option = Read-Host "Seleccione una opcion"

    return $option
}

Export-ModuleMember -Function Show-DPMMenu