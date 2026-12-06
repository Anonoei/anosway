# anosway installer
# (C) Anonoei, Licenced under the MIT license

AINST_SRC="https://github.com/Anonoei/anosway"
AINST_ROOT="${HOME}/.config/sway"
# ---------------------- #

# --- bootstrap shared helpers (installed copy, else fetched) --- #
if ! declare -F ash_has &>/dev/null; then
    _ASH_LIB="${ASH_ROOT:-$HOME/.local/ash}/lib/common.sh"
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
    mkdir -p "${HOME}/.config/waybar/"
    rm -rf "${HOME}/.config/waybar/"
    ln -s "${AINST_ROOT}/plugins/waybar" "${HOME}/.config/waybar"

    mkdir -p "${HOME}/.swaylock/"
    rm -rf "${HOME}/.swaylock"
    ln -s "${AINST_ROOT}/plugins/swaylock" "${HOME}/.swaylock"

    mkdir -p "${HOME}/.config/swaync/"
    rm -rf "${HOME}/.config/swaync"
    ln -s "${AINST_ROOT}/plugins/swaync" "${HOME}/.config/swaync"
}

if [ "${BASH_SOURCE[0]}" -ef "$0" ]
then
    ash_require git || exit 10
    echo "Cloning AnoSWAY..."
    ash_git_clone_or_update "$AINST_SRC" "${AINST_ROOT}"
fi
