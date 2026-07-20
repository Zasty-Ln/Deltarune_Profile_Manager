function Copy-DPMFolder
{
    param(
        [string]$Source,
        [string]$Destination
    )

    if (!(Test-Path $Source))
    {
        return New-DPMResult `
            "FileSystem" `
            $false `
            "La carpeta origen no existe." `
            "Error"
    }

    if (!(Test-Path $Destination))
    {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    }
    try
    {
        robocopy `
            $Source `
            $Destination `
            /E `
            /R:1 `
            /W:1 `
            /NFL `
            /NDL `
            /NJH `
            /NJS `
            /NP | Out-Null

        return New-DPMResult `
            "FileSystem" `
            $true `
            "Carpeta copiada correctamente." `
            "Info"
    }
    catch
    {
        return New-DPMResult `
           "FileSystem" `
           $false `
           $_.Exception.Message `
           "Error"
    }
}

Export-ModuleMember -Function Copy-DPMFolder