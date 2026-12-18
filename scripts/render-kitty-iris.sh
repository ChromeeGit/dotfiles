#!/usr/bin/env nix-shell
#!nix-shell -i bash -p python3
set -euo pipefail

PALETTE_JSON="${1:-}"
if [[ -z "$PALETTE_JSON" || ! -f "$PALETTE_JSON" ]]; then
  echo "Usage: $0 /path/to/palette.json" >&2
  exit 1
fi

TPL="$HOME/.config/skwd-wall-v2/app-themes/kitty.template"
OUT="$HOME/.config/kitty/skwd-colors.conf"

mkdir -p "$(dirname "$OUT")"

python3 - "$PALETTE_JSON" "$TPL" "$OUT" <<'PY'
import json, pathlib, re, sys

palette_path, tpl_path, out_path = map(pathlib.Path, sys.argv[1:])
data = json.loads(palette_path.read_text())
colors = data.get("colors", data)

pattern = re.compile(r"\{\{colors\.([a-z0-9_]+)\.([a-z0-9_]+)\.hex\}\}")

def repl(match):
    key, mode = match.group(1), match.group(2)
    return colors[key][mode].get("color") or colors[key][mode]["hex"]

rendered = pattern.sub(repl, tpl_path.read_text())
out_path.write_text(rendered)

zsh_out = pathlib.Path.home() / ".cache/skwd-wall-v2/zsh-colors.zsh"
def get_c(k):
    return colors[k]["default"].get("color") or colors[k]["default"]["hex"]

zsh_out.write_text(
    f'SKWD_PRIMARY="{get_c("primary")}"\n'
    f'SKWD_SECONDARY="{get_c("secondary")}"\n'
    f'SKWD_TERTIARY="{get_c("tertiary")}"\n'
    f'SKWD_ERROR="{get_c("error")}"\n'
)
PY

pkill -USR1 -x kitty 2>/dev/null || true
