function Get-DPMGames
{
    param($Config)

    if(!(Test-Path $Config.SteamLibrary))
    {
       return New-DPMResult `
            "Games" `
            $false `
            "La Steam Library no existe." `
            "Error"
    }

    $games = Get-ChildItem `
    $Config.SteamLibrary `
    -Directory `
    -Filter "DELTARUNE*"

    return $games
}

Export-ModuleMember -Function Get-DPMGames