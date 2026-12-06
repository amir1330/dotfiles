## 2026-12-07 — крышка: lock → 3 мин → suspend (Hyprland)

- Регрессия: в sway это делал `sway/scripts/lid.sh` (lock, 180s, suspend, kbd-wake), на Hyprland его не перенесли. Вдобавок logind работал с runtime `HandleLidSwitch=ignore` (drop-in с `suspend` создан позже старта logind и не перечитан) — крышка ничего не делала.
- Добавлено: `~/.scripts/lid-hypr.sh` + `lid-watch.service` (stow systemd). Опрос `/proc/acpi/button/lid` раз в секунду: close → `loginctl lock-session`/hyprlock, `hl.dsp.dpms("off")`, `kbd-wake.sh off`, `systemd-run --on-active=180s systemctl suspend`; open → отмена таймера, dpms on, kbd-wake on.
- Root-часть (нужен пароль): `/tmp/fix-lid.sh` пишет `/etc/systemd/logind.conf.d/lid.conf` (HandleLidSwitch*=ignore) и sudoers NOPASSWD для `/usr/local/bin/kbd-wake.sh`, перечитывает logind. Без неё после ребута logind будет suspend'ить сразу, а kbd-wake off не сработает.
- Проверено: таймер `lid-suspend.timer` создаётся и отменяется.

