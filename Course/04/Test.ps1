#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$pages = @(& "$PSScriptRoot/Run.ps1")
if ($pages.Count -ne 3) { throw 'Expected three unique web pages' }
if ($pages.Where({ $_.Page -ceq 'https://portal.example.test/help' }).Count -ne 1) {
    throw 'Relative and absolute help links should collapse'
}
$http = @($pages | Where-Object UsesHttp)
if ($http.Count -ne 1 -or $http[0].HostName -ne 'old.example.test') {
    throw 'Expected only the news link to use HTTP'
}
$alternate = @(& "$PSScriptRoot/Run.ps1" -BaseUri 'https://preview.example.test/')
if ($alternate.Count -ne 4 -or 'https://preview.example.test/help' -notin $alternate.Page) {
    throw 'Changing the base should move only the relative link'
}
