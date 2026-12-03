resolve_nix_init_script() {
  local candidate
  local -a candidates=(
    '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
    "$HOME/.nix-profile/etc/profile.d/nix.sh"
  )

  for candidate in "${candidates[@]}"; do
    if [[ -f "$candidate" && -r "$candidate" ]]; then
      print -r -- "$candidate"
      return 0
    fi
  done

  return 1
}

nix_init_script="$(resolve_nix_init_script)"

if [[ -n "$nix_init_script" ]]; then
  source "$nix_init_script"

  if ! command -v nix >/dev/null 2>&1; then
    print -u2 '[dotfiles] error: nix command is not available'
    print -u2 '[dotfiles] Install Nix using the official installer:'
    print -u2 '  https://nixos.org/download/'
  elif ! nix --version >/dev/null 2>&1; then
    print -u2 '[dotfiles] error: nix command exists but cannot be executed'
  elif [[ "${DOTFILES_NIX_VERBOSE:-0}" == 1 ]]; then
    print "[dotfiles] $(nix --version)"
  fi
else
  print -u2 '[dotfiles] error: nix is not installed'
  print -u2 '[dotfiles] Install Nix using the official installer:'
  print -u2 '  https://nixos.org/download/'
fi
