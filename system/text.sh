# shellcheck shell=bash
# t <key> [value]: a text in the language chosen in Omarchy, or in English when it has no translation.

i18n=$(dirname "$(realpath "${BASH_SOURCE[0]}")")/i18n

t() {
  local language='' text
  read -r language <"${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/language" 2>/dev/null
  [[ $language =~ ^[a-z]{2,3}(-[A-Za-z]{2})?$ && -f $i18n/$language.json ]] || language=en
  text=$(jq -r --arg key "$1" -s '.[0][$key] // .[1][$key] // $key' "$i18n/$language.json" "$i18n/en.json")
  printf '%s' "${text//%1/"${2:-}"}"
}
