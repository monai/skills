### Merge PR stack

**Model overrides:** Claude: haiku-5.5 medium, Code: gpt-6-luna medium

Merge PRs in a given sequence.

1. Rebase head, skip tail.
2. Fix conflicts.
3. Wait for CI green.
4. Merge.
5. Repeat.

If conflicts are not mechanically resolvable, stop and report.

Observe proactivelly. Polling over long timeouts. Never make yourself a delay.
