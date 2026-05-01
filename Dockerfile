FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1
ENV RESOLUTION=1280x720
ENV VNC_PW=railway2024
ENV VNC_PORT=5901
ENV NOVNC_PORT=6080

RUN apt-get update && apt-get install -y \
    software-properties-common \
    wget \
    curl \
    git \
    nano \
    vim \
    htop \
    net-tools \
    sudo \
    dbus-x11 \
    x11-utils \
    x11vnc \
    xvfb \
    xfce4 \
    xfce4-goodies \
    xfce4-terminal \
    thunar \
    firefox \
    tigervnc-standalone-server \
    tigervnc-common \
    novnc \
    websockify \
    nginx \
    supervisor \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/.vnc && \
    echo "$VNC_PW" | vncpasswd -f > /root/.vnc/passwd && \
    chmod 600 /root/.vnc/passwd

RUN mkdir -p /var/log/supervisor

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY nginx.conf /etc/nginx/nginx.conf
COPY start.sh /start.sh
COPY vnc_startup.sh /vnc_startup.sh
COPY xfce4-setup.sh /xfce4-setup.sh

RUN chmod +x /start.sh /vnc_startup.sh /xfce4-setup.sh

EXPOSE 80 5901 6080

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:6080/vnc.html || exit 1

CMD ["/start.sh"]