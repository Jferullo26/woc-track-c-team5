-- WOC Track C: access log schema and the queries behind our findings.
-- Columns match the Tableau data source woc_track_c_access.

CREATE TABLE employee (
  employee_id      VARCHAR(10) PRIMARY KEY,
  store            VARCHAR(20),          -- Downtown SLC, Sandy, Park City
  role             VARCHAR(30),          -- sales associate, rental tech, guide, store manager, admin
  employee_status  VARCHAR(10) NOT NULL, -- Active / Inactive
  last_day         DATE
);

CREATE TABLE access_log (
  log_id           INTEGER PRIMARY KEY,
  employee_id      VARCHAR(10) NOT NULL REFERENCES employee(employee_id),
  access_date      DATE NOT NULL,
  access_time      TIME,
  system_accessed  VARCHAR(50) NOT NULL, -- POS, Email, Google Drive - Customer Waivers, ...
  action_taken     VARCHAR(20) NOT NULL, -- View, Edit, Create, Download, Delete
  security_flagged CHAR(3) NOT NULL      -- Yes / No
);

-- 1. Former-employee accounts that are still live
SELECT COUNT(*) FROM employee WHERE employee_status = 'Inactive';

-- 2. Share of events from inactive accounts (finding: 125 of 600)
SELECT e.employee_status, COUNT(*) AS events
FROM access_log a JOIN employee e ON e.employee_id = a.employee_id
GROUP BY e.employee_status;

-- 3. Downloads and deletions by status (finding: all 25 + 4 from inactive)
SELECT e.employee_status, a.action_taken, COUNT(*) AS events
FROM access_log a JOIN employee e ON e.employee_id = a.employee_id
WHERE a.action_taken IN ('Download', 'Delete')
GROUP BY e.employee_status, a.action_taken;

-- 4. Inactive-account events that were never flagged (finding: 119 of 125)
SELECT COUNT(*) FROM access_log a JOIN employee e ON e.employee_id = a.employee_id
WHERE e.employee_status = 'Inactive' AND a.security_flagged = 'No';

-- 5. Accounts to disable first: riskiest inactive accounts
SELECT a.employee_id,
       SUM(CASE WHEN a.action_taken = 'Delete' THEN 5
                WHEN a.action_taken = 'Download' THEN 3 ELSE 1 END)
     + 4 * SUM(CASE WHEN a.system_accessed LIKE '%Waiver%' THEN 1 ELSE 0 END) AS risk_score
FROM access_log a JOIN employee e ON e.employee_id = a.employee_id
WHERE e.employee_status = 'Inactive'
GROUP BY a.employee_id
ORDER BY risk_score DESC;
