# 03 · Check file integrity

From this folder in PowerShell 7.4 or later, compare a file to a known SHA-256 digest.

```powershell
Format-Hex -LiteralPath ./sample.txt
./Run.ps1
./Run.ps1 -Path ./README.md
```

The sample contains the three bytes **61 62 63** in hexadecimal (`abc` with no newline). Expect **Matches = True** for the sample and **False** for this document. [Run.ps1](Run.ps1) compares the file's digest to the sample's baseline by default. Uppercase and lowercase hex digits represent the same values.

## Try it

Create a temporary copy containing a trailing line feed. Predict the comparison result, then run the experiment.

```powershell
$copy = New-TemporaryFile
try {
    Set-Content -LiteralPath $copy.FullName -Value "abc`n" -NoNewline -Encoding utf8NoBOM
    ./Run.ps1 -Path $copy.FullName
} finally {
    Remove-Item -LiteralPath $copy.FullName
}
./Test.ps1
```

The extra byte changes the digest, so the comparison returns **False**. The tests pass silently. A mismatch can reflect an editor adding a newline. A match establishes agreement with the reference, so obtain the reference from a trusted source. For another file, supply both `-Path` and its own `-Expected` digest.
