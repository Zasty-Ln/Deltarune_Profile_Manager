function Import-DPMModules
{
    $modules = @(
        "Config",
        "Games",
        "Menu",
        "Launcher",
        "Saves"
    )

    foreach ($module in $modules)
    {
        Remove-Module $module -ErrorAction SilentlyContinue
    }

    Import-Module ".\Modules\Config.psm1" -Force
    Import-Module ".\Modules\Games.psm1" -Force
    Import-Module ".\Modules\Menu.psm1" -Force
    Import-Module ".\Modules\Launcher.psm1" -Force
    Import-Module ".\Modules\Saves.psm1" -Force
}