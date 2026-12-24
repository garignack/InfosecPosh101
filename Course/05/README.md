# 05 · Redact an audit export

A teammate needs to count denied actions. Open the synthetic [events](events.json). Which fields would reveal more than necessary?

```powershell
$report = ./Course/05/Run.ps1
$report | ConvertTo-Json
$report | Group-Object Outcome | Select-Object Name, Count
```

Expect three rows with only EventId, Action and Outcome. Two actions were allowed and one was denied. [Run.ps1](Run.ps1) validates the selected values and builds fresh objects. This drops email addresses, nested tokens, free text and future unknown fields. Formatting a table alone would leave hidden properties accessible to the next command.

## Try it

Create a summary that drops even the event IDs. Pipe the report through `Group-Object Action, Outcome` and select Name and Count. Expect three groups of one. An ID could still be linked to a person through another record, so choose the least detail your recipient needs. Run `./Course/05/Test.ps1` to verify the original export schema and values.
