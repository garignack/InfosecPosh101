#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$records = @(& "$PSScriptRoot/Run.ps1")
if ($records.Count -ne 3) { throw 'Expected three records' }
foreach ($record in $records) {
    if (($record.PSObject.Properties.Name -join ',') -cne 'EventId,Action,Outcome') {
        throw 'Exported fields changed'
    }
}
if (($records.EventId -join ',') -ne '101,102,103' -or
    ($records.Action -join ',') -cne 'Login,Export,Login' -or
    ($records.Outcome -join ',') -cne 'Denied,Allowed,Allowed') {
    throw 'Unexpected export values'
}
