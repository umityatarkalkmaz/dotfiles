#!/usr/bin/env bash
# install.sh: aliasları ~/.bash_aliases olarak kurar ve ~/.bashrc'den yükletir.
# Paket kurmaz. Tekrar çalıştırmak güvenlidir.
set -euo pipefail

SOURCE_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
readonly SOURCE_DIR
readonly ALIASES_SOURCE="${SOURCE_DIR}/bash/aliases.sh"
readonly ALIASES_TARGET="${HOME}/.bash_aliases"
readonly BASHRC_PATH="${HOME}/.bashrc"

install_aliases() {
  [[ -f "$ALIASES_SOURCE" ]] || { echo "Hata: ${ALIASES_SOURCE} bulunamadı." >&2; exit 1; }
  if [[ -f "$ALIASES_TARGET" ]] && cmp -s "$ALIASES_SOURCE" "$ALIASES_TARGET"; then
    echo "==> Aliaslar zaten güncel"
    return 0
  fi
  if [[ -e "$ALIASES_TARGET" ]]; then
    local backup_path
    backup_path="${ALIASES_TARGET}.bak.$(date +%Y%m%d%H%M%S)"
    cp -p -- "$ALIASES_TARGET" "$backup_path"
    echo "==> Eski ~/.bash_aliases yedeklendi: ${backup_path}"
  fi
  install -m 644 "$ALIASES_SOURCE" "$ALIASES_TARGET"
  echo "==> Aliaslar kuruldu: ${ALIASES_TARGET}"
}

link_bashrc() {
  touch "$BASHRC_PATH"
  # Debian'da normal kullanıcının .bashrc'si bunu zaten yükler; root'unki yüklemez.
  if grep -Eq '^[^#]*\.bash_aliases' "$BASHRC_PATH"; then
    return 0
  fi
  cat >> "$BASHRC_PATH" <<'BASHRC'

# dotfiles: aliaslar
if [ -f "$HOME/.bash_aliases" ]; then
  . "$HOME/.bash_aliases"
fi
BASHRC
  echo "==> ~/.bashrc aliasları yükleyecek şekilde güncellendi"
}

install_aliases
link_bashrc
echo "Bitti. Yeni bir terminal aç ya da 'source ~/.bashrc' çalıştır."
