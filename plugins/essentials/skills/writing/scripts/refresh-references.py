#!/usr/bin/env python3

from pathlib import Path
from urllib.request import Request, urlopen

REFERENCES = Path(__file__).resolve().parent.parent / "references"

SOURCES = {
    "claude/prompting-claude-best-practices.md": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices",
    "claude/prompting-claude-opus-5-6.md": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6",
    "claude/prompting-claude-sonnet-5-6.md": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6",
    "claude/prompting-claude-haiku-5-5.md": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5",
    "claude/prompting-claude-fable-5-2.md": "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2",
    "claude/skill-authoring-best-practices.md": "https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices",
    "openai/prompt-engineering.md": "https://developers.openai.com/api/docs/guides/prompt-engineering",
    "openai/gpt-6-astra.md": "https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra",
}

for path, url in SOURCES.items():
    request = Request(url + ".md", headers={"User-Agent": "writing-skill/refresh-references"})
    with urlopen(request, timeout=30) as response:
        content = response.read()
    if not content.startswith((b"---\n", b"# ")):
        raise SystemExit(f"{path}: not Markdown")
    (REFERENCES / path).write_bytes(content)
