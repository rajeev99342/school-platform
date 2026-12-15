$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
python "$Root/scripts/contract.py" check
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if (Get-Command openapi-generator -ErrorAction SilentlyContinue) {
  $InstalledVersion = (openapi-generator version).Trim()
  if (!$InstalledVersion.StartsWith('7.28.0')) { throw "OpenAPI Generator 7.28.0 required; found $InstalledVersion." }
  openapi-generator validate -i (Join-Path $Root 'contracts/openapi/school-platform.yaml')
} elseif (Get-Command openapi-generator-cli -ErrorAction SilentlyContinue) {
  openapi-generator-cli version-manager set 7.28.0
  openapi-generator-cli validate -i (Join-Path $Root 'contracts/openapi/school-platform.yaml')
} elseif (Get-Command docker -ErrorAction SilentlyContinue) {
  docker run --rm --mount "type=bind,source=$Root,target=/local" openapitools/openapi-generator-cli:v7.28.0 validate -i /local/contracts/openapi/school-platform.yaml
} else {
  Write-Warning 'OpenAPI structural validation skipped; install OpenAPI Generator CLI 7.28.0 or Docker.'
}
