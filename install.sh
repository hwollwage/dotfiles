#!/usr/bin/env bash

set -euo pipefail

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info() { echo -e "${BLUE}[*] $*${NC}"; }
step() { echo -e "${YELLOW}[->] $*${NC}"; }
ok() { echo -e "${GREEN}[✓] $*${NC}"; }
warn() { echo -e "${YELLOW}[!] $*${NC}"; }
die() {
  echo -e "${RED}[x] $*${NC}" >&2
  exit 1
}

echo -e "${BLUE} ~ dotfiles setup ${NC}\n"

if [ "$EUID" -eq 0 ]; then
  die "dont run as root, use regular user"
fi
command -v pacman >/dev/null 2>&1 || die "this script only for arch (btw)"

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES_DIR="$DOTFILES_DIR/pkgs"
cd "$DOTFILES_DIR"

STOW_HOME=(bashrc brave cava fetch git hypr kitty mpv nvim rofi shortcuts starship swaync swayosd tmux vim waybar wlogout)

read_list() {
  sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$1"
}

install_yay() {
  if command -v yay >/dev/null 2>&1; then
    ok "yay installed"
    return 0
  fi

  step "yay not installed yet, build from AUR..."
  local tmp
  tmp="$(mktemp -d)"
  git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
  (cd "$tmp/yay-bin" && makepkg -si --noconfirm)
  rm -rf "$tmp"
}

bak_conflicts() {
  local pkg="$1" target="$2" sudo_cmd="${3:-}"
  local f rel dest
  while IFS= read -r -d '' f; do
    rel="${f#"$DOTFILES_DIR/$pkg/"}"
    dest="${target%/}/$rel"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      step "backup $dest -> $dest.bak"
      $sudo_cmd mv --backup=numbered "$dest" "$dest.bak"
    fi
  done < <(find "$DOTFILES_DIR/$pkg" -type f -print0)
}

stow_pkg() {
  local pkg="$1" target="$2" sudo_cmd="${3:-}"
  local opts=(--restow --dir="$DOTFILES_DIR" --target="$target")

  if [ ! -d "$DOTFILES_DIR/$pkg" ]; then
    warn "skip '$pkg' (folder didnt exist)"
    return 0
  fi

  if [ -n "$sudo_cmd" ]; then
    opts+=(--no-folding)
  fi

  bak_conflicts "$pkg" "$target" "$sudo_cmd"
  $sudo_cmd stow "${opts[@]}" "$pkg"
  ok "stow $pkg -> $target"
}

# -- init pkgs
if [ -d "$PACKAGES_DIR" ]; then
  info "initializing packages..."

  # pacman
  step "sync & update system..."
  sudo pacman -Syu --noconfirm
  sudo pacman -S --needed --noconfirm git base-devel stow

  if [ -f "$PACKAGES_DIR/pacman.txt" ]; then
    step "installing from pacman repo..."
    mapfile -t pacman_pkgs < <(read_list "$PACKAGES_DIR/pacman.txt")
    if [ "${#pacman_pkgs[@]}" -gt 0 ]; then
      sudo pacman -S --needed --noconfirm "${pacman_pkgs[@]}"
    fi
  fi

  # AUR
  if [ -f "$PACKAGES_DIR/aur.txt" ]; then
    install_yay
    step "installing apps from AUR..."
    mapfile -t aur_pkgs < <(read_list "$PACKAGES_DIR/aur.txt")
    if [ "${#aur_pkgs[@]}" -gt 0 ]; then
      yay -S --needed --noconfirm "${aur_pkgs[@]}"
    fi
  fi

  # flatpak
  if [ -f "$PACKAGES_DIR/flatpak.txt" ]; then
    step "checking flatpak..."
    if ! command -v flatpak >/dev/null 2>&1; then
      sudo pacman -S --needed --noconfirm flatpak
    fi
    flatpak remote-add --user --if-not-exists flathub \
      https://dl.flathub.org/repo/flathub.flatpakrepo

    step "installing flatpak apps..."
    while read -r app; do
      flatpak install --user -y --noninteractive flathub "$app" ||
        warn "failed installing via flatpak: $app"
    done < <(read_list "$PACKAGES_DIR/flatpak.txt")
  fi
else
  warn "pkgs/ folder not found, skipping pkgs"
fi

info "linking dotfiles with stow..."
command -v stow >/dev/null 2>&1 || sudo pacman -S --needed --noconfirm stow

for pkg in "${STOW_HOME[@]}"; do
  stow_pkg "$pkg" "$HOME"
done

if [ -d "$DOTFILES_DIR/etc" ]; then
  stow_pkg etc /etc sudo
  step "reload systemd & udev.."
  sudo systemctl daemon-reload
  sudo udevadm control --reload
  sudo udevadm trigger
fi

enable_xdg_user_dirs() {
  step "setting up xdg-user-dirs..."
  if ! command -v xdg-user-dirs-update >/dev/null 2>&1; then
    warn "xdg-user-dirs not installed, installing..."
    sudo pacman -S --needed --noconfirm xdg-user-dirs
  fi

  xdg-user-dirs-update
  ok "xdg-user-dirs updated"
}

enable_xdg_user_dirs

enable_ly() {
  info "enabling system services..."

  if systemctl list-unit-files ly@.service >/dev/null 2>&1; then
    step "enabling ly display manager..."
    sudo systemctl enable ly@tty2.service
    ok "ly dm enabled (will start on reboot)"
  elif systemctl list-unit-files ly.service >/dev/null 2>&1; then
    step "enabling ly display manager..."
    sudo systemctl enable ly.service
    ok "ly dm enabled (will start on reboot)"
  else
    warn "ly service not found, skipping..."
  fi
}

enable_ly

echo -e "\n${GREEN}[✓] setup complete!${NC}"
