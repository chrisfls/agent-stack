"""Parse the due dates that customers write on orders."""
import re
from datetime import date

from dateutil import parser as dateparser

DUE = re.compile(r"due (\d{4})-(\d{2})-(\d{2})")


def parse_due_date(text):
    """Return the due date in text such as "net 30, due 2026-03-01"."""
    match = DUE.search(text)
    return date(int(match.group(1)), int(match.group(2)), int(match.group(3)))


def parse_date(text):
    """Return the date in free text, such as "1 March 2026"."""
    return dateparser.parse(text).date()
