## ADDED Requirements

### Requirement: Publish the wiki after merge

After a pull request that changed `docs/` merges, the maintainer or an agent SHALL run `scripts/publish-wiki.sh` from the default branch. The `propose-changes` repository skill MUST say so beside the archive step, and say what a page's covers line and the trailer `Docs: unchanged (<reason>)` are.

#### Scenario: A pull request that changed a page has merged

- GIVEN a merged pull request that changed a page of `docs/`
- WHEN an agent is asked what is left to do
- THEN it runs `scripts/publish-wiki.sh`, after it archives the change

#### Scenario: A commit changes a covered path but not its page

- GIVEN a commit that changes a path some page covers, and the page needs no change
- WHEN `check-sync.sh` fails for it
- THEN the agent gives the commit the trailer `Docs: unchanged (<reason>)`, or updates the page
