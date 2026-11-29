# Prompt log: WOC Offboarding Guard prototype

Built with AI-assisted coding (Claude) on Nov 29, 2026. Single HTML file, no install: open `index.html` in a browser.

## What it does
- Reads the WOC access log (same columns as our Tableau source `woc_track_c_access`: Log_ID, Employee_ID, Employee_Status, Access_Date, System_Accessed, Action_Taken, Security_Flagged). Save the Excel sheet as CSV and use **Load access log**.
- Ships with built-in **sample data** shaped like the real log (600 events, 125 from inactive accounts, 25 downloads + 4 deletions, 6 flagged). The sample is synthetic, not WOC's real records.
- Ranks inactive accounts by risk, opens a per-person offboarding checklist, keeps an audit trail of each confirmed step, and exports a disable list as CSV.
- Supports future-state steps 3 and 4 of our process map (manager confirms checklist; audit log and review).

## Prompts and iterations
| # | Prompt (summary) | Result | What we changed |
|---|---|---|---|
| 1 | "Build a single-file HTML tool for WOC that loads our access log and lists former employees who still have activity, with an offboarding checklist." | Working page with a table and checklist. | Needed real column names. |
| 2 | "Use the exact columns from our Tableau data source (Employee_Status, Action_Taken, System_Accessed, Security_Flagged)." | Parser matched our log. | Added built-in sample data so the demo works without the Excel file. |
| 3 | "Rank accounts by risk: deletions and waiver-folder access matter most." | Score = 5/delete, 3/download, 4/waiver touch, 1/other. High at 10+, Medium at 4+. | Weights are our judgment; tune with real data. |
| 4 | "The tool must never disable accounts on its own; a manager confirms each step and it is logged." | Checkboxes + timestamped audit log. | Matches our AI human-oversight rule. |
| 5 | Review of screenshot | KPI said "inactive accounts still active" but sample count (22) didn't match the 101 in our memo. | Relabeled to "inactive accounts with recent activity". |

## Limitations
- CSV parser is simple (no commas inside fields).
- Checklist state lives only in the open browser tab.
- A real rollout would use the identity platform's own lifecycle workflows; this prototype shows the logic and the manager experience.
