if (( ! ${+__DOTFILES_NIX_BOOTSTRAPPED} )); then
  typeset -g __DOTFILES_NIX_BOOTSTRAPPED=1

  typeset -a nix_profiles=(
    /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    "$HOME/.nix-profile/etc/profile.d/nix-daemon.sh"
    "$HOME/.nix-profile/etc/profile.d/nix.sh"
  )

  for profile in $nix_profiles; do
    if [[ -r "$profile" ]]; then
      source "$profile"
      break
    fi
  done

  if ! command -v nix >/dev/null 2>&1; then
    print -u2 '[dotfiles] error: nix command is not available'
    print -u2 '[dotfiles] Install Nix using the official installeer:'
    print -u2 '  https://nixos.org/download/'
  elif ! nix --version >/dev/null 2>&1; then
    print -u2 '[dotfiles] error: nix command exists but cannt be executed'
  elif [[ "${DOTFILES_NIX_VERBOSE:-0}" == 1 ]]; then
    print "[dotfiles] $(nix --version)"
  fi
fi
