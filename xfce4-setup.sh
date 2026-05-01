#!/bin/bash

export DISPLAY=:1

sleep 15

xfconf-query -c xfwm4 -p /general/use_compositing -s false 2>/dev/null || true

xfconf-query -c xfce4-desktop -p /backdrop/single-workspace-mode -s false 2>/dev/null || true

xfconf-query -c xfce4-panel -p /panels/panel-1/autohide-behavior -s 2 2>/dev/null || true

cat > /root/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-session.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-session" version="1.0">
  <property name="general" type="empty">
    <property name="FailsafeSessionName" type="string" value="Failsafe"/>
    <property name="SessionName" type="string" value="Default"/>
    <property name="SaveOnExit" type="bool" value="false"/>
  </property>
</channel>
EOF

mkdir -p /root/Desktop
cat > /root/Desktop/README.desktop << 'EOF'
[Desktop Entry]
Version=1.0
Type=Link
Name=Welcome to Railway VPS
Comment=Your Ubuntu Desktop Environment
Icon=utilities-terminal
URL=https://railway.app
EOF

chmod +x /root/Desktop/README.desktop

echo "Xfce4 configured successfully"