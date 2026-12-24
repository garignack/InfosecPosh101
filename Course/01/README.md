# 01 · Which device had the most denials?

Open PowerShell 7.4 or later in this folder. Each row in [events.csv](events.csv) represents one batch of events from a fictional device.

```powershell
Import-Csv ./events.csv | Get-Member
$report = ./Run.ps1
$report
$report | Get-Member
```

Expect **desk-03** with 10 denials followed by **desk-01** with 5. Compare the types of `Count` and `Events`. CSV fields arrive as strings. The [script](Run.ps1) filters by action, groups rows by device, sums each group's counts and emits an integer so sorting uses numeric order. Inside the loop, `$_` refers to the current group.

## Try it

Find the devices with more than five allowed events. Start with `./Run.ps1 -Action Allowed` and pipe the result to `Where-Object`. Predict what would change if you counted rows instead of adding their values.

<details><summary>Check your answer</summary>

```powershell
./Run.ps1 -Action Allowed | Where-Object Events -GT 5
./Test.ps1
```

Only desk-02 qualifies with 20 events. Counting rows gives it just one batch. The tests finish silently on success.
</details>
