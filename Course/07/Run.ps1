#requires -Version 7.4
[CmdletBinding()]
param(
    [ValidateSet('Medium', 'High', 'Critical')]
    [string] $MinimumSeverity = 'High'
)
$ErrorActionPreference = 'Stop'
$rank = @{ Medium = 1; High = 2; Critical = 3 }

Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'findings.csv') |
    Where-Object {
        $_.State -eq 'Open' -and $rank[$_.Severity] -ge $rank[$MinimumSeverity]
    } |
    Sort-Object @{ Expression = { $rank[$_.Severity] }; Descending = $true }, Finding |
    Select-Object Finding, Asset, Severity, Owner
