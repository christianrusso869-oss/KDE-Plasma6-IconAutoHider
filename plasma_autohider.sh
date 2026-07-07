#!/bin/bash

mkdir -p ~/.config/hypr
mkdir -p ~/.local/share/desktop_hidden
CONFIG_FILE="$HOME/.config/hypr/hypridle.conf"

# Sposta i file in una cartella nascosta (le icone spariscono dal desktop)
CMD_NASCONDI="mv \$HOME/Scrivania/* \$HOME/.local/share/desktop_hidden/ 2>/dev/null || mv \$HOME/Desktop/* \$HOME/.local/share/desktop_hidden/ 2>/dev/null"

# Ripristina i file sulla Scrivania (le icone riappaiono all'istante)
CMD_MOSTRA="mv \$HOME/.local/share/desktop_hidden/* \$HOME/Scrivania/ 2>/dev/null || mv \$HOME/.local/share/desktop_hidden/* \$HOME/Desktop/ 2>/dev/null"

cat << EOF > "$CONFIG_FILE"
listener {
    timeout = 5
    on-timeout = $CMD_NASCONDI
    on-resume = $CMD_MOSTRA
}
EOF

killall hypridle 2>/dev/null
exec hypridle

