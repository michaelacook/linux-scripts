#!/bin/bash

# Install AMD graphics driver if not already
sudo pacman -Syu --needed xf86-video-amdgpu

conf=/etc/X11/xorg.conf.d/20-amdgpu.conf
mkdir -p "$(dirname "$conf")"
 
# Keep a copy of any existing config
if [[ -f $conf ]]; then
    cp "$conf" "$conf.bak.$(date +%Y%m%d%H%M%S)"
fi
 
cat > "$conf" <<'EOF'
Section "Device"
    Identifier "AMD"
    Driver "amdgpu"
    Option "TearFree" "true"
EndSection
EOF
