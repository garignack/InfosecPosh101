# 09 · Capstone incident brief

Prepare a handoff for the next shift. Include an asset only when it has an open high or critical finding and at least two denied connections in the supplied log. Use the synthetic data from [07](../07/) and [08](../08/). No network access is needed.

## Exercise

Run from the repository root. Compare the two inputs by asset name and sketch your expected output before running the last command.

```powershell
./Course/07/Run.ps1 | Format-Table
./Course/08/Run.ps1 | Format-Table
./Course/09/Run.ps1 | ConvertTo-Json -AsArray
```

Write a two-sentence brief naming the owner, observations and one follow-up question. Repeat with `./Course/09/Run.ps1 -MinimumDenials 1`. Explain why app-02 stays absent.

<details>
<summary>Compare with a sample brief</summary>

Platform owns open tickets F04 and F05 on app-01, which recorded three denials ending at 10:05 UTC on January 10, 2026. Did a planned policy change account for those denials?

At one denial, desk-02 joins the report with F03. No denial for app-02 appears in the sample. This leaves its activity outside the sample unknown.

</details>

## How the join works

The script indexes summaries by asset name in a hashtable. It groups tickets before looking up the matching summary so two tickets on app-01 still produce three denials, never six. The shared asset name links records but cannot establish causation. In production you would also verify asset identity and time coverage.

Run `./Course/09/Test.ps1` to verify the join and thresholds. Successful checks return silently.
