# 10 · Windows Event Log analysis

A support analyst asks which accounts failed to sign in repeatedly and what happened next. Use PowerShell 7.4+ from the repository root. The five records in [events.xml](events.xml) are synthetic, shortened Windows Security events. No administrator rights, network access or Windows machine are needed for the exercises.

## Read one record

```powershell
[xml] $log = Get-Content ./Course/10/events.xml -Raw
$log.Events.Event[0].System
$events = ./Course/10/Run.ps1
$events | Format-Table
```

The Security auditing provider records [4625 for a failed logon](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625) and [4624 for a successful logon](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4624). Record 101 is one occurrence of event type 4625. The event ID can repeat.

[Run.ps1](Run.ps1) maps EventID, EventRecordID, Computer and TimeCreated.SystemTime to Id, RecordId, MachineName and TimeCreated. It converts timestamps to DateTimeOffset so comparisons account for UTC offsets. It extracts TargetUserName by name from EventData. Use the objects in $events for analysis and format only the final display.

## 1 · Find repeated failures

Filter for failed logons. Group by machine and target account. Which pair has more than one failure? Repeat the filter starting at 10:03 UTC on January 10, 2026.

<details>
<summary>Solution and expected results</summary>

```powershell
./Course/10/Run.ps1 -Id 4625 |
    Group-Object MachineName, TargetUserName |
    Where-Object Count -gt 1 |
    Format-Table Name, Count

./Course/10/Run.ps1 -Id 4625 -StartTime '2026-01-10T10:03:00Z' |
    Format-Table RecordId, Id, TimeCreated, MachineName, TargetUserName
```

Alex on desk-01 has two failures, records 101 and 103. Only 103 meets the second filter. The start time is inclusive.

</details>

## 2 · Reconstruct a timeline

Return to all five records. Did the same account on the same machine log on successfully after the failures? What would you ask before drawing a conclusion?

<details>
<summary>Solution and expected results</summary>

```powershell
$events | Where-Object {
    $_.MachineName -eq 'desk-01' -and $_.TargetUserName -eq 'alex'
} | Sort-Object TimeCreated | Select-Object TimeCreated, Id, RecordId
```

Failures at 10:01 and 10:03 UTC precede a success at 10:04 UTC (record 104). A mistyped password could explain this sequence. Ask whether Alex recognizes the activity. The records alone cannot identify who entered the credentials.

</details>

## Optional Windows exercise · Read a saved EVTX file

On Windows, use an authorized, saved Security log export. Replace the example path with your own file. Keep real records local. The bundled XML is a different format and cannot be opened as EVTX.

```powershell
$filter = @{
    Path = 'C:\Lab\Security.evtx'
    ProviderName = 'Microsoft-Windows-Security-Auditing'
    Id = 4624, 4625
}
Get-WinEvent -FilterHashtable $filter -Oldest | ForEach-Object {
    [xml] $eventXml = $_.ToXml()
    $target = $eventXml.Event.EventData.Data | Where-Object Name -eq 'TargetUserName'
    [pscustomobject]@{
        RecordId       = $_.RecordId
        Id             = $_.Id
        TimeCreated    = $_.TimeCreated.ToUniversalTime()
        MachineName    = $_.MachineName
        TargetUserName = $target.InnerText
    }
}
```

[Get-WinEvent](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-winevent) reads the file with the provider and ID filters already applied. Add a StartTime key with a DateTime value inside the export's time range to narrow the query. Use Where-Object downstream for conditions on the projected fields. Compare this with the offline script, which loads all five XML records before filtering. Results depend on your export.

Run `./Course/10/Test.ps1` to verify the offline exercises. Success is silent.
