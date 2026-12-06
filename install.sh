# AnoSWAY installer
# shellcheck disable=SC2034  # AINST_* are read by lib/common.sh
# (C) Anonoei, Licenced under the MIT license

# --- bootstrap shared helpers (installed copy, else fetched) --- #
if ! declare -F ash_installer_main &>/dev/null; then
    _ASH_LIB="${ASH_ROOT:-${ASH_PREFIX:-$HOME/.local}/ash}/lib/common.sh"
    [[ -f "$_ASH_LIB" ]] && source "$_ASH_LIB"
    if ! declare -F ash_installer_main &>/dev/null; then
        source <(curl -fsSL "https://raw.githubusercontent.com/${ASH_GH_ORG:-anonoei}/ash-cli/main/lib/common.sh") || { echo "Failed to fetch ash-cli lib" >&2; exit 1; }
    fi
fi
# --------------------------------------------------------------- #

AINST_NAME=anosway
AINST_TITLE=AnoSWAY
AINST_SRC="${AINST_SRC:-$(ash_gh_url anosway)}"
AINST_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/sway"

function anosway_pre {
    ash_backup_path "${AINST_ROOT}"
}
function anosway_post {
    local cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
    ash_backup_and_link "${AINST_ROOT}/plugins/waybar" "${cfg}/waybar"
    ash_backup_and_link "${AINST_ROOT}/plugins/swaylock" "${HOME}/.swaylock"
    ash_backup_and_link "${AINST_ROOT}/plugins/swaync" "${cfg}/swaync"
}

if [ "${BASH_SOURCE[0]}" -ef "$0" ]; then
    ash_installer_main "$@"
fi
