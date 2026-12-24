#!/bin/sh
# Memasang Router Rumah untuk pengguna ini saja, tanpa sudo.
#   ./pasang-linux.sh         pasang atau perbarui
#   ./pasang-linux.sh hapus   hapus pemasangan
set -eu
asal=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin/router-rumah"
data="${XDG_DATA_HOME:-$HOME/.local/share}"
menu="$data/applications/router-rumah.desktop"
ikon="$data/icons/hicolor/scalable/apps/router-rumah.svg"
unit="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/router-rumah.service"

[ "$(id -u)" -ne 0 ] || { echo "Jalankan tanpa sudo."; exit 1; }

if [ "${1:-}" = hapus ]; then
	systemctl --user disable --now router-rumah 2>/dev/null || true
	rm -f "$bin" "$bin.lama" "$menu" "$ikon" "$unit"
	systemctl --user daemon-reload
	echo "Router Rumah dihapus. Nama perangkat dan riwayat di ~/.config/router-rumah dibiarkan."
	exit 0
fi

[ -f "$asal/router-rumah-linux" ] || { echo "router-rumah-linux tidak ada di folder ini."; exit 1; }
systemctl --user stop router-rumah 2>/dev/null || true
mkdir -p "$(dirname "$bin")" "$(dirname "$menu")" "$(dirname "$ikon")" "$(dirname "$unit")"
install -m 755 "$asal/router-rumah-linux" "$bin"
install -m 644 "$asal/ikon.svg" "$ikon"
cat > "$menu" <<EOF
[Desktop Entry]
Type=Application
Name=Router Rumah
Comment=Atur WiFi rumah
Exec="$bin"
Icon=$ikon
Terminal=false
Categories=Network;
EOF
cat > "$unit" <<EOF
[Unit]
Description=Router Rumah

[Service]
ExecStart=%h/.local/bin/router-rumah -latar
Restart=on-failure
TimeoutStopSec=330

[Install]
WantedBy=default.target
EOF
systemctl --user daemon-reload
systemctl --user enable --now router-rumah
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$data/applications" || true
echo "Selesai. Cari \"Router Rumah\" di daftar aplikasi."
