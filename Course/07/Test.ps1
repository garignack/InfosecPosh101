#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'Run.ps1'
$queue = @(& $run)
if (($queue.Finding -join ',') -ne 'F04,F03,F05,F06') { throw 'Unexpected priority order' }
if ((& $run -MinimumSeverity Critical).Finding -ne 'F04') { throw 'Check closed findings' }
if (@(& $run -MinimumSeverity Medium).Count -ne 5) { throw 'Missing open finding' }
