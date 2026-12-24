#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$rows = @(& "$PSScriptRoot/Run.ps1")
if (($rows.Port -join ',') -ne '443,443,443,631,9100' -or $rows[0].Port -isnot [int]) {
    throw 'Expected numeric, sorted ports of running services'
}
$review = @($rows | Where-Object NeedsReview)
if ($review.Count -ne 1 -or $review[0].Asset -ne 'desk-03' -or $review[0].Service -ne 'Metrics') {
    throw 'Unexpected service review list'
}
$strict = @(& "$PSScriptRoot/Run.ps1" -ApprovedPort 443 | Where-Object NeedsReview)
if ($strict.Count -ne 2 -or $strict[0].Asset -ne 'desk-02') {
    throw 'Strict policy should add only the running print service'
}
