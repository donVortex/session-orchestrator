# Deny rules

"Never force-push" in a skill is an instruction, and a model can still get it wrong. A deny rule in the project's settings is checked before the command runs, in every permission mode. So the few things nobody can take back are worth a rule; anything a revert undoes is not.

CLI workers already get push rules from the plugin's [allowlist](../../../settings/worker-allowlist.json). Desktop workers and this session have only the project's and the user's own settings.

## The offer

On a fresh orchestration, read `permissions.deny` in the project's `.claude/settings.json` on the base branch and in `~/.claude/settings.json`. If neither blocks a force push and a hard reset, add the offer line to the plan. **Skip the offer** when this or an archived ledger records `[event] deny rules: declined`.

- **When the user says "deny rules"**, show the block below, say where it goes, and ask them to add it and commit it. Never edit a settings file yourself, not through a worker or a `self` task either: permissions are the user's.
- **On no, or an approved plan with no answer to it**, log `[event] deny rules: declined` and never offer again.

The plan goes ahead either way; nothing waits for the block.

## The block

For the project's `.claude/settings.json`, merged into the `deny` list it has:

```json
{
  "permissions": {
    "deny": [
      "Bash(git push *--force*)",
      "Bash(git push -f *)",
      "Bash(git push * -f)",
      "Bash(git -C * push *--force*)",
      "Bash(git reset --hard*)",
      "Bash(git -C * reset --hard*)",
      "PowerShell(git push *--force*)",
      "PowerShell(git push -f *)",
      "PowerShell(git push * -f)",
      "PowerShell(git -C * push *--force*)",
      "PowerShell(git reset --hard*)",
      "PowerShell(git -C * reset --hard*)",
      "Read(.env)",
      "Read(.env.local)"
    ]
  }
}
```

Drop the `PowerShell` lines when nobody on the project uses Windows. Tell the user with it:
- it applies to every Claude Code session in the project, theirs included, and to the whole team once committed; `--force-with-lease` is blocked too;
- workers see it once it's on the base branch, because they start from there;
- it stops the usual form of a command, not every way to write it, so it isn't a security boundary. Protecting the base branch on GitHub is what stops a force push for certain;
- the `.env` lines also stop Claude from editing those files, and don't stop a script that reads them.

Nothing this plugin does needs a blocked command.
