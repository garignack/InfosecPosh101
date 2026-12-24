# 04 · Inventory links offline

Which pages in a site export still use plain HTTP? Open [links.xml](links.xml) and predict the number of distinct web pages. Run these commands from the repository root in PowerShell.

```powershell
$pages = ./Course/04/Run.ps1
$pages | Format-Table
$pages | Where-Object UsesHttp
```

Five anchors yield three pages. Only `http://old.example.test/news` uses HTTP. The script reads a local XML export and makes no requests. A URI object resolves relative paths against a base address. The scheme filter skips email. Keeping the URL through its path drops fragments and queries, so two links to the help page become one. This definition of a page can merge distinct query-driven views.

## Try it

Run `./Course/04/Run.ps1 -BaseUri https://preview.example.test/`. Why are there four pages now? Only the relative help link moves to preview. The absolute help link stays on the portal. Inspect [the solution](Run.ps1) and run `./Course/04/Test.ps1` to check both cases.
