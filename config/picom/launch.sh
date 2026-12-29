#!/usr/bin/env bash
# Use the GPU when there is one; fall back to software drawing when there is not.
pkill -u "$UID" -x picom; while pgrep -u "$UID" -x picom >/dev/null; do sleep 0.1; done
backend=glx
if command -v glxinfo >/dev/null && glxinfo -B 2>/dev/null | grep -qiE 'llvmpipe|softpipe|SVGA3D'; then
    backend=xrender
fi
exec picom --config "$HOME/.config/picom/picom.conf" --backend "$backend" -b
