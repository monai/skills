### Bump dependencies

**Model overrides:** Claude: haiku-5.5 medium, Code: gpt-6-luna medium

For externally managed dependencies, gather the list of PRs and follow the [Merge PR stack](./merge-pr-stack.md) playbook with one addition. Apply each PR to your local checkout and verify that it does not break anything. Merge the PR only after that. If a PR breaks something, skip it and go to the next one. Report which PR breaks what.
