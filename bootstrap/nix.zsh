_dotfiles_nix_resolve_init_script() {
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

_dotfiles_nix_initialize_shell() {
  local nix_init_script
  local nix_command

  if nix_init_script="$(_dotfiles_nix_resolve_init_script)"; then
    if ! source "$nix_init_script"; then
      print -u2 '[dotfiles] warning: failed to source the nix initialization script'
    fi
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
}

_dotfiles_nix_initialize_shell
unfunction _dotfiles_nix_initialize_shell
unfunction _dotfiles_nix_resolve_init_script
