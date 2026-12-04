#!/usr/bin/env bash
set -euo pipefail

PLUGIN_DIR="${1:-$HOME/.config/opencode/plugins}"
BASE="https://github.com/xiaohui-zhangxh"

mkdir -p "$PLUGIN_DIR"

install_one() {
  local dir="$1"
  local repo="$2"
  local target="$PLUGIN_DIR/$dir"
  if [ -d "$target/.git" ]; then
    echo "Updating $dir"
    git -C "$target" pull --ff-only
  else
    echo "Cloning $dir"
    git clone "$BASE/$repo.git" "$target"
  fi
}

install_one quota-widget      oc-plugin-quota-widget
install_one message-timestamps oc-plugin-message-timestamps
install_one subagent-timeline oc-plugin-subagent-timeline
install_one handoff           oc-plugin-handoff

cat <<'EOF'

Next, add these entries to ~/.config/opencode/opencode.json:

  "plugins": [
    "./plugins/quota-widget",
    "./plugins/message-timestamps",
    "./plugins/subagent-timeline",
    "./plugins/handoff"
  ]

Then reload the Desktop window (Cmd+R). The GUI bundles are committed, so no build is needed.
EOF
