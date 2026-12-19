---
name: publicar-version
description: "Usar al preparar una versión nueva de Eureka_Utils: subir el número de versión en todos los sitios, bitácora, pruebas y release."
---

# Publicar una versión

Antes de nada, confirma con Juanra el número (x.y.z) y que se quiere publicar: subir la etiqueta publica la release y no se deshace limpiamente.

## Lista
1. Pruebas en verde en `main` (GitHub Actions) o en local:
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File Tests\Run-Tests.ps1
   ```
2. Versión nueva en `Modules/Core.psm1` (`$script:CfgVersion`), `README.md`, `CHANGELOG.md`, `.github/release-notes.md` e `index.html`. Busca la anterior para no olvidar ninguna: `grep -rn "<versión anterior>" --exclude-dir=.git`.
3. `CHANGELOG.md`: sección `## x.y.z · <fecha>` con Novedades y Correcciones (con sus `E-NNN`).
4. Si hay `.github/release-notes.md`, actualízalo con lo que verá el usuario en la release.
5. Textos nuevos traducidos a los 8 idiomas.
6. PR con todo lo anterior; revisión de `revisor-eureka`; merge.
7. Publicación: Subir la etiqueta `v<versión>` dispara `.github/workflows/release.yml`: pruebas, compilación, firma con SignPath (si está configurado) y release con `.github/release-notes.md`.
8. Comprueba la release: archivos adjuntos, firma (`Get-AuthenticodeSignature`) y huellas SHA-256 publicadas.

No subas etiquetas ni publiques releases sin el visto bueno explícito de Juanra.
