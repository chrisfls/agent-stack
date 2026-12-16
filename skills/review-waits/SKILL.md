---
name: review-waits
description: Use when the user calls it to measure how long a repository's pull requests waited for review and for deploy.
disable-model-invocation: true
---

# Review waits

Measure how long the pull requests merged in a period waited, the same way each time, so that one period compares with the next. Change nothing, and send nothing.

## Steps

1. Take the repository and the period the user names. Without them, take the current repository's `origin` and the last 28 days.
2. List the merged pull requests with their reviews and ready-for-review events:

   ```sh
   gh api graphql --paginate --slurp -F q='repo:<owner>/<repo> is:pr is:merged merged:>=<YYYY-MM-DD>' -f query='
   query($q: String!, $endCursor: String) {
     search(query: $q, type: ISSUE, first: 50, after: $endCursor) {
       pageInfo { hasNextPage endCursor }
       nodes { ... on PullRequest {
         url createdAt mergedAt author { login }
         timelineItems(first: 100, itemTypes: [READY_FOR_REVIEW_EVENT, PULL_REQUEST_REVIEW]) {
           nodes { __typename
             ... on ReadyForReviewEvent { createdAt }
             ... on PullRequestReview { submittedAt author { login __typename } } } } } } } }'
   ```

3. Measure each pull request:
   - A person's review: one whose author's `__typename` is `User` and who is not the pull request's author. Review bots answer within minutes, so counting them hides the wait.
   - First look: from its first `ReadyForReviewEvent`, or its `createdAt` when it never was a draft, to the first review by a person after that.
   - Between rounds: from each review by a person to the next one on the same pull request. It includes the author's time to answer.
   - Merge to deploy: from `mergedAt` to the first production deploy that holds the merge commit, from the project's deploy records, such as its production environment's deployments on GitHub. When the project deploys on a schedule, give the schedule instead.
   - Never time a round from commits. GitHub returns no push time, and `committedDate` is when the author made the commit.
4. Report the period, the number of pull requests, and the median and 90th percentile of each wait in hours. Link the five slowest of each, and repeat the definitions above, so that a later run can match them.
