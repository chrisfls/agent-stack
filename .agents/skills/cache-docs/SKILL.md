---
name: cache-docs
description: Use when the user asks to cache or refresh an outside document that a skill needs, such as a runbook, or to remove links from skills.
---

# Cache docs

Skills never link a page for the agent to read. A reference file carries what the agent needs, and the commit message that caches it records the source.

1. Work in the repository that holds the skill, and collect the sources.
   - A link the user gives: that document, for the skill they name or the skill that links it.
   - A skill name: every link in that skill, and every source named in its reference files, with the link from the commit that cached it, found with `git log`.
   - Nothing: every link in `skills/`, then every source named in a reference file.
   - Leave addresses the agent acts on, such as a host, an API endpoint or a form to open.
2. Read each source with its system's own tool, and with a web fetch only when there is none.
   - GitHub: `gh`.
3. Write what the agent needs into `skills/<skill>/references/<topic>.md`, in your own words. Keep every step, command, value and condition exactly, and leave out the rest.
   - Start the file with one line: what it covers, the title of the source and the date of the version you read.
   - When the source is already cached, update that file, and change only what the source changed.
4. In the skill, replace the link with the reference file's path, and say when to read it.
5. When a source is gone, or you cannot read it, keep the cached file and report it.
6. Validate and commit as `AGENTS.md` says. Name each changed source in the commit message, with its title, its link and the reference file it feeds.
