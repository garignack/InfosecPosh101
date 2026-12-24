#requires -Version 7.4
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'

$events = Get-Content -LiteralPath "$PSScriptRoot/events.json" -Raw | ConvertFrom-Json
foreach ($event in $events) {
    # Check even the fields we intend to share.
    if ($event.id -isnot [long] -or $event.action -isnot [string] -or
        $event.outcome -isnot [string] -or $event.action -cnotin 'Login', 'Export' -or
        $event.outcome -cnotin 'Allowed', 'Denied') {
        throw 'Unexpected audit record. Review the input schema before exporting.'
    }

    [pscustomobject]@{
        EventId = $event.id
        Action  = $event.action
        Outcome = $event.outcome
    }
}
