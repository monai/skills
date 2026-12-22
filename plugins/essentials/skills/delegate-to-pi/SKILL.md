---
name: delegate-to-pi
description: Delegate a task to pi in a Rex pane.
disable-model-invocation: true
---

# Delegate to pi

Replace each `<placeholder>` with a literal value. `<skill>` is this file's directory. If `$REX_BLOCK` is empty, stop and tell the user.

## 1. Launch

```sh
id=$(node -p 'crypto.randomUUIDv7()')
rex split -b "$REX_BLOCK" --split=right --ratio 45 --focus=false --keep-open \
  --label "pi <name>" -c "<project-dir>" --json -- \
  pi --session-id "$id" --name "<name>" -e "<skill>/scripts/delegate.ts" -- "$(cat <<'PROMPT'
<prompt>
PROMPT
)" | jq -r --arg id "$id" '"id=\($id) block=\(.block_ids[0])"'
```

- `<name>`: a short task name, such as `count policies`.
- `<prompt>`: pi does not see this conversation. Give the goal, paths, limits, and checks. Ask for a short final report. Pi's last message is the report, so it needs no file.
- Add `--model` or `--thinking` after `pi` only if the user asks.
- For slow commands, add `--env PI_DELEGATE_QUIET=<seconds>` after `rex split`. The default is 180.

The output gives `<id>` and `<block>`.

## 2. Watch

Run in the background. Do not poll it or the pane.

```sh
bash "<skill>/scripts/watch.sh" <id> <block> <seq>
```

`<seq>` starts at 0. The watcher exits when you need to act, and prints the state, the next `<seq>`, the session file, and details.

| State | Meaning | Action |
| --- | --- | --- |
| `DONE` | Report follows | Verify |
| `FAILED_ERROR` | Pi's own retries failed | Temporary: send "Continue." Otherwise tell the user |
| `FAILED_LENGTH` | Report cut off | Ask pi for a shorter one |
| `FAILED_ABORTED` | Escape pressed | If not by you, ask the user |
| `QUIET` | No output for 3 minutes | Slow command: watch. Model silent twice: interrupt |
| `RUNNING` | 10-minute check-in | On track: watch. Otherwise correct pi |
| `NOT_STARTED` | Prompt not accepted | Read the screen. Leave trust and login prompts to the user |
| `EXITED` | Pi stopped | Fix the launch error, or resume |
| `FROZEN` | Pi stopped reporting | Resume |
| `GONE` | Pane closed | If not by you, ask the user |

Try one recovery. If it fails, give the user the error.

## 3. Steer

Watch again after each of these.

- Follow up or correct: `rex send --submit -b <block> '<prompt>'`
- Interrupt: `rex send-key -b <block> escape`
- Resume: close the block, then launch with `id=<id>` and a prompt to check the current state and finish. Pi keeps its context, and `<seq>` continues.

If the details do not explain a problem, run `rex capture -b <block> --trim | tail -n 50`. Do not read the whole session file. It is large.

## 4. Finish

1. Verify the result yourself. Do not rely on the report.
2. Run `rex block close <block>`, also after a failure.
3. Tell the user the result, what you verified, and any recovery.
