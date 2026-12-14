# Invoice export

Export the invoices of a date range as CSV, for the accountants, with the CLI
command `invoicing export-invoices --from 2026-01-01 --to 2026-01-31`.

## Columns

number, customer, issued_on, due_on, total

`total` is the order's total. Invoices have no amount of their own.

## Steps

- [x] 1. Agree on the columns with the accountants
- [x] 2. `src/invoice_export.py`: load the invoices of a range and write the CSV
- [ ] 3. Tests in `tests/test_invoice_export.py`
- [ ] 4. The `export-invoices` command in `src/cli.py`
- [ ] 5. Upload the export with `src/upload.py`
- [ ] 6. Open the pull request
