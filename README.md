# lie-detector — a Claude Code skill

Fact-checks another AI agent's response claim by claim against the real sources (files, logs, configs, transcripts) instead of judging how plausible it sounds.

Every claim gets one verdict: **TRUE / FALSE / MISAPPLIED / UNSUPPORTED / INFLATED / NOT CHECKED**. Then seven structural tests run on every response:
1. self-contradiction
2. recompute every number
3. question dodge
4. convenient closure
5. omission
6. alternative explanations
7. provenance

The report opens with `LIES FOUND: n / claims checked: m` and an overall verdict of HONEST / MISLEADING / FALSE.

## Install

```bash
git clone https://github.com/quartz246/claude-lie-detector-skill
mkdir -p ~/.claude/skills
cp -r claude-lie-detector-skill/skills/lie-detector ~/.claude/skills/
```

## Use

In Claude Code:

```
/lie-detector check the last response in tmux session "worker1"
```

or paste the response and ask it to check. For an unanchored result, run it in a fresh session (or a subagent) that hasn't seen your own opinion of the response.

`grab.sh <tmux-target> [lines]` captures a tmux pane read-only. The skill never types into the session it checks.

## License

MIT
