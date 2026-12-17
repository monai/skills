### Merge PR stack

Merge PRs in a given sequence.

1. Rebase head, skip tail.
2. Fix conflicts.
3. Wait for CI green.
4. Merge.
5. Repeat.

If sequential or parallel PRs modify disjoint files, merge together without waiting for CI between merges.

If conflicts are not mechanically resolvable, stop and report.
