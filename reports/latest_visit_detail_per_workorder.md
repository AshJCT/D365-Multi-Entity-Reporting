# Latest Visit per Work Order (D365 Reporting)
## Background
I worked with a multinational vending company to build a range of SQL reports as required following their move to Dynamics 365. Over 500 engineers complete more than 30,000 jobs a year.
## The problem
A single work order can have several visits (for example, a return trip for parts). The business only wanted to see the latest values for each work order, but a simple join returned one row per visit, which duplicated work orders and inflated counts.
## My approach
- Used `ROW_NUMBER()` partitioned by work order
- Ordered by actual start time, then actual end time, newest first
- Kept only rank 1 in the outer query
- Wrapped it in a CTE so the logic is easy to read and reuse
## Design decisions
- Filtered out visits with no actual start time, as they haven't happened yet
- Filtered on cause being populated. This returns the latestcause and fault per visit, which is what the business needed for recall analysis 
  
- Chose `ROW_NUMBER()` over `RANK()` so ties on timestamps still return exactly one row
  
## Result
Reports now show one row per work order, cutting the noise of older visits, as required by the business.
  
## Skills
SQL, window functions, CTEs, data modelling, Dynamics 365, stakeholder requirements
  
## Code
See `latest_visit_per_workorder.sql`
