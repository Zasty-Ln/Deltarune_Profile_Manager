> Proyecto desarrollado como herramienta personal para aprender PowerShell mediante la creación de una aplicación real y completamente modular.

\# DELTARUNE Profile Manager



Version 1.0



\## Descripción



DELTARUNE Profile Manager es una aplicación escrita en PowerShell que permite gestionar múltiples perfiles de guardado para DELTARUNE de forma automática.



Cada instalación del juego dispone de su propio perfil independiente, permitiendo mantener varias partidas sin necesidad de copiar archivos manualmente.



Además, la aplicación crea copias de seguridad automáticas, registra eventos en archivos de log y verifica que el entorno esté correctamente configurado antes de iniciar el programa.



\---



\## Características



\- Gestión automática de perfiles.

\- Cambio automático de la partida activa.

\- Creación automática de backups.

\- Restauración de backups.

\- Eliminación automática de backups antiguos.

\- Sistema de logs.

\- Menú de configuración.

\- Diagnóstico del entorno.

\- Bootstrap de inicio.

\- Arquitectura modular.



\---



\## Requisitos



\- Windows

\- PowerShell 5.1 o superior

\- DELTARUNE instalado



\---



\## Instalación



1\. Descarga el proyecto.

2\. Coloca la carpeta donde desees.

3\. Configura la ruta de Steam en `Config.json`.

4\. Ejecuta `Launcher.ps1`.



\---



\## Uso



Al iniciar el programa aparecerá la lista de juegos detectados.



Opciones disponibles:



\- Seleccionar un juego para iniciarlo.

\- R - Recargar juegos.

\- S - Abrir configuración.

\- Q - Salir.



\---



\## Estructura del proyecto



Launcher.ps1 coordina todos los módulos del programa.



Los módulos se encuentran en la carpeta `Modules`.



Las copias de seguridad se almacenan en `Backups`.



Los registros se almacenan en `Logs`.



\---



\## Autores



Desarrollado por Luna.



Con la ayuda de ChatGPT (OpenAI).



\---



\## Versión



Version 1.0 "Stable"



Released: 20 July 2026

## Posdata



Aunque muchas cosas estén en inglés, me niego a traducirlo, me da demasiada pereza

