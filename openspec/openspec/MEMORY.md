## 2026-12-07 — face unlock на hyprlock

- Howdy уже стоял (pam_howdy, модель amir1330, /dev/video2, IR emitter), но `/etc/pam.d/hyprlock` включал только `login` — howdy не вызывался. Добавлены строки как в swaylock: `pam_exec` (linux-enable-ir-emitter) + `auth sufficient pam_howdy.so` + `include login`.
- Hyprlock не запускает PAM без submit. `~/.scripts/lock-face.sh` стартует hyprlock и через ydotool (`key 28`) отправляет Enter на evdev-уровне, чтобы PAM сразу начал скан. Используется в `hypridle lock_cmd`, lid-hook и бинде `$mod+Alt+L`.
- Root-настройки применены: `/etc/pam.d/hyprlock`, logind `HandleLidSwitch*=ignore`, sudoers NOPASSWD для kbd-wake. Скрипт сохранён в `dotfiles/scripts/lid-root-setup.sh`.
- Если лицо не распознано, остаётся обычное поле пароля.

