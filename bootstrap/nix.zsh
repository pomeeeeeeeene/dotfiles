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

_dotfiles_nix_bootstrap() {
  local nix_init_script
  local nix_command
  local nix_version

  if nix_init_script="$(resolve_nix_init_script)"; then
    if ! source "$nix_init_script"; then
      print -u2 '[dotfiles] warning: failed to source the nix initialization script'
    fi
  else
    print -u2 '[dotfiles] warning: no supported nix initialization script was found'
  fi

  if ! nix_command="$(whence -p nix 2>/dev/null)"; then
    if [[ -n "$nix_init_script" ]]; then
      print -u2 '[dotfiles] error: nix command is unavailable after initialization'
    else
      print -u2 '[dotfiles] error: nix command is not available'
      print -u2 '[dotfiles] If Nix is not installed, see:'
      print -u2 '  https://nix.dev/install-nix'
    fi
    return 0
  fi

  if ! nix_version="$("$nix_command" --version 2>/dev/null)"; then
    print -u2 '[dotfiles] error: nix command exists but cannot be executed'
  elif [[ "${DOTFILES_NIX_VERBOSE:-0}" == 1 ]]; then
    print "[dotfiles] $nix_version"
  fi
}

_dotfiles_nix_bootstrap
unfunction _dotfiles_nix_bootstrap
unfunction resolve_nix_init_script
