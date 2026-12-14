"""Small helpers."""


def chunked(items, size):
    """Split items into lists of at most size items."""
    return [items[i:i + size] for i in range(0, len(items), size)]


def clamp(value, low, high):
    """Limit value to the range low..high."""
    return max(low, min(value, high))
