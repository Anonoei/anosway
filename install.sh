# anosway installer
# (C) Anonoei, Licenced under the MIT license

AINST_SRC="https://github.com/Anonoei/anosway"
AINST_ROOT="${HOME}/.config/sway"
# ---------------------- #

function anosway_pre {
    [[ -d "${AINST_ROOT}.bak" ]] && rm -rf "${AINST_ROOT}.bak"
    [[ -d "${AINST_ROOT}" ]] && mv "${AINST_ROOT}" "${AINST_ROOT}.bak"
    [[ -d "${AINST_ROOT}" ]] && rm -rf "${AINST_ROOT}"
    mkdir -p "${AINST_ROOT}" && rm -rf "${AINST_ROOT}"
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
    if ! command -v git &> /dev/null; then
        echo "Missing required package: git"
        exit 10
    fi
    echo "Cloning AnoSWAY..."
    git clone $AINST_SRC "${AINST_ROOT}"
fi
