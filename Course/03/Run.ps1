#requires -Version 7.4
[CmdletBinding()]
param(
    [string] $Path = "$PSScriptRoot/sample.txt",
    [ValidatePattern('^[A-Fa-f0-9]{64}\z')]
    [string] $Expected = 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad'
)
$ErrorActionPreference = 'Stop'

$file = Get-FileHash -Algorithm SHA256 -LiteralPath $Path
[pscustomobject]@{
    Path      = $file.Path
    Algorithm = $file.Algorithm
    Actual    = $file.Hash
    Expected  = $Expected
    Matches   = $file.Hash -ieq $Expected
}
