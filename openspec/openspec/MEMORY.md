## 2026-12-07 — VPN разделён: AWG в NM-плитке, Hysteria отдельной плиткой

- AmneziaWG: профиль NM `AmneziaWG` (vpn.service-type amneziawg), активируется из встроенной плитки VPN без пароля. Фикс секретов: в keyfile нужен `local-private-key-flags=0` и НЕ должно быть `peer-0-preshared-key-flags` (иначе плагин требует несуществующий PSK → "No valid secrets").
- `nmcli connection modify ... vpn.data` ЗАМЕНЯЕТ весь словарь — peers теряются, задавать всё одной строкой.
- Hysteria: плагин `vpnSwitch` теперь = отдельная плитка on/off (bolt), команда `/usr/local/bin/vpn-mode {hysteria|off|awg|status}`.
- Эксклюзивность: NM dispatcher для VPN не срабатывает → пользовательский сервис `vpn-exclusive.service` (watchdog, poll 2s) останавливает sing-box, когда активен `vpn:AmneziaWG`. Обратно — `vpn-mode hysteria` отключает AWG через nmcli.
- Дефолт при входе: sing-box enabled (Hysteria on), NM-профиль autoconnect=false.

