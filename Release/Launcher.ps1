[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001 > $null

Clear-Host

Import-Module ".\Modules\Config.psm1" -Force
Import-Module ".\Modules\Games.psm1" -Force
Import-Module ".\Modules\Common.psm1" -Force
Import-Module ".\Modules\Menu.psm1" -Force
Import-Module ".\Modules\Launcher.psm1" -Force
Import-Module ".\Modules\Saves.psm1" -Force
Import-Module ".\Modules\FileSystem.psm1" -Force
Import-Module ".\Modules\Logger.psm1" -Force
Import-Module ".\Modules\Backup.psm1" -Force
Import-Module ".\Modules\SettingsMenu.psm1" -Force
Import-Module ".\Modules\Diagnostics.psm1" -Force
Import-Module ".\Modules\ErrorManager.psm1" -Force
Import-Module ".\Modules\Bootstrap.psm1" -Force
Import-Module ".\Modules\Version.psm1" -Force

Initialize-DPMBootstrap

$config = Get-DPMConfig

Write-DPMLog "INFO" "Aplicación iniciada."

while($true)
{
    
        $games = Get-DPMGames $config

        $option = Show-DPMMenu $games

        switch($option.ToUpper())
        {

        "Q"
        {
            Write-DPMLog `
                "INFO" `
                "Aplicación cerrada."
            break
        }

        "R"
        {
            continue
        }

        "S"
        {
            $exitSettings = $false

            while (-not $exitSettings)
            {
                $setting = Show-DPMSettingsMenu

                switch($setting.ToUpper())
                {
                    "1"
                    {
                        Start-Process `
                            explorer.exe `
                           ".\Backups"
                    }

                    "2"
                    {
                        Start-Process `
                            explorer.exe `
                            ".\Logs"
                    }

                    "3"
                    {
                        Start-Process ".\Config.json"
                    }

                    "4"
                    {
                        Show-DPMEnvironment
                    }

                    "B"
                    {
                       $exitSettings = $true
                    }

                     default
                    {
                        Wait-DPM "Opción no válida."
                    }
                }
            }
        }

        default
        {

            if($option -match "^\d+$")
            {

                $index = [int]$option - 1

                if($index -ge 0 -and $index -lt $games.Count)
                {

                    Initialize-DPMSave $games[$index]

                    Set-DPMActiveSave $games[$index]

                    Start-DPMGame $games[$index]

                    Write-DPMLog "INFO" "Juego cerrado: $($games[$index].Name)"

                    Save-DPMActiveSave $games[$index]

                    Write-DPMLog "INFO" "Perfil guardado: $($games[$index].Name)"

                    New-DPMBackup $games[$index]

                    Remove-DPMOldBackups $games[$index]

                    Wait-DPM "Pulsa ENTER para volver al menú"

                }

                else
                {

                    Wait-DPM "Juego inexistente."

                }

            }

            else
            {

                Wait-DPM "Opción no válida."

            }

        }

    }   

}