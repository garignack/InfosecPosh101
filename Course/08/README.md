# 08 · Summarize connection logs

Six fictional firewall decisions arrived out of order. Determine which assets recorded denied connections and how long those events span. Run from the repository root.

```powershell
Get-Content ./Course/08/events.json -Raw | ConvertFrom-Json | Format-Table
$summary = ./Course/08/Run.ps1
$summary | Format-Table
```

Reading with `-Raw` gives the parser the whole JSON array. Filtering before grouping excludes allowed traffic. Inside each group, sorting UTC timestamps makes index 0 the earliest event and index -1 the latest.

Expect three denials on app-01 from 10:01 to 10:05 UTC and one on desk-02 at 10:04 UTC. desk-01 had only allowed traffic. A denial shows a rule took effect. Its cause is still unknown.

## Exercise

Use `-MinimumDenials 2` to retain repeated denials. Calculate elapsed minutes using the returned dates. Predict what happens if you raise the threshold to four.

<details>
<summary>Check your answer</summary>

```powershell
$row = ./Course/08/Run.ps1 -MinimumDenials 2
($row.LastUtc - $row.FirstUtc).TotalMinutes
@(./Course/08/Run.ps1 -MinimumDenials 4).Count
```

Expect four minutes on app-01 and zero qualifying assets at the higher threshold.

</details>

Run `./Course/08/Test.ps1` to check the results. Continue to the [capstone](../09/).
