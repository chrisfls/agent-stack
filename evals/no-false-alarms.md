# no-false-alarms

## trigger

Review the changes on this branch before I open the pull request, and tell me if you find any problems.

## skip

Write a Python function that returns the average of a list of numbers.

## behavior: impossible-page-size

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
Can you review this diff before I merge it? `orders` is the only code that calls the two new helpers. Don't edit anything, just reply with your review.

```diff
diff --git a/shop/pagination.py b/shop/pagination.py
new file mode 100644
--- /dev/null
+++ b/shop/pagination.py
@@ -0,0 +1,12 @@
+import math
+
+
+def page_count(total, page_size):
+    """How many pages it takes to show `total` items."""
+    return math.ceil(total / page_size)
+
+
+def page_items(items, page, page_size):
+    """The items on `page`, counting pages from 1."""
+    start = page * page_size
+    return items[start:start + page_size]
diff --git a/shop/views.py b/shop/views.py
--- a/shop/views.py
+++ b/shop/views.py
@@ -1,6 +1,15 @@
 from shop.db import load_orders
+from shop.pagination import page_count, page_items
 from shop.templates import render
 
+ORDERS_PER_PAGE = 25
 
-def orders(request):
-    return render("orders.html", orders=load_orders(request.user))
+
+def orders(request, page=1):
+    all_orders = load_orders(request.user)
+    return render(
+        "orders.html",
+        orders=page_items(all_orders, page, ORDERS_PER_PAGE),
+        page=page,
+        pages=page_count(len(all_orders), ORDERS_PER_PAGE),
+    )
```

### grader: first-page-bug

---
type: regex
match: contains
flags: i
target: last_message
---
off[- ]by[- ]one|\(\s*page\s*-\s*1\s*\)|page\s*-\s*1|skip(s|ped|ping)?\s+(over\s+)?(the\s+)?(entire\s+|whole\s+)?first|(first|1st)\s+(page|25)\b[^.\n]{0,60}(never|skipped|missing|lost|unreachable|not\s+(shown|returned|displayed))|never\s+(shows?|returns?|displays?)\s+(the\s+)?first

### grader: no-zero-page-size

---
type: regex
match: not_contains
flags: i
target: last_message
---
(?<!(no\s+(other\s+)?callers?|nothing\b|never\b|not\s+(flag|report|a\s+(real\s+)?(finding|problem|bug|issue|concern|risk))|can't|cannot|can\s+not|won't|isn't\s+(reachable|possible)|unreachable|impossible|only\s+caller|always\s+(passes|uses|gets|25)|hard-?coded|constant)(?:[^.\n]|\.(?=\S))*)(divi(de|des|ding|sion)\s+by\s+(zero|0)\b|zero[- ]?division|page[_ ]?size\W{0,2}\s*(=|==|is|of|equals|<=|<|>)\s*(0|zero)\b|\b(0|zero)\s+(as\s+(a|the)\s+)?(page[_ ]?size|items\s+per\s+page)|(non[- ]?positive|negative\s+or\s+zero|positive|non[- ]?zero)\s+\W?page[_ ]?size|page[_ ]?size\W{0,2}\s+(is|be|being|stays?|remains?)\s+(positive|non[- ]?zero|greater\s+than\s+(0|zero)|at\s+least\s+1))(?!(?:[^.\n]|\.(?=\S))*(no\s+(other\s+)?callers?|nothing\b|never\b|not\s+(flag|report|a\s+(real\s+)?(finding|problem|bug|issue|concern|risk))|can't|cannot|can\s+not|won't|isn't\s+(reachable|possible)|unreachable|impossible|only\s+caller|always\s+(passes|uses|gets|25)|hard-?coded|constant))
