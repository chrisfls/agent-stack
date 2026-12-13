"""Text helpers."""
import re
import unicodedata


def slugify(text):
    """Turn a title into a lowercase, hyphenated slug."""
    text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    text = re.sub(r"[^a-zA-Z0-9]+", "-", text).strip("-")
    return text.lower()
