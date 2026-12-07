## 2026-12-07 — VPN (AWG + Hysteria) и апдейт VPS

- VPS 89.167.79.221: full-upgrade, ядро 6.8.0-155 (загружено после ребута), headers + DKMS для 151/155.
- AWG падал из-за отсутствия headers; теперь awg0 10.8.0.1/24:51831 active, 3 peer'а (laptop/pc/phone).
- Ошибка при правке конфига: `$OLD` в heredoc раскрылся пустым → префикс нового ключа приклеился ко всем PublicKey; исправлено, ключи peer'ов сверены.
- Клиент на ноуте: linux-headers 7.3.6 из archive.archlinux.org (mirrors уже 7.3.7), amneziawg-linux собран makepkg --skipchecksums (sha в PKGBUILD битый), amneziawg-tools 3.1.
- DNS-фильтр для AWG: dnsmasq на 10.8.0.1:53 (bind-dynamic, ufw allow on awg0 port 53), StevenBlack fakenews+gambling+porn 165 978 доменов, weekly timer. Файл списка держать ВНЕ /etc/dnsmasq.d (Ubuntu читает весь каталог как конфиг).
- Laptop: NM `rc-manager=resolvconf` (иначе awg-quick падает на signature mismatch), openresolv.
- Hysteria2: DNS переведён на family.adguard-dns.com (94.140.14.35 — блок-страница), adult блокируется.
- Переключатель: `/usr/local/bin/vpn-mode {awg|hysteria|off|status}` БЕЗ sudo — polkit `/etc/polkit-1/rules.d/50-vpn-switch.rules` разрешает user'у start/stop sing-box и awg-quick@awg0; DMS-плагин `vpnSwitch` (control-center tile, циклический клик, popout с 3 кнопками). sing-box enabled (boot), awg-quick@awg0 disabled — старт по требованию.
- Dotfiles: scripts/vpn-mode, scripts/vpn-mode-root-setup.sh, dms-plugins/.../vpnSwitch.

