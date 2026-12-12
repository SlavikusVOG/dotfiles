[[ -f "$HOME/.shellrc" ]] && . "$HOME/.shellrc"

git_prompt_info() {
  local ref
  ref=$(git symbolic-ref --short HEAD 2>/dev/null) || \
    ref=$(git rev-parse --short HEAD 2>/dev/null) || return
  print -n " (%F{green}${ref}%f)"
}

setopt prompt_subst
PROMPT='[%n@%m %F{yellow}%~%f$(git_prompt_info)]%# '

