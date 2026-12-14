import io
from datetime import date

from src.invoice_export import export_invoices


def test_export_invoices():
    out = io.StringIO()
    export_invoices(
        [{"number": "INV-001", "customer": "Acme", "issued_on": date(2026, 1, 5), "due_on": date(2026, 2, 4), "total": "12.50"}],
        out,
    )
    assert out.getvalue().splitlines()[1] == "INV-001,Acme,2026-01-05,2026-02-04,12.50"


# TODO: a range with no invoices
