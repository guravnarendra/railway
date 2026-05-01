#!/bin/bash

export DISPLAY=:1
export USER=root

cleanup() {
    vncserver -kill :1 2>/dev/null || true
    exit 0
}

trap cleanup SIGTERM SIGINT

vncserver -kill :1 2>/dev/null || true

sleep 2

vncserver :1 \
    -geometry $RESOLUTION \
    -depth 24 \
    -localhost no \
    -SecurityTypes VncAuth \
    -PasswordFile /root/.vnc/passwd \
    -AlwaysShared \
    -AcceptKeyEvents \
    -AcceptPointerEvents \
    -AcceptSetDesktopSize \
    -SendCutText \
    -AcceptCutText

while true; do
    sleep 10
    if ! pgrep Xvnc > /dev/null; then
        echo "VNC server died, restarting..."
        vncserver :1 -geometry $RESOLUTION -depth 24 -localhost no
    fi
done