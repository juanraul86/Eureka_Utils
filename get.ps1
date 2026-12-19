# Eureka_Utils - arranque rapido desde PowerShell, sin instalar nada:
#
#     irm https://juanraul86.github.io/Eureka_Utils/get.ps1 | iex
#
# Que hace, paso a paso (puedes leerlo antes de ejecutarlo):
#   1. Pregunta a GitHub cual es la ultima version publicada de juanraul86/Eureka_Utils.
#   2. Descarga Eureka_Utils_Portable.exe a %LOCALAPPDATA%\Eureka\Eureka_Utils\<version>.
#   3. Comprueba que su huella SHA-256 coincide con la que publica GitHub. Si no coincide, lo borra y no abre nada.
#   4. Lo abre.
# Si Smart App Control esta activado (bloquea los ejecutables sin firmar), descarga en su lugar el codigo fuente
# de esa misma version y abre Eureka_Utils.cmd, que es lo que recomienda la web en ese caso.
#
# Este archivo va en ASCII y sin BOM a proposito: con "irm | iex", Windows PowerShell 5.1 no quita el BOM.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $name = 'Eureka_Utils'
    $repo = 'juanraul86/Eureka_Utils'
    $asset = 'Eureka_Utils_Portable.exe'
    $ua = @{ 'User-Agent' = 'Eureka-get' }
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Write-Host "$name - buscando la ultima version..." -ForegroundColor Cyan
        $rel = @(Invoke-RestMethod "https://api.github.com/repos/$repo/releases?per_page=10" -Headers $ua -UseBasicParsing) |
            ForEach-Object { $_ } | Where-Object { -not $_.draft } | Select-Object -First 1
        if (-not $rel) { throw 'no hay ninguna version publicada' }
        $tag = [string]$rel.tag_name
        if ($tag -notmatch '^v?[0-9][0-9A-Za-z.\-]*$') { throw "nombre de version inesperado: $tag" }
        $dir = Join-Path $env:LOCALAPPDATA "Eureka\$name\$tag"
        New-Item -ItemType Directory -Path $dir -Force | Out-Null

        $sac = $null
        try { $sac = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' -ErrorAction Stop).VerifiedAndReputablePolicyState } catch { }
        if ($sac -eq 1) {
            Write-Host 'Smart App Control esta activado: se usa el codigo fuente de esta version.' -ForegroundColor Yellow
            $cmd = Get-ChildItem $dir -Recurse -Filter "$name.cmd" -ErrorAction SilentlyContinue | Select-Object -First 1
            if (-not $cmd) {
                $zip = Join-Path $dir 'codigo.zip'
                Invoke-WebRequest "https://github.com/$repo/archive/refs/tags/$tag.zip" -OutFile $zip -UseBasicParsing -Headers $ua
                Expand-Archive $zip -DestinationPath $dir -Force
                Remove-Item $zip -Force
                $cmd = Get-ChildItem $dir -Recurse -Filter "$name.cmd" | Select-Object -First 1
                if (-not $cmd) { throw "el codigo fuente de $tag no incluye $name.cmd" }
            }
            Write-Host "Abriendo $name $tag..." -ForegroundColor Green
            Start-Process -FilePath $cmd.FullName
            return
        }

        $a = @($rel.assets) | Where-Object { $_.name -eq $asset } | Select-Object -First 1
        if (-not $a) { throw "la version $tag no incluye $asset" }
        if ([string]$a.digest -notmatch '^sha256:([0-9a-fA-F]{64})$') { throw "GitHub no publica la huella SHA-256 de $asset" }
        $expected = $Matches[1].ToUpperInvariant()
        $file = Join-Path $dir $asset
        if (-not (Test-Path $file) -or (Get-FileHash $file -Algorithm SHA256).Hash -ne $expected) {
            Write-Host "Descargando $asset ($tag)..." -ForegroundColor Cyan
            $part = "$file.part"
            Invoke-WebRequest $a.browser_download_url -OutFile $part -UseBasicParsing -Headers $ua
            $hash = (Get-FileHash $part -Algorithm SHA256).Hash
            if ($hash -ne $expected) {
                Remove-Item $part -Force
                throw "la huella no coincide (esperada $expected, obtenida $hash); no se abre nada"
            }
            Move-Item $part $file -Force
        }
        Write-Host "Huella SHA-256 comprobada: $expected" -ForegroundColor Green
        Write-Host "Abriendo $name $tag..." -ForegroundColor Green
        Start-Process -FilePath $file
    } catch {
        Write-Host "No se ha podido abrir ${name}: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "Descarga manual: https://github.com/$repo/releases" -ForegroundColor Yellow
    }
}
