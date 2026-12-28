---
name: working-on-virtiofs
description: "Works with files and git on a virtiofs mount shared with a macOS host. Use when `findmnt -no FSTYPE -T .` prints `virtiofs`, or when git shows every tracked file as deleted."
---

# Working on virtiofs

A **virtiofs mount** shares a directory from the host into the VM. The files live on the host filesystem, so they follow the host's rules, and the VM can see a change later than the host does.

An **index gap** is the few seconds after git renames a new index file over the old one, when the index file (`git rev-parse --git-path index`) is missing on a virtiofs mount. During an index gap, git sees an empty index and reports every tracked file as deleted and untracked. A git command that writes the index during the gap saves the empty index, and the next commit deletes every file.

## Files

- The host filesystem ignores letter case: `Foo` and `foo` are the same file. Do not create two paths that differ only in case. After a rename that changes only case, check the new name with `ls`.
- If a file looks stale or missing after a change made on the host, run `touch` on it and read it again.

## Git

1. After a git command that changes the index, wait a few seconds before the next git command. Done when the index file exists.
2. If git reports every tracked file as deleted, wait until the index file exists, then rerun the command. Done when the output lists only the files you changed.
3. Before you commit, run `git diff --cached --stat`. Done when it lists only your changes.

During an index gap, do not repair the index with `git read-tree`, `git reset`, or `git add -A`. The gap ends without help, and the repair saves a wrong index.
