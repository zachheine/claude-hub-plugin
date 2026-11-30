# One-time migration to the Issues backlog

Run this once per repo whose ideas are scattered across an append-only board, a waiting-on-the-user file, an ideas file, queued briefs, or roadmap item lists. Read it only when migrating; the hub skill links here.

**Mine the curated lists, never the journal.** A journal board can be far larger than any context (superstudio's was about 712 KB, roughly 180,000 to 200,000 tokens, measured 2026-11-29), so a subagent told to "read the board" samples it silently and returns confident counts. The open items already live in the repo's curated lists (a committed handoff board, ROADMAP, WAITING-ON-ZACH, IDEAS, queued brief files), which together are small. Archive the journal unread; chunk it by date section only where no curated list exists.

1. **Inventory.** List the curated sources and their word counts (`wc -w`). Name them in your plan to the user in one line.
2. **Areas.** Draft the area list (five to ten, one of them `area:platform` for cross-cutting work) from the repo's existing roadmap or doc headings. Put it to the user as one question. File nothing until it is approved, then write it into CLAUDE.md under `## Hub areas`.
3. **Draft, with a fresh subagent** (`model: "sonnet"`): transcribe every open item from the curated sources into a draft file in the scratchpad, one row per item: title, area, labels (`follow-up` or none, `needs-zach` where it waits on the user), a body of one to five sentences, **the source file and line it came from, and any PR numbers it mentions**. It does not judge what is done, and it adds no `size:` labels. It returns only rows read, drafted, and dropped per source, and the draft file's path.
4. **Check done-ness by script, not by reading:** for every PR number in the drafts, `gh pr view <n> --json state,mergedAt`; flag rows whose PRs merged.
5. **Data check:** grep the draft file for dollar amounts, account-like numbers, and client names from the repo's data rules. Fix or drop every hit before filing.
6. **Review** the title table and a sample of bodies (not every body; 150 bodies cost the hub 30,000 tokens or more). Drop duplicates and done items.
7. **File one area first**, tell the user it is there to look at, then file the rest. One `gh issue create` per row.
8. **Retire the old lists** in one docs commit: WAITING-ON-ZACH and IDEAS become a pointer to the `needs-zach` and area label queries; roadmap files keep their direction prose and replace item lists with links to label queries (no generated item list: a generated view is a file someone must refresh). Queued brief files that are long stay as docs and the issue links them. Recurring chores stay in `docs/ops/CHORES.md`.
9. **Archive the journal**: rename it `<name>.archive-<date>.md` in the same folder, remove its line from any index (`MEMORY.md`), and write the board snapshot where the repo's `Hub board:` line says.
10. Record the migration on the board in one line: issues filed, areas, archive name.
