# Paquete de winget de Eureka_Utils

Manifiesto de la versión **2.4.1** listo para proponerlo al repositorio oficial de winget ([microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs)). Cuando lo acepten se podrá instalar con:

```powershell
winget install Eureka.Utils
```

Lo instalado con winget no lleva la marca de «descargado de Internet», así que SmartScreen no muestra su aviso.

## Proponer esta versión (una sola vez)

1. Comprueba el manifiesto en Windows: `winget validate --manifest winget/manifests/e/Eureka/Utils/2.4.1`
2. Pruébalo en local: `winget settings --enable LocalManifestFiles` y después `winget install --manifest winget/manifests/e/Eureka/Utils/2.4.1`
3. Envíalo con [wingetcreate](https://github.com/microsoft/winget-create): `wingetcreate submit winget/manifests/e/Eureka/Utils/2.4.1` (te pedirá iniciar sesión en GitHub y abrirá el pull request en microsoft/winget-pkgs con tu cuenta).

## Versiones siguientes

Tras publicar una versión nueva en GitHub Releases:

```powershell
wingetcreate update Eureka.Utils --version <versión> --urls https://github.com/juanraul86/Eureka_Utils/releases/download/v<versión>/Eureka_Utils_Portable.exe --submit
```

La huella SHA-256 la calcula wingetcreate al descargar el archivo.
