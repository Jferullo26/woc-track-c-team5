# WOC Cyber & Risk: Closing the Door Behind Seasonal Staff

**KPMG-Sponsored IS Consulting Challenge · IS 3060-004, University of Utah, Fall 2026**
**Team 5:** Jake Ferullo, Dylan Cornell (Solution & Design lead), Talon Gold, Andrew Maes, Brady Charp
**Track C: Cyber and Risk.** How should WOC reduce cybersecurity, privacy, AI, and vendor risks while continuing to modernize?

## Problem statement
Wasatch Outfitters Collective (WOC) relies on seasonal employees, but offboarding is informal. Former staff keep working credentials to WOC systems and customer data. In WOC's access log for May and June (600 events):

- **101** former-employee accounts are still live
- **125** access events came from inactive accounts
- **All 25 downloads and all 4 deletions** were made by inactive accounts, including 15 downloads and 2 deletions in the signed customer waiver folder
- Only **6 of those 125** events were ever flagged

## Recommendation
Adopt a cloud identity platform (Microsoft Entra ID P1) with **automated offboarding** tied to the employee's last day and **role-based access** for five standard roles, with alerts on any inactive-account login and a monthly human-approved access review. Start with a 30-day cleanup of all 101 accounts.

## Repository map
| Folder | Artifact | What it shows |
|---|---|---|
| `milestone-01-proposal/` | Team 5 proposal (PDF) | Track selection, problem statement, team roles |
| `milestone-02-tableau-dashboard/` | `Part2_WOC_Dashboard.twb`, consulting memo | Tableau dashboard of the WOC access log (access over time, actions by employee status, events by system) and the memo explaining the decision it supports. Requires `woc_track_c_access.xlsx` to open. |
| `milestone-04-database/` | `woc_access_log_schema.sql` | Database schema for employees and access events, plus the SQL behind each finding |
| `milestone-05-platform-evaluation/` | `WOC_IAM_Platform_Evaluation.xlsx` | Weighted comparison of Entra ID, Okta and JumpCloud on cost, fit, scalability and risk. Entra ID scores 4.45 of 5 |
| `milestone-07-process-map/` | `process_map.png` | Current-state offboarding with five bottlenecks, and the future state that fixes each |
| `milestone-08-ai-test/` | `AI_Interaction_Test.docx`, `AI_Proof_of_Concept_Test.docx` | Our AI interaction test: an AI assistant built and tested in four scenarios (Charles Schwab case). Key failure: it said no disclosure was needed when one was required; we added a rule and the retest passed. In a hallucination test it marked a missing figure [VERIFY] instead of inventing one. These lessons set WOC's rule that AI recommends and a human approves. The image-model test is supporting evidence (wrong answers at 96 to 98% confidence) |
| `milestone-09-risk-register/` | `WOC_Risk_Register.xlsx` | Eight risks scored by likelihood x impact, with controls sized for WOC's budget, owners and evidence |
| `milestone-10-prototype/` | `index.html`, `PROMPT_LOG.md`, `screenshot.png` | Vibe-coded "WOC Offboarding Guard": loads the access log, ranks former-employee accounts by risk, and walks a manager through a logged offboarding checklist. Open `index.html` in any browser. [Watch the 60-second demo video](https://drive.google.com/file/d/1vq6BNw1Vsr54eIh-qWLMrcV0EtJx2Att/view?usp=sharing) |
| `milestone-12-implementation-plan/` | `WOC_Implementation_Roadmap.md` | 30-day, 60 to 90 day and 6 to 12 month plan with owners, metrics, change management and budget |
| `final-presentation/` | Executive deck (.pptx) | The final recommendation, with each slide sourced from the folders above |

## A note on this repository's history
Several artifacts (the SQL schema, platform evaluation, process map, risk register, prototype and roadmap) were built or rebuilt and committed during the final week of the project. Commit dates in this repository are the real dates the files were added.
