#!/bin/sh

arch() {
  # pacman-contrib ships paccache.timer disabled. Without the timer,
  # /var/cache/pacman/pkg keeps every package version and fills the disk.
  # The timer runs `paccache -r` each week and keeps the last 3 versions.
  log_info "Enabling the weekly pacman cache cleanup..."
  rootdo systemctl enable --now paccache.timer
}
