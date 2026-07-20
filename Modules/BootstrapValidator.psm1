function Test-DPMFile
{
    param(
        [string]$Path
    )

    if(Test-Path $Path)
    {
        return New-DPMResult `
            $Path `
            $true `
            "Encontrado." `
            "Info"
    }

    return New-DPMResult `
        $Path `
        $false `
        "No existe." `
        "Error"
}

Export-ModuleMember -Function Test-DPMFile