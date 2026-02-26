# ================================
# GCD
# ================================
GIT_ROOT="$HOME"
GIT_CACHE="$HOME/.gitionary_cache"

# ================================
# BUILD CACHE
# ================================
_gcd_build_cache() {
  find "$GIT_ROOT" -type d -name ".git" 2>/dev/null \
    | xargs -I{} dirname {} \
    > "$GIT_CACHE"
}

# ================================
# MAIN FUNCTION
# ================================
gcd() {

  # Build cache si inexistant
  [[ ! -f "$GIT_CACHE" ]] && _gcd_build_cache

  # Si aucun argument → fuzzy interactif
  if [[ -z "$1" ]]; then
    dir=$(cat "$GIT_CACHE" | fzf --height 40% --reverse)
    [[ -n "$dir" ]] && cd "$dir"
    return
  fi

  # Sinon recherche directe
  match=$(grep -i "$1" "$GIT_CACHE" | head -n1)

  if [[ -n "$match" ]]; then
    cd "$match"
  else
    echo "Projet introuvable"
  fi
}

# ================================
# AUTOCOMPLETION
# ================================
# _gcd_complete() {
#   [[ ! -f "$GIT_CACHE" ]] && _gcd_build_cache
#
#   local cur
#   cur="${COMP_WORDS[COMP_CWORD]}"
#
#   COMPREPLY=($(compgen -W "$(basename -a $(cat "$GIT_CACHE"))" -- "$cur"))
# }
#
# complete -F _gcd_complete gcd &>/dev/null


# ===============================
# STARSHIP
# ===============================

TERM=$(echo $0 | rev | cut -d'/' -f 1 | rev)
eval "$(starship init $TERM)"
