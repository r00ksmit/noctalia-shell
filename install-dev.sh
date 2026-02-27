#!/bin/bash
# Symlink modified files from this repo into the installed noctalia-shell location
# for development/testing. Run with sudo.

INSTALLED="/etc/xdg/quickshell/noctalia-shell"
REPO="$(cd "$(dirname "$0")" && pwd)"

symlink_file() {
    local rel="$1"
    if [ -f "$INSTALLED/$rel" ] && [ ! -L "$INSTALLED/$rel" ]; then
        mv "$INSTALLED/$rel" "$INSTALLED/$rel.bak"
        echo "Backed up $rel"
    fi
    ln -sf "$REPO/$rel" "$INSTALLED/$rel"
    echo "Linked $rel"
}

symlink_file "Modules/Background/Background.qml"
symlink_file "Services/Control/IPCService.qml"
symlink_file "Services/Compositor/LabwcService.qml"
