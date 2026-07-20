\# Architecture



\## General Overview



DELTARUNE Profile Manager follows a modular architecture.



Each module has a single responsibility.



Launcher.ps1 acts only as the coordinator and delegates work to the corresponding modules.



\---



\## Program Flow



Launcher.ps1



↓



Bootstrap



↓



Configuration



↓



Game Detection



↓



Main Menu



↓



Profile Management



↓



Game Launch



↓



Save Synchronization



↓



Backup Creation



↓



Return to Menu



\---



\## Modules



\### Launcher



Coordinates the application.



Responsibilities:



\- Import modules

\- Execute Bootstrap

\- Show the main menu

\- Coordinate the application flow



\---



\### Bootstrap



Prepares the application before startup.



Responsibilities:



\- Verify project folders

\- Initialize Logger

\- Initialize Backup system

\- Verify configuration



\---



\### Config



Loads and updates Config.json.



Responsibilities:



\- Read configuration

\- Update configuration version

\- Initialize configuration



\---



\### Games



Detects installed DELTARUNE games.



Responsibilities:



\- Search Steam Library

\- Return detected games



\---



\### Saves



Handles game profiles.



Responsibilities:



\- Create profiles

\- Activate profiles

\- Save profiles



\---



\### FileSystem



Low-level file operations.



Responsibilities:



\- Copy folders



\---



\### Launcher Module



Starts DELTARUNE.



Responsibilities:



\- Verify executable

\- Launch game



\---



\### Backup



Backup management.



Responsibilities:



\- Create backups

\- Restore backups

\- Delete old backups

\- Validate backups



\---



\### Logger



Writes log files.



Responsibilities:



\- Create Logs folder

\- Write events



\---



\### ErrorManager



Centralized error handling.



Responsibilities:



\- Execute protected actions

\- Display user-friendly errors



\---



\### Diagnostics



Displays project information.



Responsibilities:



\- Environment information

\- Diagnostics



\---



\### Menu



Displays the main menu.



Responsibilities:



\- Show available games

\- Read user input



\---



\### SettingsMenu



Displays the settings menu.



Responsibilities:



\- Open project folders

\- Open configuration

\- Launch diagnostics



\---



\### Common



Shared utility functions.



Responsibilities:



\- Header

\- Pause

\- Result objects



\---



\## Design Principles



\- One responsibility per module.

\- Reusable functions.

\- Simple program flow.

\- Coordinator modules delegate work.

\- Worker modules perform specific tasks.



\---



\## Future Improvements



\- ModuleLoader

\- GameSession

\- Debug Mode

\- Plugin support

\- Multiple game support



\---



\## Design Philosophy



The project prioritizes readability over compact code.



Functions are intentionally small and descriptive.



Each module performs one task only, making the application easier to maintain and expand.



\---



\## Notes



The architecture evolved incrementally during development.



The final version is the result of continuous refactoring, separating responsibilities into independent modules while keeping the code easy to understand.

