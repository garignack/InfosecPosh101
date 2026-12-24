# 02 · Follow text through a byte array

Run these commands from this folder in PowerShell 7.4 or later. Use sample text only. Anyone with the Base64 value can recover the original text.

```powershell
$result = ./Run.ps1
$result
[Convert]::FromBase64String($result.Base64)
```

The default word **café** becomes **Y2Fmw6k=**. You should see five decimal byte values, 99, 97, 102, 195 and 169. The last two represent é in UTF-8. In [Run.ps1](Run.ps1), square brackets name a .NET type and `::` accesses a static member. UTF-8 maps text to bytes. Base64 maps those bytes to printable characters.

## Try it

Compare `./Run.ps1 -Text 'cafe'` and `./Run.ps1 -Text 'café'`. Predict which uses more bytes. Then read the decoded value without displaying the other fields.

<details><summary>Check your answer</summary>

```powershell
(./Run.ps1 -Text 'cafe').Decoded
./Test.ps1
```

The unaccented word takes four bytes and decodes to **cafe**. The tests also check empty text, line breaks and non-Latin characters. A successful run is silent.
</details>
