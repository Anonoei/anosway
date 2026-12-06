# anosway installer
# (C) Anonoei, Licenced under the MIT license

AINST_SRC="https://github.com/Anonoei/anosway"
AINST_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/sway"
# ---------------------- #

# --- bootstrap shared helpers (installed copy, else fetched) --- #
if ! declare -F ash_has &>/dev/null; then
    _ASH_LIB="${ASH_ROOT:-${ASH_PREFIX:-$HOME/.local}/ash}/lib/common.sh"
    if [[ -f "$_ASH_LIB" ]]; then
        source "$_ASH_LIB"
    else
        source <(curl -fsSL "https://raw.githubusercontent.com/${ASH_GH_ORG:-anonoei}/ash-cli/main/lib/common.sh") || { echo "Failed to fetch ash-cli lib" >&2; exit 1; }
    fi
fi
# --------------------------------------------------------------- #

function anosway_pre {
    ash_backup_path "${AINST_ROOT}"
}
function anosway_post {
    local cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
    ash_backup_and_link "${AINST_ROOT}/plugins/waybar" "${cfg}/waybar"
    ash_backup_and_link "${AINST_ROOT}/plugins/swaylock" "${HOME}/.swaylock"
    ash_backup_and_link "${AINST_ROOT}/plugins/swaync" "${cfg}/swaync"
}

if [ "${BASH_SOURCE[0]}" -ef "$0" ]
then
    ash_require git || exit 10
    echo "Cloning AnoSWAY..."
    ash_git_clone_or_update "$AINST_SRC" "${AINST_ROOT}"
fi
