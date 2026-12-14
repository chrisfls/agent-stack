import io

from src.csv_export import export_orders


def test_export_orders():
    out = io.StringIO()
    export_orders([{"id": 1, "customer": "Acme", "total": "12.50"}], out)
    assert out.getvalue().splitlines() == ["id,customer,total", "1,Acme,12.50"]
