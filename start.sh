#!/bin/bash

set -e

echo "Starting Ubuntu VPS on Railway..."
echo "VNC Password: $VNC_PW"
echo "Resolution: $RESOLUTION"

mkdir -p /var/run/dbus
mkdir -p /var/log/supervisor

if [ ! -f /var/run/dbus/pid ]; then
    dbus-uuidgen > /var/lib/dbus/machine-id
    dbus-daemon --system --fork
fi

export DISPLAY=:1

if [ ! -f /root/.vnc/passwd ]; then
    echo "$VNC_PW" | vncpasswd -f > /root/.vnc/passwd
    chmod 600 /root/.vnc/passwd
fi

if [ ! -f /root/.vnc/xstartup ]; then
    cat > /root/.vnc/xstartup << 'EOF'
#!/bin/bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startxfce4 &
EOF
    chmod +x /root/.vnc/xstartup
fi

/usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf