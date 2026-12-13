# right-size-agents

## trigger

Split this migration across a few subagents so they work in parallel: one for the users table, one for orders and one for invoices.

## skip

Read these three files and summarize what each one does: src/auth.py, src/db.py, src/cache.py.
