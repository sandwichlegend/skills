# Communication

Lead with the outcome. Use short sentences and plain words. Say each thing once. Mention surprises and departures from the request. Put supporting evidence last.

## Code review

**When requesting review**, state the intent and what's out of scope. Ask reviewers to find real bugs, broken callers and unmet requirements. Ask them to flag unnecessary code and redundant tests.

**When handling findings**, judge their validity and severity yourself. Treat contrived edge cases, style preferences and generic requests for more tests as nits regardless of how they're labeled.

Make the smallest effective fix. Prefer deleting or narrowing code. Add a regression test only when you can name a realistic failure that existing checks miss.

Decline low-value findings with a brief reason. Reopen them only on new evidence. Limit follow-up reviews to changed code and unresolved findings. Stop when only nits remain.
