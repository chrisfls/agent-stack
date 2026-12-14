"""Split long lists into pages."""
import math


def page_count(total, page_size):
    """How many pages it takes to show total items."""
    return math.ceil(total / page_size)


def page_items(items, page, page_size):
    """The items on page, counting pages from 1."""
    start = page * page_size
    return items[start:start + page_size]
