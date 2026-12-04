# Hooks

## ui-nudge

[`ui-nudge.sh`](ui-nudge.sh) is a Claude Code `PostToolUse` hook. The first time in a session that the agent edits a UI file, it tells the agent to load the [write-ui](../skills/write-ui/SKILL.md) skill. Agents skip skills they were told about in an instructions file; a hook runs on every edit whether the agent remembers or not.

1. Copy `ui-nudge.sh` to `scripts/agent-hooks/` in your project and make it executable. It needs `jq`.
2. Set `UI_PATHS` to a regular expression that matches every directory holding components, views, and routes.
3. Register it in `.claude/settings.json`:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{ "type": "command", "command": "./scripts/agent-hooks/ui-nudge.sh" }]
      }
    ]
  }
}
```

4. Edit a route file in a new session and confirm the agent loads write-ui. A configured hook is not evidence that it runs.
