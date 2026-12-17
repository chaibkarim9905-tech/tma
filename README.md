# TMA, small-business bookkeeping

TMA is a demo bookkeeping app for a fictional UK marketing agency (T-Marketing Agency): banking, sales invoices, supplier bills, journals, chart of accounts, trial balance, general ledger, profit and loss, balance sheet, aged debtors and creditors, and the nine-box UK VAT return.

**Live demo:** https://chaibkarim9905-tech.github.io/tma/

## Automation
Supplier and sales invoices dropped as PDFs in Google Drive are read by a Make scenario (Gemini AI), sent to a Supabase inbox, and picked up by TMA every 30 seconds. TMA checks duplicates and totals before posting the double entry.

- `config.js`: Supabase project URL and publishable key (read only).
- `supabase/supabase_setup.sql`: the inbox table and its access rules.

All data is fictional.
