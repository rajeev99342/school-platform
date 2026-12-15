$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
python "$Root/scripts/contract.py" sync
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
