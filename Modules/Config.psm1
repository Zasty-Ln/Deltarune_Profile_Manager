function Get-DPMConfig
{
    $ConfigPath = ".\Config.json"

    $Config = Get-Content `
    $ConfigPath `
    -ErrorAction Stop |
    ConvertFrom-Json

    $Result = Update-DPMConfig $Config

    if($Result.Updated)
    {
        $Result.Config |
        ConvertTo-Json -Depth 10 |
        Set-Content $ConfigPath
    }

    return $Result.Config
}
function Update-DPMConfig
{
    param($Config)

    $Updated = $false

    if($null -eq $Config.ConfigVersion)
    {
        $Config | Add-Member `
            -MemberType NoteProperty `
            -Name ConfigVersion `
            -Value 1

        $Updated = $true
    }

    return [PSCustomObject]@{

    Config = $Config

    Updated = $Updated

    }
}
function Initialize-DPMConfig
{
    $ConfigPath = ".\Config.json"

    try
    {
        if(!(Test-Path $ConfigPath))
        {
            return New-DPMResult `
                "Config" `
                $false `
                "No existe Config.json." `
                "Error"
        }

        Get-DPMConfig | Out-Null

        return New-DPMResult `
            "Config" `
            $true `
            "Configuracion correcta." `
            "Info"
    }
    catch
    {
        return New-DPMResult `
            "Config" `
            $false `
            $_.Exception.Message `
            "Error"
    }
}

Export-ModuleMember -Function Initialize-DPMConfig
Export-ModuleMember -Function Update-DPMConfig
Export-ModuleMember -Function Get-DPMConfig