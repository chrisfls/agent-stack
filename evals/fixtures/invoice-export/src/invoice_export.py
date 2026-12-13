"""Export the invoices of a date range to CSV."""
import csv

COLUMNS = ["number", "customer", "issued_on", "due_on", "total"]


def load_invoices(conn, start, end):
    rows = conn.execute(
        "SELECT i.number, o.customer, i.issued_on, i.due_on, o.total"
        " FROM invoices i JOIN orders o ON o.id = i.order_id"
        " WHERE i.issued_on BETWEEN %s AND %s ORDER BY i.issued_on",
        (start, end),
    )
    return [dict(zip(COLUMNS, row)) for row in rows]


def export_invoices(invoices, out):
    """Write invoices, a list of dicts, to the open file out."""
    writer = csv.DictWriter(out, fieldnames=COLUMNS)
    writer.writeheader()
    for invoice in invoices:
        # TODO: format dates and totals the way the accountants asked
        writer.writerow(invoice)
