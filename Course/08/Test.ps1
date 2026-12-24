#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'Run.ps1'
$rows = @(& $run)
if (($rows.Asset -join ',') -ne 'app-01,desk-02' -or ($rows.Denials -join ',') -ne '3,1') {
    throw 'Only denied connections should contribute'
}
if ($rows[0].FirstUtc.ToString('u') -ne '2026-01-10 10:01:00Z' -or
    $rows[0].LastUtc.ToString('u') -ne '2026-01-10 10:05:00Z') { throw 'Unexpected time range' }
if (@(& $run -MinimumDenials 3).Count -ne 1) { throw 'Threshold should be inclusive' }
if (@(& $run -MinimumDenials 4).Count -ne 0) { throw 'Expected no matches' }
