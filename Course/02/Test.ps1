#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$sample = & "$PSScriptRoot/Run.ps1"
if ($sample.Base64 -cne 'Y2Fmw6k=' -or $sample.ByteCount -ne 5) {
    throw 'Expected the five UTF-8 bytes of café.'
}
foreach ($inputText in @('', 'Hello', "line 1`nline 2", '東京 🐈')) {
    $result = & "$PSScriptRoot/Run.ps1" -Text $inputText
    if (-not [string]::Equals($inputText, $result.Decoded, [StringComparison]::Ordinal)) {
        throw "Round trip failed for [$inputText]."
    }
}
