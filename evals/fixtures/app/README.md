# invoicing

A small service that keeps orders and invoices, exports them to CSV and uploads
the exports to a storage service.

## Setup

    python -m venv .venv
    . .venv/bin/activate
    pip install -e '.[test]'

## Settings

`src/config.py` reads `config.ini` and teh environment. `APP_TIMEOUT` sets the
upload timeout in seconds.

## Tests

    pytest
