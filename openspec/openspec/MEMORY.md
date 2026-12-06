## 2026-12-07 — face unlock как плагин DMS (вместо hyprlock)

- Старый подход (hyprlock PAM + lock-face.sh + ydotool Enter) убран: `lock-face.sh` удалён, hypridle/lid/бинд `$mod+Alt+L` теперь зовут `dms ipc call lock lock`, т.е. блокировка — родная DMS.
- Новый плагин `faceUnlockHowdy` (`dotfiles/dms-plugins/.config/dms/plugins/faceUnlockHowdy`, stow): composite/daemon + настройки (autoScan, delayMs, maxAttempts). Слушает `IdleService.isShellLocked`, запускает `PamContext` с сервисом `howdy-only` из `$XDG_STATE_HOME/dms/pam`, при `PamResult.Success` → `dms ipc call lock unlock`. Повторный скан на `SessionService.onLidOpened` и `onSessionResumed`. IPC: `dms ipc call faceUnlockHowdy scan`.
- `howdy-only.pam` лежит в плагине и копируется в user PAM dir при старте: pam_exec (IR emitter) + pam_howdy + pam_permit (без pam_faillock, чтобы неудачные сканы не блокировали аккаунт).
- Плагин включён (`dms ipc call plugins enable faceUnlockHowdy`), daemon загружается, howdy-only PAM запускается на локе (проверено по `~/.cache/dms.log`).
- Осталось: в `/etc/pam.d/hyprlock` ещё висит старый howdy (hyprlock больше не используется) — удалить при следующем sudo (команда в /tmp/revert-hyprlock-pam.sh).

