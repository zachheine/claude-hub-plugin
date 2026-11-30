# Recurring chores

The things that keep this repo healthy but that no merge triggers. The hub owns this file; spokes do not edit it. Copy it to `docs/ops/CHORES.md` and fill it in.

**How it is acted on:**
- **The hub** reads it at pickup and after every merge train, does whatever is due that it can do itself, and updates "Last done".
- **The daily hours report** (a scheduled task) lists anything overdue, so it reaches the user once a day without a separate prompt.
- Items marked with the user's name need them (a password, a phone, a dashboard); the hub only reminds.

**Rules:**
- A chore that something automated already does is listed only to have its result looked at, not redone.
- A chore that turns out to be one-time work becomes an issue instead.
- Dates are absolute (YYYY-MM-DD). Write no secrets, client names or amounts here.

Overdue means: today is later than "Last done" plus the section's cadence (Weekly 7 days, Monthly 31, Yearly 365), or "Last done" is "never". The "After every merge train" section is not a calendar chore and is never reported as overdue.

## After every merge train (hub)

| Chore | How | Last done |
|---|---|---|
| After-merge chores | A fresh Sonnet subagent runs the `chores` skill; its backlog-health lines go to the user | never |

## Weekly

| Chore | Who | How | Last done |
|---|---|---|---|
| Example: offsite backup ran | hub | Read the backup job's last run | never |

## Monthly

| Chore | Who | How | Last done |
|---|---|---|---|

## Yearly or on a date

| Chore | Who | How | Last done |
|---|---|---|---|
