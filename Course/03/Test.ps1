#requires -Version 7.4
$ErrorActionPreference = 'Stop'
$baseline = & "$PSScriptRoot/Run.ps1"
if ($baseline.Matches -ne $true -or $baseline.Algorithm -ne 'SHA256') {
    throw 'The three-byte sample should match its baseline.'
}
$other = & "$PSScriptRoot/Run.ps1" -Path "$PSScriptRoot/README.md"
if ($other.Matches -ne $false) { throw 'Different content should fail comparison.' }
$rejected = $false
try { & "$PSScriptRoot/Run.ps1" -Expected 'xyz' }
catch [System.Management.Automation.ParameterBindingException] { $rejected = $true }
if (-not $rejected) { throw 'Malformed reference was accepted.' }
$rejected = $false
try { & "$PSScriptRoot/Run.ps1" -Expected ($baseline.Actual + [char]10) }
catch [System.Management.Automation.ParameterBindingException] { $rejected = $true }
if (!$rejected) { throw 'Trailing newline was accepted.' }
