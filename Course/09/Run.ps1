#requires -Version 7.4
[CmdletBinding()]
param(
    [ValidateRange(1, 2147483647)]
    [int] $MinimumDenials = 2
)
$ErrorActionPreference = 'Stop'
$queue = & (Join-Path $PSScriptRoot '../07/Run.ps1')
$summary = & (Join-Path $PSScriptRoot '../08/Run.ps1')
$byAsset = @{}
foreach ($row in $summary) { $byAsset[$row.Asset] = $row }

# Emit one row per asset. Multiple tickets must not multiply the event count.
foreach ($group in ($queue | Group-Object Asset | Sort-Object Name)) {
    $events = $byAsset[$group.Name]
    if ($null -eq $events -or $events.Denials -lt $MinimumDenials) { continue }
    [pscustomobject]@{
        Asset = $group.Name
        Owners = ($group.Group.Owner | Sort-Object -Unique) -join ', '
        Findings = $group.Group.Finding -join ', '
        Denials = $events.Denials
        LastUtc = $events.LastUtc.ToString('u')
    }
}
