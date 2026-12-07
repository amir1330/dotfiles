## 2026-12-07 — инцидент: ошибка цветов Hyprland + залипший тачпад

- Причина «ошибок Hyprland»: `dms-app-colors-sync.py` писал `rgba(4c616df)` (7 hex) вместо `rgba(4c616dff)` → runtime config error + error overlay, клики не доходили. Исправлено (`%sff`).
- Сессия упала после `systemctl try-restart dbus-broker` (делал ради D-Bus policy NM-плагина). НЕ рестартить dbus-broker в рабочей сессии.
- Тачпад: контроллер отдавал BTN_TOUCH 1,0,1,0 ~7 Гц (сырые события), libinput видел только GESTURE_HOLD, курсор/клики мертвы. unbind/bind i2c, reload hid_multitouch и i2c_hid НЕ помогли; помог перезапуск сессии (новый экземпляр Hyprland, устройство переехало event16→event10).
- greetd запускал `Hyprland` напрямую (`tuigreet --cmd Hyprland`) → баннер «started without start-hyprland». Исправлено: `/etc/greetd/config.toml` → `--cmd start-hyprland` (бэкап рядом).
- NM-плагин network-manager-amneziawg поставлен, профиль `AmneziaWG` импортирован, но активация падает: при modify vpn.data теряются peers, ключ требует vpn.secrets, а секрет-агента нет (hyprpolkitagent выключен). Не доделано.

