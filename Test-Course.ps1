#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$lessons = Get-ChildItem -LiteralPath "$PSScriptRoot/Course" -Directory | Sort-Object Name
foreach ($id in 1..10) {
    if ('{0:00}' -f $id -notin $lessons.Name) { throw "Missing lesson $id" }
}
foreach ($lesson in $lessons) {
    foreach ($file in 'README.md','Run.ps1','Test.ps1') {
        if (!(Test-Path -LiteralPath "$lesson/$file" -PathType Leaf)) { throw "Missing $lesson/$file" }
    }
    & "$lesson/Test.ps1"
    Write-Output "PASS $($lesson.Name)"
}
