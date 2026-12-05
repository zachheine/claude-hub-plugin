---
name: archive-check
description: Decide whether THIS session can be archived — is its work complete, committed, merged, and documented, and are its follow-ups filed — then archive it if so. Use when the user says "archive check", "can we archive?", "is everything here documented and complete?", "was this well documented", or runs /archive-check in an old session. Pass "check only" to report without archiving.
---

# Archive check

You are checking the session you are running in. Its conversation holds what only it knows (decisions, gotchas, promises); the repo holds the ground truth. Check both, cheaply, and end with one verdict.

**Cost rules.** This usually runs in an old, long session whose prompt cache has expired, so every turn re-reads the whole conversation. Do it in as few turns as possible: batch the commands below into one or two calls, never read whole files (grep, `tail`, `wc`), and reply once at the end. Do not re-explain the session's work.

## 1. Ground truth (one batch of commands)

Run from the session's working directory:

- `git status --porcelain` (uncommitted or untracked work)
- `git rev-parse --abbrev-ref HEAD`, and `git log --oneline origin/<default>..HEAD` (commits not on the default branch)
- `gh pr list --head <branch> --state all --json number,state,mergedAt,title` (PR state)
- if a PR merged: `git merge-base --is-ancestor HEAD <PR head oid>` or against `origin/<default>` (nothing left over after the merge)
- `gh issue list --search "<a key phrase from this session's task>" --state all --limit 5 --json number,title,state` only if follow-ups are in question

A session with no repo (research, a draft, a question) skips to step 2.

## 2. What only this session knows

From the conversation, list briefly to yourself (not in the reply):
- decisions and their reasons; gotchas found;
- follow-ups, open questions, promised next steps;
- anything done outside the repo (data applied, env vars, accounts, settings, scheduled tasks).

For each, check it landed somewhere durable: the repo's docs or CLAUDE.md, the merged PR body or a comment on it, or a GitHub issue. Grep for a distinctive phrase rather than reading docs.

**Fix what is cheap, now:**
- A follow-up with no issue: file it (`gh issue create`, the repo's labels and data rules; in a hub-and-spoke repo label it `follow-up` plus its one `area:`).
- A documentation gap and the PR already merged: file it as a `follow-up` issue, or comment the missing facts on the merged PR. Do not open a docs PR.
- A documentation gap and the work is not merged: say so; don't start new work.

## 2b. The user's own thinking (when they took part)

If the user typed more than a couple of messages here beyond the opening brief (or the prompt says "deep"), their product thinking is the most valuable thing in this session and the easiest to lose: preferences, rejected options, why one approach beat another, what they said the product is for. Code and PR bodies rarely carry it.

List each such point in one or two sentences, close to the user's words, and check it is captured (grep the repo's docs, CLAUDE.md, the PR body and comments). For each that is not:
- the repo has a live hub (a session titled `Hub - <repo>`): send the hub the list in one message, "Product decisions from <this session's title>, not yet in the docs: …", and let it land them in its next docs PR;
- no hub, PR merged: comment them on the merged PR under "Product decisions";
- no PR at all: commit them to the repo's decision or scoping doc (or `docs/decisions.md`) on the default branch only if that is how the repo already works; otherwise put them in the reply and say where they should go.

Standing preferences that apply beyond this repo go in the reply, flagged "for your global CLAUDE.md", for the user to decide.

## 3. Verdict

**Never archive** when any of these hold; report it instead:
- uncommitted changes or untracked work files (scratch and build output excepted);
- commits not reachable from the default branch or from a merged PR's head;
- an open PR, or work that was never put in a PR and isn't trivially disposable;
- this session is a hub (title starts "Hub -") with any linked spoke not yet retired (session-management list tool, `linked: true`): archiving a session archives its finished side sessions;
- the user said "check only".

Reply in at most seven lines (plus any product points listed for the user):

```
Archive check: <READY | NOT READY>
Work: <merged in #n as <sha> | no repo work | open PR #n | uncommitted …>
Docs: <covered | gaps filed as #n, #m | gap: …>
Your thinking: <captured | n points sent to the hub | commented on #n | n points listed below | not applicable>
Follow-ups: <#n, #m filed now | already filed: … | none>
<if NOT READY: the one thing needed, and who does it>
```

If READY and not "check only": archive this session with the session-management archive tool on `"self"`, right after the reply. Do not ask the user first; asking was the point of running this skill.

## Model

Switching the session to Sonnet before running this is a good default: the first turn re-reads the whole conversation either way (an idle session's cache has expired), and Sonnet reads it for a fraction of the price. Keep the larger model only for a session whose work was subtle enough that judging "complete" needs it.
