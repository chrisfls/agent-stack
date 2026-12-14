"""Log users in."""
import hashlib
import hmac

from src import cache


def login(conn, email, password):
    """The login endpoint: return a session token, or None."""
    row = conn.execute("SELECT id, password_hash, salt FROM users WHERE email = %s", (email,)).fetchone()
    if row is None:
        return None
    user_id, stored, salt = row
    given = hashlib.pbkdf2_hmac("sha256", password.encode(), salt, 100_000).hex()
    if not hmac.compare_digest(given, stored):
        return None
    return cache.new_session(user_id)
