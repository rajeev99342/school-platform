$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
function Require-Command([string]$Name, [string]$Message) {
  if (!(Get-Command $Name -ErrorAction SilentlyContinue)) { throw $Message }
}
Require-Command 'python' 'Install Python 3.'
Require-Command 'java' 'Install JDK 21.'
Require-Command 'flutter' 'Install Flutter stable 3.50.x and run flutter doctor.'
Require-Command 'docker' 'Install Docker Desktop with Compose v2.'
$JavaVersion = (java -version 2>&1 | Select-Object -First 1)
if ($JavaVersion -notmatch 'version "21') { throw "JDK 21 is required. Detected: $JavaVersion" }
Set-Location $Root
if (!(Test-Path '.env')) { Copy-Item '.env.example' '.env'; Write-Host 'Created .env from .env.example.' }
docker compose up -d mysql redis
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
python scripts/contract.py sync
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& (Join-Path $Root 'scripts/generate-api-client.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& (Join-Path $Root 'scripts/bootstrap-flutter.ps1')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host 'Local setup foundations are ready.'
Write-Host 'Backend: cd backend; .\mvnw.cmd quarkus:dev'
Write-Host 'Flutter: cd frontend; flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080/api/v1'
