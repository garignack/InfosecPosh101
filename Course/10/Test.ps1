#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$run = "$PSScriptRoot/Run.ps1"
$events = @(& $run)
if (($events.RecordId -join ',') -ne '101,102,103,104,105') { throw 'Incorrect record set or order.' }
if ($events[0].Id -isnot [int] -or $events[0].TimeCreated -isnot [datetimeoffset]) {
    throw 'Expected typed event IDs and timestamps.'
}
$failures = @(& $run -Id 4625)
if (($failures.RecordId -join ',') -ne '101,102,103') { throw 'Incorrect failed logons.' }
$groups = $failures | Group-Object MachineName, TargetUserName | Where-Object Count -GT 1
if ($groups.Count -ne 2 -or $groups.Group[0].TargetUserName -ne 'alex' -or
    $groups.Group[0].MachineName -ne 'desk-01') { throw 'Incorrect repeat failures.' }
$timeline = $events | Where-Object { $_.MachineName -eq 'desk-01' -and $_.TargetUserName -eq 'alex' }
if (($timeline.Id -join ',') -ne '4625,4625,4624') { throw 'Unexpected logon sequence.' }
$bounded = @(& $run -Id 4625 -StartTime '2026-01-10T11:03:00+01:00')
if ($bounded.Count -ne 1 -or $bounded[0].RecordId -ne 103) { throw 'Incorrect inclusive time filter.' }
if (@(& $run -Id 9999).Count) { throw 'Expected no matches.' }
