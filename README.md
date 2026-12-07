# work

## Refrigeration System Check

Field app for the water-cooled refrigeration systems on the well water loop: log readings, set and check the charge, track each system over time, and report across all of them. (The folder keeps its original name, `condenser-water-check`, so existing links and home-screen icons keep working.)

- **Open it:** https://bpittman32.github.io/work/condenser-water-check/ on a phone or PC, then "Add to Home Screen". After the first load it opens without internet. The first time, enter the database passcode (kept in Supabase, not in this repo).
- **Log:** one system's readings (refrigerant side, evaporator side with optional air-side notes and condensate, water side, compressor, valve check). Shows flow, rise, approach, SCT, subcooling, superheat and what to fix.
- **Charge:** pick the system and room air temperature; it gives the EPR setting, checks the hot gas regulator against it, and runs a live charge check (subcooling, TXV superheat, compressor superheat against the quench setting) with a verdict. Each charge step removed or added (lb and oz) is saved as a reading with a running total.
- **Trends:** one system over time against a baseline: net change for every reading and a chart per reading. Without a flow reading, flow is estimated from the water rise.
- **Overview:** every system side by side: totals against the well supply, flow by system, rise vs approach chart, comparison table. Settings (target SCT, good approach, well supply) live here.
- **Settings (gear icon): change log.** Every edit and delete of a saved test, with what changed, and a Restore button that puts a test back as it was before a change.
- **Reports:** full report (summary, water use and savings, action list, findings, per-system details with every reading and result, compressor check, charge work, history, methods), action list, findings by type, compressor check, or system history for any period. **Export PDF** builds a PDF file with the tables and charts; the PDF library is in `vendor/` (jsPDF 2.5.1, jsPDF-AutoTable 3.8.2, MIT) so it works offline.
- **Settings (gear icon): change log.** Every edit and delete of a saved test, with what changed, and a Restore button that puts a test back as it was before a change.
- **Saving:** tests are stored in the Supabase table `condenser_tests` ([`supabase/condenser_tests.sql`](supabase/condenser_tests.sql)). With no signal, changes stay on the device and sync when the connection comes back.

PT data for R-404A, R-407C, R-134a and R-410A was generated with CoolProp 8.1 (bubble and dew, −60 °F to 160 °F in 2 °F steps).
