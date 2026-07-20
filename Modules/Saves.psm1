function Get-DPMSaveFolder
{
    param($Game)

    $local = $env:LOCALAPPDATA

    switch($Game.Name)
    {

        "DELTARUNE"
        {
            return Join-Path $local "DELTARUNE_NORMAL"
        }

        "DELTARUNE Network"
        {
            return Join-Path $local "DELTARUNE_NETWORK"
        }

        default
        {

            $safe = $Game.Name.Replace(" ","_").ToUpper()

            return Join-Path $local $safe

        }

    }

}

function Initialize-DPMSave
{
    param($Game)

    $ProfilePath = Get-DPMSaveFolder $Game

    $ActivePath = Join-Path $env:LOCALAPPDATA "DELTARUNE"

    if(!(Test-Path $ProfilePath))
    {

        Write-Host ""

        Write-Host "Creando perfil..." -ForegroundColor Yellow

        New-Item `
        -ItemType Directory `
        -Path $ProfilePath `
        -Force | Out-Null

        if(Test-Path $ActivePath)
        {

            Copy-Item `
            "$ActivePath\*" `
            $ProfilePath `
            -Recurse `
            -Force

        }

    }

}

function Set-DPMActiveSave
{

    param($Game)

    $ProfilePath = Get-DPMSaveFolder $Game

    $ActivePath = Join-Path $env:LOCALAPPDATA "DELTARUNE"

    if(Test-Path $ActivePath)
    {
        Remove-Item $ActivePath -Recurse -Force
    }

    Copy-DPMFolder $ProfilePath $ActivePath

}
function Save-DPMActiveSave
{
    param($Game)

    $ProfilePath = Get-DPMSaveFolder $Game
    $ActivePath = Join-Path $env:LOCALAPPDATA "DELTARUNE"

    if (!(Test-Path $ActivePath))
    {
        return New-DPMResult `
            "Save" `
            $false `
            "No existe la partida activa." `
            "Warning"
    }

    if (!(Test-Path $ProfilePath))
    {
        New-Item -ItemType Directory -Path $ProfilePath -Force | Out-Null
    }

    Copy-DPMFolder $ActivePath $ProfilePath

    return New-DPMResult `
        "Save" `
        $true `
        "Perfil guardado correctamente." `
        "Info"
}

Export-ModuleMember -Function Set-DPMActiveSave
Export-ModuleMember -Function Get-DPMSaveFolder
Export-ModuleMember -Function Initialize-DPMSave
Export-ModuleMember -Function Save-DPMActiveSave