#requires -Version 7.4
[CmdletBinding()]
param([uri]$BaseUri = 'https://portal.example.test/')
$ErrorActionPreference = 'Stop'

# This fixture is a small, well-formed XML export, not arbitrary HTML.
[xml]$page = Get-Content -LiteralPath "$PSScriptRoot/links.xml" -Raw
$links = foreach ($anchor in $page.page.a) {
    $target = [uri]::new($BaseUri, $anchor.href)
    if ($target.Scheme -notin 'http', 'https') { continue }

    [pscustomobject]@{
        Page     = $target.GetLeftPart([UriPartial]::Path)
        HostName = $target.Host
        UsesHttp = $target.Scheme -eq 'http'
    }
}
$links | Sort-Object -Property Page -Unique -CaseSensitive
