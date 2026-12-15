$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Version = '7.28.0'
python "$Root/scripts/contract.py" sync
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$Output = Join-Path $Root 'frontend/packages/school_api_client'
if (Test-Path $Output) { Remove-Item -Recurse -Force $Output }
New-Item -ItemType Directory -Force -Path $Output | Out-Null
if (Get-Command openapi-generator -ErrorAction SilentlyContinue) {
  $InstalledVersion = (openapi-generator version).Trim()
  if ($InstalledVersion -ne $Version) { throw "OpenAPI Generator $Version required; found $InstalledVersion." }
  openapi-generator generate -i (Join-Path $Root 'contracts/openapi/school-platform.yaml') -g dart-dio -o $Output --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
} elseif (Get-Command openapi-generator-cli -ErrorAction SilentlyContinue) {
  openapi-generator-cli version-manager set $Version
  openapi-generator-cli generate -i (Join-Path $Root 'contracts/openapi/school-platform.yaml') -g dart-dio -o $Output --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
} elseif (Get-Command docker -ErrorAction SilentlyContinue) {
  docker run --rm --mount "type=bind,source=$Root,target=/local" "openapitools/openapi-generator-cli:v$Version" generate -i /local/contracts/openapi/school-platform.yaml -g dart-dio -o /local/frontend/packages/school_api_client --additional-properties=pubName=school_api_client,pubLibrary=school_api_client,serializationLibrary=built_value
} else {
  throw "Install OpenAPI Generator CLI $Version or Docker, then rerun this script."
}
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
# built_value models need their *.g.dart serializers generated before the package compiles.
Push-Location $Output
try {
  dart pub get
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
  dart run build_runner build
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} finally { Pop-Location }
python "$Root/scripts/contract.py" stamp
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host 'Generated client. Next run: cd frontend; flutter pub get'
