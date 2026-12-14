"""Database access."""
import psycopg


def connect(dsn):
    return psycopg.connect(dsn)


def load_orders(conn, user_id):
    rows = conn.execute("SELECT id, customer, total FROM orders WHERE user_id = %s", (user_id,))
    return [{"id": r[0], "customer": r[1], "total": r[2]} for r in rows]
