source ~/.dotfiles/scripts/utils.sh

# headless `soffice` is what Claude uses for office files (formula recalc, pdf conversion).
# brew's libreoffice is macOS-only, so linux uses the distro package
install_libreoffice_linux() {
  if ! command -v soffice &>/dev/null; then
    echo "libreoffice is not installed. Installing..."
    eval_if_os "ubuntu" "sudo apt install libreoffice -y"
    eval_if_os "fedora" "sudo dnf install libreoffice -y"
  fi
}

eval_if_os "macos" "brew_ensure_installed 'libreoffice' 'brew install --cask libreoffice'"
# kept off servers (droplets)
eval_if_os "linux-desktop" "install_libreoffice_linux"
