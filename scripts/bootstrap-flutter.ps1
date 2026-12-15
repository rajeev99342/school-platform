$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location (Join-Path $Root 'frontend')
if (!(Test-Path 'android') -or !(Test-Path 'ios') -or !(Test-Path 'web')) {
  flutter create --platforms=android,ios,web --org com.acme.schoolplatform .
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
flutter pub get
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
