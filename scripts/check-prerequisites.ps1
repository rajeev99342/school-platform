$ErrorActionPreference = 'Continue'
$Missing = 0
$Checks = @(
  @{ Name = 'JDK 21'; Command = 'java' },
  @{ Name = 'Flutter stable'; Command = 'flutter' },
  @{ Name = 'Dart SDK'; Command = 'dart' },
  @{ Name = 'Docker + Compose v2'; Command = 'docker' },
  @{ Name = 'Claude Code CLI'; Command = 'claude' },
  @{ Name = 'Python 3'; Command = 'python' }
)
foreach ($Check in $Checks) {
  $Found = Get-Command $Check.Command -ErrorAction SilentlyContinue
  if ($Found) { Write-Host ('OK      {0,-20} {1}' -f $Check.Name, $Found.Source) }
  else { Write-Host ('MISSING {0}' -f $Check.Name); $Missing++ }
}
if (Get-Command java -ErrorAction SilentlyContinue) { java -version }
if (Get-Command flutter -ErrorAction SilentlyContinue) { flutter --version }
if (Get-Command docker -ErrorAction SilentlyContinue) { docker compose version }
if (Get-Command openapi-generator -ErrorAction SilentlyContinue) { openapi-generator version }
elseif (Get-Command openapi-generator-cli -ErrorAction SilentlyContinue) { openapi-generator-cli version }
elseif (Get-Command docker -ErrorAction SilentlyContinue) { Write-Host 'INFO    OpenAPI Generator will run from pinned Docker image v7.28.0.' }
else { Write-Host 'MISSING OpenAPI Generator 7.28.0 (or Docker fallback)'; $Missing++ }
if ($Missing -gt 0) { Write-Error 'Install missing prerequisites listed in docs/development/LOCAL_SETUP.md'; exit 1 }
Write-Host 'All required commands are available. Check exact versions against docs/development/TOOL_VERSIONS.md.'
