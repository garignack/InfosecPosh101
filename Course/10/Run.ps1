#requires -Version 7.4
[CmdletBinding()]
param(
    [int[]] $Id = @(4624, 4625),
    [datetimeoffset] $StartTime = [datetimeoffset]::MinValue
)
$ErrorActionPreference = 'Stop'

[xml] $document = Get-Content -LiteralPath "$PSScriptRoot/events.xml" -Raw
$document.Events.Event | ForEach-Object {
    $system = $_.System
    $target = $_.EventData.Data | Where-Object Name -EQ 'TargetUserName'
    [pscustomobject]@{
        RecordId       = [long] $system.EventRecordID
        Id             = [int] $system.EventID
        TimeCreated    = [datetimeoffset] $system.TimeCreated.SystemTime
        MachineName    = $system.Computer
        TargetUserName = $target.InnerText
    }
} | Where-Object {
    $_.Id -in $Id -and $_.TimeCreated -ge $StartTime
} | Sort-Object TimeCreated, RecordId
