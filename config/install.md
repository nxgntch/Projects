**Claude Code** (also covers Ollama, since that is Claude Code underneath):

```
/plugin marketplace add {repo}
/plugin install {name}@{name}
```

Skills appear as `{name}:<name>`, e.g. `{name}:brainstorming`.

**Codex:**

```bash
codex plugin marketplace add {repo}
codex plugin add {name}@{name}
```

Then run `codex`, open `/hooks`, and trust the plugin's hooks. Plugin hooks are on
by default from Codex 0.131; 0.126 to 0.130 need `plugin_hooks = true` under
`[features]` in `~/.codex/config.toml`.

**Cursor** (clone + one-time script):

```bash
git clone https://github.com/{repo}
bash {folder}/scripts/install-cursor.sh            # all projects (~/.cursor)
bash {folder}/scripts/install-cursor.sh --project  # only the current project
```

The script needs `python3` on your PATH. Hooks and skills point into the clone, so keep it where it is. On Windows, turn on Developer Mode first: the script links the skills.

- **Update:** `git pull`, then re-run the script.
- **Remove:** re-run it with `--uninstall`.
- **Moved the clone:** re-run the script from the new place; it replaces the old
  hook entries and drops broken skill links.
