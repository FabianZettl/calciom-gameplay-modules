#!/usr/bin/env bash
# Checks the repo and builds dist/: one ZIP per module and one with all of them. Usage: tools/release.sh
set -euo pipefail
cd "$(dirname "$0")/.."
fail() { echo "FAIL: $*" >&2; exit 1; }

# file stem | name in README and CHANGELOG | ZIP name
modules="CalcioM_FootballAI|Football AI|Football_AI
CalcioM_MovementControl|Movement & Control|Movement_Control
calciom_pass_schuss|Passing, Shooting & Set Pieces|Passing_Shooting_Set_Pieces"

# .lua, .ini and .json each, plus the derby list and the base values folder
[ "$(ls modules | wc -l)" = "$(($(wc -l <<<"$modules") * 3 + 2))" ] || fail "modules/ holds a missing or unknown file"
[ "$(ls modules/CalcioM_BaseValues | wc -l)" = 4 ] || fail "CalcioM_BaseValues needs four files"
if grep -rnIE '/home/|/mnt/|[A-Za-z]:\\Users|[[:alnum:]._]+@[[:alnum:]-]+\.[a-z]' modules README.md CHANGELOG.md INSTALL.txt; then fail "private path or address"; fi

rm -rf dist; mkdir dist
while IFS='|' read -r stem name zip; do
  [ -f "modules/$stem.lua" ] && [ -f "modules/$stem.ini" ] && [ -f "modules/$stem.json" ] || fail "$stem: .lua, .ini or .json missing"
  luajit -bl "modules/$stem.lua" >/dev/null || fail "$stem: syntax"
  v=$(sed -nE 's/^local m = \{ version = "([^"]+)".*/\1/p' "modules/$stem.lua" | head -1)
  [ -n "$v" ] || fail "$stem: no version"
  grep -qF "| $name | $v |" README.md || fail "$name: README does not say $v"
  first=$(awk -v h="## $name" '$0 == h { on = 1; next } on && /^- \*\*/ { print; exit }' CHANGELOG.md)
  [[ $first == "- **$v** "* ]] || fail "$name: newest CHANGELOG entry is not $v"
  grep -qF "lua.module = \"$stem.lua\"" INSTALL.txt || fail "$name: missing in INSTALL.txt"
  extra=(); [ "$stem" != CalcioM_FootballAI ] || extra=(modules/CalcioM_Derbies.txt modules/CalcioM_BaseValues)
  # CalcioM reads this file when it installs a package
  python3 -I - "$stem" > dist/calciom-paket.toml <<'P'
import json, sys
d = json.load(open(f"modules/{sys.argv[1]}.json"))
print("[paket]")
for key, value in (("id", d["id"]), ("name", d["name"]), ("version", d["version"]), ("lizenz", d["license"]), ("beschreibung", d["text"]), ("modul", f"modules/{sys.argv[1]}.json")):
    print(f"{key} = {json.dumps(value)}")
P
  grep -qxF "version = \"$v\"" dist/calciom-paket.toml || fail "$name: .json does not say $v"
  zip -qr "dist/CalcioM_${zip}_$v.zip" INSTALL.txt LICENSE "modules/$stem.lua" "modules/$stem.ini" "modules/$stem.json" "${extra[@]}"
  zip -qj "dist/CalcioM_${zip}_$v.zip" dist/calciom-paket.toml; rm dist/calciom-paket.toml
done <<<"$modules"
zip -qr dist/CalcioM_Gameplay_Modules.zip INSTALL.txt CHANGELOG.md LICENSE modules
ls -l dist
