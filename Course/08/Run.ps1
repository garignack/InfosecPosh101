#requires -Version 7.4
[CmdletBinding()]
param(
    [ValidateRange(1, 2147483647)]
    [int] $MinimumDenials = 1
)
$ErrorActionPreference = 'Stop'
$events = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'events.json') -Raw |
    ConvertFrom-Json

$events | Where-Object action -eq Deny |
    Group-Object asset |
    Where-Object Count -ge $MinimumDenials |
    Sort-Object Name |
    ForEach-Object {
        $timeline = $_.Group | Sort-Object time
        [pscustomobject]@{
            Asset = $_.Name
            Denials = $_.Count
            FirstUtc = ([datetime]$timeline[0].time).ToUniversalTime()
            LastUtc = ([datetime]$timeline[-1].time).ToUniversalTime()
        }
    }
