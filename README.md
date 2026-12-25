# InfosecPosh101

Learn PowerShell by investigating synthetic security events. Start with a CSV, then combine two reports into an incident brief. All ten core exercises run offline with PowerShell 7.4 or newer. No extra modules or administrator rights are needed.

## First five minutes

Open pwsh in the repository root. Predict which device had the most denied events.

```powershell
Get-Content ./Course/01/events.csv
$report = ./Course/01/Run.ps1
$report | Format-Table
$report | Where-Object Events -gt 5
```

Only desk-03 clears the threshold with 10 events. Each row represents a batch. Counting rows answers a different question. Try changing the action with `./Course/01/Run.ps1 -Action Allowed`.

## Learning path

Read the linked instructions, try the exercise, inspect Run.ps1 and run Test.ps1. Examples in 01–03 start inside the lesson folder. For 04–10 return to the repository root.

| Lesson | Question | PowerShell practice |
| --- | --- | --- |
| [01 · Pipelines](Course/01/) | Which device had the most denials? | Group and sum CSV records |
| [02 · Text](Course/02/) | Can accented text survive a round trip? | Convert UTF-8 bytes and Base64 |
| [03 · Integrity](Course/03/) | Did the sample change? | Compare SHA-256 values |
| [04 · Links](Course/04/) | Which links lead to distinct pages? | Resolve URIs in a local XML export |
| [05 · Redaction](Course/05/) | Which fields can we share? | Project JSON records |
| [06 · Inventory](Course/06/) | Which running service needs review? | Filter a CSV against approved ports |
| [07 · Triage](Course/07/) | Which findings should we investigate first? | Filter and sort tickets |
| [08 · Logs](Course/08/) | Where did denials occur? | Summarize records by asset |
| [09 · Incident brief](Course/09/) | Which assets have both findings and denials? | Join reports without double counting |
| [10 · Windows event logs](Course/10/) | Which logon events warrant a closer look? | Filter synthetic events and query saved Windows logs with `Get-WinEvent` |

Run `./Test-Course.ps1` from the root. Expect ten PASS lines. For a single lesson run e.g. `./Course/05/Test.ps1`. Individual tests can succeed silently.

## Build a lesson with agents

Follow [the team workshop](TEAM.md) to design a role, write a skill and rehearse issue handoffs. The course itself runs independently of Codex and GitHub.

## Historical material

The project began as a Hack3rcon 5 lab disk in 2014. [Archive](Archive/) preserves the original README, Labs, Modules and GrabBag. Old paths now start with Archive/. The historical scripts, third-party binaries and network tools are unmaintained and excluded from the course and tests. Treat them as reference material. The current course teaches defensive analysis using saved examples.

[License](LICENSE)
