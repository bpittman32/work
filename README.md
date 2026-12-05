# work

## Condenser Water Check

Field app for checking water use on the water-cooled (water barrel) condensers on the well water loop. Log head pressure, water in/out, flow, amps and the other readings per unit; it works out rise, approach, SCT, subcooling, superheat and valve headroom, says whether the compressor can be ruled out, and flags what to fix.

- **App:** [`condenser-water-check/index.html`](condenser-water-check/index.html). Open it on a phone at https://bpittman32.github.io/work/condenser-water-check/ and use "Add to Home Screen". After the first load it opens without internet.
- **Saving:** this copy keeps tests on the phone it's used on. Use **Copy as CSV** on the Overview tab to get them out. The copy that runs inside Claude also syncs to its own database and to Supabase.
- **Supabase table:** [`supabase/condenser_tests.sql`](supabase/condenser_tests.sql).

PT data for R-404A and R-407C was generated with CoolProp 8.1 (bubble and dew, −40 °F to 150 °F in 2 °F steps).
