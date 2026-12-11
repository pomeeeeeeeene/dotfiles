use_environment() {
  local dotfiles_root
  local project_root

  dotfiles_root="$(cd "$HOME/.config/dotfiles" && pwd -P)" || {
    log_error "Failed to resolve dotfiles root."
    return 1
  }

  project_root="$(pwd -P)" || return 1

  if [[ $# -eq 0 ]]; then
    log_error "No language specified."
    return 1
  fi

  log_status "Dotfiles root: $dotfiles_root"
  log_status "Project root: $project_root"
  log_status "Languages: $*"
}
