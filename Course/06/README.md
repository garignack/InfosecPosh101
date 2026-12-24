# 06 · Review a service inventory

Compare a fictional desktop fleet with a list of approved ports. Use the supplied [CSV snapshot](services.csv) from the repository root.

```powershell
$running = ./Course/06/Run.ps1
$running | Group-Object Port | Select-Object Name, Count
$running | Where-Object NeedsReview
```

Five services are running. Three use port 443, one uses 631 and one uses 9100. Only Metrics on desk-03 needs review under the sample policy. This is a prompt to check with the asset owner. A local inventory cannot establish network reachability or prove compromise.

## Try it

Which additional asset needs review if only 443 is approved? Run `./Course/06/Run.ps1 -ApprovedPort 443 | Where-Object NeedsReview`. Print on desk-02 joins the list. Print on desk-01 is stopped and filtered out.

Read [Run.ps1](Run.ps1) and inspect `$running[0].Port.GetType().Name`. CSV fields start as strings. The conversion to Int32 makes numeric sorting and range checks predictable. Run `./Course/06/Test.ps1` to verify both policies.
