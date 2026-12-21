# XYZ Transport — Release 2026-12-21

## New pages

- `/sale/vouchers` — LR number search (within selected date range, preserves unsaved-change check).
- `/consignee-notes` — separate date-filtered Consignee Note list; New/Edit, Save Only and Save & Print; A4 landscape reprint based on uploaded BOMBAY GOODS TRANSPORT CO. paper sample.
- `/expenses` — date-filtered expense list; New/Edit modal; mandatory date/type/amount/method; optional note. Bank method makes Bank required. Bank records come from existing `banks` table.
- `/expenses/master` — expense type Add and Edit. **No delete UI/route**.

## New tables

`consignee_notes`, `expense_types`, `expenses`.

**IMPORTANT:** Expense records are NOT posted to `bank_transactions`, `cash_transactions`, Cash in Hand or Cash in Bank. `bank_id` is for reference only. Existing vouchers and invoices remain independent of Consignee Notes.

## Deployment

Read the accompanying `BGT_DEPLOYMENT_GUIDE_2026_12_21.txt`. The full project ZIP deliberately excludes `.env` and the separate test database dump. Back up production before updating.

## Known delivery limitation

Syntax and source-level checks completed offline. A live server/database migration and real-printer physical alignment test require the production environment; these have not been performed here.
