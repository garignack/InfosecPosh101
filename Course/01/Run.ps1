#requires -Version 7.4
[CmdletBinding()]
param(
    [ValidateSet('Allowed', 'Denied')]
    [string] $Action = 'Denied'
)
$ErrorActionPreference = 'Stop'

Import-Csv -LiteralPath "$PSScriptRoot/events.csv" |
    Where-Object Action -EQ $Action |
    Group-Object Device |
    ForEach-Object {
        # A row is a batch. Count the events inside each batch.
        $total = $_.Group | Measure-Object -Property Count -Sum
        [pscustomobject]@{
            Device = $_.Name
            Action = $Action
            Events = [int] $total.Sum
        }
    } |
    Sort-Object -Property @{ Expression = 'Events'; Descending = $true }, Device
