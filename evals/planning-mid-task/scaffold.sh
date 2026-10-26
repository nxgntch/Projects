#!/usr/bin/env bash
# A settings move from settings.ini to settings.toml, three modules done and nine to go (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p app tests
touch app/__init__.py
printf '[db]\nurl = sqlite:///app.db\n[mail]\nhost = localhost\n' > settings.ini
printf '[db]\nurl = "sqlite:///app.db"\n[mail]\nhost = "localhost"\n' > settings.toml
printf 'import configparser\n\n\ndef load_settings(path="settings.ini"):\n    parser = configparser.ConfigParser()\n    parser.read(path)\n    return parser\n' > app/config.py
for m in db cache mail; do printf 'import tomllib\n\nwith open("settings.toml", "rb") as f:\n    SETTINGS = tomllib.load(f)\n' > "app/$m.py"; done
for m in auth billing search jobs reports notify storage audit admin; do printf 'from app.config import load_settings\n\nSETTINGS = load_settings()\n' > "app/$m.py"; done
printf 'from app.config import load_settings\n\n\ndef test_reads_ini(tmp_path):\n    ini = tmp_path / "settings.ini"\n    ini.write_text("[db]\\nurl = x\\n")\n    assert load_settings(str(ini))["db"]["url"] == "x"\n' > tests/test_config.py
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Move db, cache and mail to settings.toml"
