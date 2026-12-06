# work

## Condenser Water Check

Field app for checking water use on the water-cooled (water barrel) condensers on the well water loop. Log head pressure, water in/out, flow, amps and the other readings per unit; it works out rise, approach, SCT, subcooling, superheat and valve headroom, says whether the compressor can be ruled out, and flags what to fix.

- **App:** [`condenser-water-check/index.html`](condenser-water-check/index.html). Open it on a phone at https://bpittman32.github.io/work/condenser-water-check/ and use "Add to Home Screen". After the first load it opens without internet.
- **Saving:** tests are stored in the Supabase table `condenser_tests` and load on any phone or PC that opens the page. The first time, enter the database passcode (kept in Supabase, not in this repo). With no signal, tests are kept on the device and sync when the connection comes back.
- **Trends:** pick a system to see every reading by date, the net change from its baseline (first reading, or one you choose), and a chart per reading. On visits without a flow reading, flow is estimated from the water rise.
- **Charging:** pick the refrigerant and the room air inlet temperature; it gives the EPR pressure to set and the coil temperature it means, plus the settings for a coil 5 °F colder or warmer. Charge check: subcooling, TXV superheat and compressor superheat judged for the room condition, with an overcharged / undercharged / restriction / TXV verdict. Charge log: each step removed or added (lb and oz) saved as a reading with a running total.
- **Reports:** the Reports tab builds a full report, an action list (what to fix first), findings by type, a compressor check, or unit history (before and after), for any period. Copy it as text for email, or print / save it as a PDF.
- **Supabase table:** [`supabase/condenser_tests.sql`](supabase/condenser_tests.sql).

PT data for R-404A, R-407C, R-134a and R-410A was generated with CoolProp 8.1 (bubble and dew, −60 °F to 160 °F in 2 °F steps).
