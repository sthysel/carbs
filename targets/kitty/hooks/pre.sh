#!/bin/sh

echo "Installing kitty..."
# xdg-terminal-exec lets GLib launchers (rofi drun) open terminal apps in kitty
yay_install kitty xdg-terminal-exec
