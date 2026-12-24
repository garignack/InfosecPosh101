#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$rows = @(& "$PSScriptRoot/Run.ps1")
if ($rows.Count -ne 2 -or $rows[0].Device -ne 'desk-03' -or $rows[0].Events -ne 10) {
    throw 'Expected desk-03 to rank first among two denied devices.'
}
if ($rows[1].Device -ne 'desk-01' -or $rows[1].Events -isnot [int] -or $rows[1].Events -ne 5) {
    throw 'Expected two batches to sum to five events.'
}
$allowed = @(& "$PSScriptRoot/Run.ps1" -Action Allowed)
if (($allowed.Device -join ',') -ne 'desk-02,desk-04' -or ($allowed.Events -join ',') -ne '20,1') {
    throw 'Allowed events included the wrong devices or counts.'
}
