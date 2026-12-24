#requires -Version 7.4
[CmdletBinding()]
param([ValidateRange(1,65535)][int[]]$ApprovedPort = @(443,631))
$ErrorActionPreference = 'Stop'

$inventory = Import-Csv -LiteralPath "$PSScriptRoot/services.csv"
$inventory | Where-Object State -eq Running | ForEach-Object {
    [int]$port = $_.Port
    if ($port -lt 1 -or $port -gt 65535) { throw 'Invalid inventory port' }
    [pscustomobject]@{
        Asset       = $_.Asset
        Service     = $_.Service
        Port        = $port
        NeedsReview = $port -notin $ApprovedPort
    }
} | Sort-Object Port, Asset
