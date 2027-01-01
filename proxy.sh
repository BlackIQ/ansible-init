#!/usr/bin/env bash

PROXY_URL="http://amir:hello@185.239.3.154:8008"
APT_PROXY="/etc/apt/apt.conf.d/80proxy"

enable() {
    cat > "$APT_PROXY" <<EOF
Acquire::http::Proxy "$PROXY_URL";
Acquire::https::Proxy "$PROXY_URL";
EOF

    chmod 600 "$APT_PROXY"

    export http_proxy="$PROXY_URL"
    export https_proxy="$PROXY_URL"
    export HTTP_PROXY="$PROXY_URL"
    export HTTPS_PROXY="$PROXY_URL"

    echo "Proxy enabled."
}

disable() {
    rm -f "$APT_PROXY"

    unset http_proxy https_proxy
    unset HTTP_PROXY HTTPS_PROXY

    echo "Proxy disabled."
}

status() {
    if [[ -f "$APT_PROXY" ]]; then
        echo "APT Proxy: Enabled"
    else
        echo "APT Proxy: Disabled"
    fi

    if [[ -n "$http_proxy" ]]; then
        echo "Environment Proxy: Enabled"
    else
        echo "Environment Proxy: Disabled"
    fi
}

ip() {
    curl -sS api.ipify.org
}

case "$1" in
    on)
        enable
        ;;
    off)
        disable
        ;;
    status)
        status
        ;;
    ip)
        ip
        ;;
    *)
        echo "Usage: proxy {on|off|status|ip}"
        exit 1
        ;;
esac