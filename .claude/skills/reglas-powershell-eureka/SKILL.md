---
name: reglas-powershell-eureka
description: "Usar al escribir o cambiar código PowerShell, XAML o C# de Eureka_Utils: reglas de compatibilidad, codificación, seguridad y lecciones de errores pasados."
---

# Reglas de código de la familia Eureka

## Compatibilidad
- Windows PowerShell 5.1, sin módulos externos. Evita sintaxis de PowerShell 7 (`??`, `?.`, operador ternario, `ForEach-Object -Parallel`, `-AsHashtable`).
- `.ps1` y `.psm1` en UTF-8 **con BOM**. Al crear un archivo desde Linux, añade el BOM (`printf '\xEF\xBB\xBF'`) y compruébalo con `head -c3 | xxd`.
- `.cmd` en ASCII con CRLF.
- Programas de Windows con ruta completa: `"$env:SystemRoot\System32\icacls.exe"`, no `icacls`.

## Seguridad y confianza
- Toda acción que modifica el equipo pide confirmación y explica qué hará. Nada se instala ni se borra sin preguntar.
- Nunca desactivar Microsoft Defender ni añadir exclusiones.
- Descargas solo por https y verificadas (huella SHA-256 o firma). Sin `Invoke-Expression` con datos de fuera.
- Sin secretos en el código, los registros ni los exportes. Las credenciales, cifradas con DPAPI.
- Datos personales (nombre del equipo, usuario) fuera de los informes que se comparten.

## Lecciones de errores pasados
- Nombres de funciones largos y descriptivos con el prefijo del módulo: un alias (`rd`, `ri`, `del`…) tiene prioridad sobre una función con el mismo nombre.
- `icacls … /inheritance:r /grant:r …(OI)(CI)… /T` deja **sin permisos** los archivos (los indicadores de herencia solo sirven en carpetas) y no da error. Cambia permisos solo en carpetas, con `/L`, y prueba después que los runspaces siguen cargando los módulos.
- Las tareas en runspace vuelven a cargar los módulos desde disco: lo que funciona en la ventana principal puede fallar en el runspace.
- Las órdenes de `autounattend.xml` y similares no pueden pasar de 259 caracteres.
- `[STAThread]` en el `Main` del lanzador en C# es obligatorio para WPF.
- 0 resultados casi siempre es un error, no un éxito: avísalo.
- Una prueba que no se ejecuta debe fallar, nunca pasar en silencio.

## Interfaz
- Lo largo, en segundo plano; la ventana nunca se congela.
- Textos nuevos en `Lang/*.tsv`, en los 8 idiomas (agente `traductor-eureka`).
- Cada aviso o fallo explica a qué se debe y cómo solucionarlo.

## Antes de dar el cambio por bueno
Ejecuta (o pide que se ejecuten en Windows) `Tests/Run-Tests.ps1` y añade la prueba que cubra lo nuevo.
