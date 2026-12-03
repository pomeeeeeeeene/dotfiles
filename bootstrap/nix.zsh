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

resolve_nix_command() {
  local command_path

  command_path="$(whence -p nix 2>/dev/null)" || return 1

  if [[ -x "$command_path" ]]; then
    print -r -- "$command_path"
    return 0
  fi

  return 1
}

if nix_init_script="$(resolve_nix_init_script)"; then
  if ! source "$nix_init_script"; then
    print -u2 '[dotfiles] error: failed to source the nix initialization script'
    return 0
  fi
elif ! command -v nix >/dev/null 2>&1; then
  print -u2 '[dotfiles] error: nix initialization script not found and nix command is not available'
  print -u2 '[dotfiles] Install Nix using the official installation guide:'
  print -u2 '  https://nix.dev/install-nix'
  return 0
fi

if ! command -v nix >/dev/null 2>&1; then
  print -u2 '[dotfiles] error: nix command is not available after initialization'
elif ! nix --version >/dev/null 2>&1; then
  print -u2 '[dotfiles] error: nix command exists but cannot be executed'
elif [[ "${DOTFILES_NIX_VERBOSE:-0}" == 1 ]]; then
  print "[dotfiles] $(nix --version)"
fi
