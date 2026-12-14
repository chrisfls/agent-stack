"""Upload exports to the storage service, with retries."""
import time

import requests

RETRIES = 3
BACKOFF = 0.5


def upload(path, url, timeout, session=requests):
    """Upload the file at path. Retry failed attempts with a growing pause."""
    for attempt in range(RETRIES):
        try:
            with open(path, "rb") as f:
                response = session.post(url, data=f, timeout=timeout)
            response.raise_for_status()
            return response.json()["id"]
        except requests.RequestException:
            if attempt == RETRIES - 1:
                raise
            time.sleep(BACKOFF * 2 ** attempt)
