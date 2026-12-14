"""An in-memory cache of sessions."""
import secrets
import time

SESSION_SECONDS = 3600
_sessions = {}


def new_session(user_id):
    token = secrets.token_hex(16)
    _sessions[token] = (user_id, time.time() + SESSION_SECONDS)
    return token


def user_for(token):
    user_id, expires = _sessions.get(token, (None, 0))
    return user_id if expires > time.time() else None
