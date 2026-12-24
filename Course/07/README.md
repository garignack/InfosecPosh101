# 07 · Prioritize findings

Your team has time to review only high and critical items. Build a queue from six synthetic tickets. Run these commands from the repository root.

```powershell
Import-Csv ./Course/07/findings.csv | Format-Table
$queue = ./Course/07/Run.ps1
$queue | Format-Table
$queue | Group-Object Owner | Select-Object Name, Count
```

Expect F04 first, then F03, F05 and F06. Platform owns three and Support owns one. F02 is critical but closed. The script maps text labels to numbers in a hashtable so priority follows severity. Sorting by finding ID breaks ties consistently.

## Exercise

Predict the queue if Medium becomes eligible. Run `./Course/07/Run.ps1 -MinimumSeverity Medium` and check which team gains a ticket. Then filter the default queue for Platform and select just the asset names, without duplicates.

<details>
<summary>Check your answer</summary>

Support gains F01. The following gives app-01 and app-02.

```powershell
$queue | Where-Object Owner -eq Platform | Select-Object -ExpandProperty Asset -Unique
```

</details>

Run `./Course/07/Test.ps1` to verify the three thresholds. Continue to [connection logs](../08/).
