
$ErrorActionPreference = "Stop"

# Localiza a raiz do projeto
$ProjectRoot = Split-Path -Parent $PSScriptRoot
Set-Location $ProjectRoot

Write-Host "Diretório do projeto: $ProjectRoot"

Write-Host "Aguardando PostgreSQL..."

do {
    docker compose exec -T db pg_isready -U movieflix -d movieflix 2>$null
    $dbReady = $LASTEXITCODE -eq 0

    if (-not $dbReady) {
        Start-Sleep -Seconds 2
    }
} until ($dbReady)

Write-Host "PostgreSQL disponível!"

Write-Host "Aguardando aplicação Spring Boot..."

do {
    docker compose exec -T app sh -c "curl -fsS http://localhost:8080/actuator/health" 2>$null
    $appReady = $LASTEXITCODE -eq 0

    if (-not $appReady) {
        Start-Sleep -Seconds 2
    }
} until ($appReady)

Write-Host "Aplicação disponível!"

Write-Host "Executando SQL..."

$sqlPath = Join-Path $ProjectRoot "database\init.sql"

if (-not (Test-Path $sqlPath)) {
    throw "Arquivo SQL não encontrado: $sqlPath"
}

$sqlFile = Get-Item $sqlPath

if ($sqlFile.Length -eq 0) {
    throw "O arquivo init.sql está vazio!"
}

Write-Host "Arquivo encontrado: $sqlPath"
Write-Host "Tamanho: $($sqlFile.Length) bytes"

# Copia o SQL para dentro do container
docker compose cp $sqlPath db:/tmp/init.sql

if ($LASTEXITCODE -ne 0) {
    throw "Falha ao copiar init.sql para o container."
}

# Executa o SQL diretamente no container
docker compose exec -T db psql `
    -v ON_ERROR_STOP=1 `
    -U movieflix `
    -d movieflix `
    -f /tmp/init.sql

if ($LASTEXITCODE -ne 0) {
    throw "Erro ao executar init.sql"
}

Write-Host "Carga inicial concluída!" -ForegroundColor Green

