# WOC implementation roadmap: automated offboarding and role-based access

Track C, Team 5. Goal: no former employee can reach WOC systems after their last shift, before next peak season.

| Phase | Actions | Owner | Success metric |
|---|---|---|---|
| **First 30 days** | Audit every account in POS, email, Google Drive, rental tracker, payroll. Disable all 101 former-employee accounts. Turn on version history and restrict delete rights on the customer waiver folder. Start a business password manager for shared logins. | IT lead + store managers | 101 live ex-staff accounts to 0. Waiver folder protected. |
| **60 to 90 days** | Deploy Microsoft Entra ID P1 with SSO for core apps. Define 5 roles (sales associate, rental tech, guide, store manager, admin). Connect HR end date to auto-disable. Alert on any sign-in by a disabled account. Pilot at the highest-turnover store first. | IT lead + implementation partner | 100% of departures disabled within 24 hours. Every inactive-account login alerted (vs 6 of 125 today). |
| **6 to 12 months** | Monthly AI-drafted access review, approved by managers. Quarterly audit. Extend to vendor accounts and shared social logins. Run a tabletop exercise for an account-misuse incident. | Ops manager | 0 audit findings. Review under 30 minutes per store per month. |

## Change management
Store managers lose informal control and may resist a new step. We train each store in one 30-minute session, make the end-date step part of the existing payroll closeout, and give managers the monthly report so the process saves them time instead of adding work.

## Budget (estimate)
About $8,600 a year for Entra ID P1 at ~120 peak users ($6/user/month), or $0 extra if WOC moves to Microsoft 365 Business Premium. Password manager for managers only: under $1,000 a year. See WOC_IAM_Platform_Evaluation.xlsx.
