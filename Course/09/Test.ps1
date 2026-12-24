#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'Run.ps1'
$report = @(& $run)
if ($report.Count -ne 1 -or $report[0].Asset -ne 'app-01') { throw 'Wrong asset selection' }
if ($report[0].Findings -ne 'F04, F05' -or $report[0].Owners -ne 'Platform' -or
    $report[0].Denials -ne 3) { throw 'Tickets or events lost or duplicated' }
$all = @(& $run -MinimumDenials 1)
if (($all.Asset -join ',') -ne 'app-01,desk-02' -or $all[1].Findings -ne 'F03') {
    throw 'Incorrect correlation at minimum threshold'
}
if (@(& $run -MinimumDenials 4).Count -ne 0) { throw 'Unexpected report rows' }
