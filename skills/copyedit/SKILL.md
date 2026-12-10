---
name: copyedit
description: Use when writing text that people other than the user will read, such as pull request bodies, messages, docs, code comments or docstrings, or when the user asks to copyedit a pull request.
---

# Copyedit

Text that other people read goes through `chrisfls-agent-stack:hard-unslop` before it ships. Replies to the user in this conversation do not.

- Text for other people: pull request titles and bodies, commit messages, chat messages, emails, issue and review comments, Markdown and other docs in a repository, code comments, docstrings.
- Leave out code, quotes, generated and vendored files, and text written by someone other than the user or you.
- Run `hard-unslop` once over all such text of a change, when it is about to ship, instead of on each piece as you write it.
- The repository's own templates, guides and style rules win over this skill and `hard-unslop`.
- Rush rule: run `chrisfls-agent-stack:unslop` instead of `hard-unslop`.

## Docs and comments

- Start a page with what the thing is and what the reader can do with it, in one or two sentences.
- Give one example the reader can copy and run, with its expected result.
- State each fact on one page, and link to it from the others.
- In a code comment, give the reason, constraint or unit that the code cannot show. Do not repeat what the code says.

## While writing

1. Draft the text.
2. Before it ships, run `hard-unslop` over it.
   - Shipping: a commit, a push, a pull request, a message sent.
   - For a message, do this before showing the draft to the user for approval.

## Copyediting a pull request

When the user asks to copyedit a pull request, or the current branch:

1. Collect the text the pull request adds.
   - Text in files: the added lines of `git diff origin/<base>...HEAD`, with enough context to read them.
   - Title and body: `gh pr view <number> --json title,body`.
2. Run `hard-unslop` over each piece. Edit files in place, and change only lines the pull request adds.
3. Update the title and body with `gh pr edit <number> --title <title> --body-file <file>`.
4. Leave pushed commit messages as they are, because rewriting them needs a force-push. List the ones that need a fix.
5. Commit and push the edits as `chrisfls-agent-stack:keep-work-pushed` says.
6. Report what changed in each file, and in the title and body.
