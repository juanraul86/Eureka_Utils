# Eureka_Utils · guía para Claude

Eureka_Utils es una herramienta portable para Windows: configurador de equipos Windows 11: hardware, software con winget, bloatware, ajustes, cuentas y dominio, diagnóstico y USB de instalación. Forma parte de la familia Eureka (Eureka_Utils, Eureka_CyberKit y Eureka_CloudSpeed), que comparte estilo, idiomas y forma de publicar.

Responde y escribe siempre en español claro. Los textos para el usuario final se traducen a los 8 idiomas.

## Estructura
- `Eureka_Utils.ps1` y `Eureka_Utils.cmd`: punto de entrada. `UI/`: XAML (WPF). `Modules/*.psm1`: lógica, funciones con el prefijo `Cfg` (por ejemplo `Get-CfgVersion`).
- `Catalog/`: `Catalog/software.json` (apps de winget con detección, dependencias e impacto), `Catalog/bloatware.json` (riesgo bajo/medio/alto) y `Catalog/profiles.json`.
- `Lang/*.tsv`: textos de la interfaz, columnas `es|en|fr|pt|eu|ca|ca-valencia|gl`.
- `Build/`: compilación del `.exe` (lanzador en C#) y firma. `Tests/Run-Tests.ps1`: pruebas.
- Versión: $script:CfgVersion en `Modules/Core.psm1`.

## Reglas del código
- Windows PowerShell 5.1, sin dependencias externas. Nada que solo funcione en PowerShell 7.
- `.ps1` y `.psm1` en **UTF-8 con BOM** (si no, las tildes se rompen en 5.1). Las pruebas lo comprueban.
- Programas de Windows siempre con su ruta completa de System32 (`$env:SystemRoot\System32\...`).
- Toda acción que modifica el equipo pide confirmación antes y dice qué va a hacer.
- Lo largo va en segundo plano (runspace) para no congelar la ventana.
- Los textos nuevos de la interfaz se añaden a `Lang/` en los 8 idiomas, con los mismos huecos `{0}`, `{1}`.
- Solo https, sin código dinámico (`Invoke-Expression`) y sin secretos en el repositorio.
- `Eureka_Utils.cmd` va en ASCII con finales CRLF (lo comprueban las pruebas).
- Cada botón lanza su tarea en un runspace que vuelve a cargar los módulos desde disco: nunca cambies permisos de la carpeta de la app sin probar que los runspaces siguen leyendo los módulos (ver E-001 a E-003 y E-009 a E-011).
- Las órdenes de `autounattend.xml` no pueden pasar de 259 caracteres (E-009).

## Pruebas
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File Tests\Run-Tests.ps1
```
Solo funcionan en Windows (WPF, DPAPI, C#). En un contenedor Linux no se pueden ejecutar: dilo así («sin ejecutar las pruebas») y deja que las ejecute GitHub Actions en el PR o Juanra en su PC. Toda corrección añade la prueba que habría detectado el fallo.

## Errores y versiones
- Cada error corregido se documenta en `REGISTRO-DE-ERRORES.md` (skill `registro-de-errores`).
- Novedades en `CHANGELOG.md`. Al subir de versión, actualiza `Modules/Core.psm1` (`$script:CfgVersion`), `README.md`, `CHANGELOG.md`, `.github/release-notes.md` e `index.html` (skill `publicar-version`).
- Subir la etiqueta `v<versión>` dispara `.github/workflows/release.yml`: pruebas, compilación, firma con SignPath (si está configurado) y release con `.github/release-notes.md`.

## Agentes y skills de este repositorio
- Agentes (`.claude/agents/`): `revisor-eureka` (QA independiente, solo lee), `depurador-eureka` (fallos por causa raíz), `traductor-eureka` (`Lang/*.tsv`), `catalogo-eureka` (entradas de `Catalog/`).
- Skills (`.claude/skills/`): `evidencia-y-revision`, `reglas-powershell-eureka`, `registro-de-errores`, `publicar-version`.
- MCP (`.mcp.json`): `microsoft-learn` (documentación oficial de Windows, PowerShell, Azure y .NET). Consúltalo antes de dar por buena una API, un cmdlet o un parámetro que pueda haber cambiado.

## Forma de trabajar
- Nada se da por hecho sin evidencia (skill `evidencia-y-revision`).
- Quien implementa no revisa su propio trabajo: la revisión la hace `revisor-eureka` en un contexto nuevo, lanzada por quien coordina.
- Commits y PR en español, con lo que cambia y cómo se ha probado.
