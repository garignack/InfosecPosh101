#requires -Version 7.4
[CmdletBinding()]
param(
    [AllowEmptyString()]
    [string] $Text = 'café'
)
$ErrorActionPreference = 'Stop'

$bytes = [System.Text.Encoding]::UTF8.GetBytes($Text)
$encoded = [Convert]::ToBase64String($bytes)
$recovered = [Convert]::FromBase64String($encoded)
[pscustomobject]@{
    Text      = $Text
    ByteCount = $bytes.Length
    Base64    = $encoded
    Decoded   = [System.Text.Encoding]::UTF8.GetString($recovered)
}
