function Get-DPMVersion
{
    return [PSCustomObject]@{

        Name = "DELTARUNE Profile Manager"

        Version = "1.0.0"

        Author = "Luna"

        Codename = "Ralsei"

    }
}

Export-ModuleMember -Function Get-DPMVersion