"""Export orders to CSV."""
import csv

COLUMNS = ["id", "customer", "total"]


def export_orders(orders, out):
    """Write orders, a list of dicts, to the open file out."""
    writer = csv.DictWriter(out, fieldnames=COLUMNS)
    writer.writeheader()
    for order in orders:
        writer.writerow({column: order[column] for column in COLUMNS})
