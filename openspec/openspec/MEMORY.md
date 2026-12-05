## 2026-12-06 — скриншоты/запись: свой набор заменён на Quick Capture

- Плагин `quickCapture` v5.12.0 (`hthienloc/dms-plugins`) установлен через `dms plugins install` и включён (`dms ipc call plugins enable quickCapture`). IPC target `quickCapture`.
- Бинды: Print — full+annotate, `$mod+Shift+s` — window, `$mod+Ctrl+s` — region (в аннотаторе O = OCR), `$mod+Shift+r` — запись экрана, `$mod+Ctrl+r` — запись региона.
- Удалены свои `screenshot.sh`, `screenrecord.sh`, `screenrecord-mic.sh`, `ocr.sh` и их бинды; README/keybinds обновлены. `setup-health` PASS.
- Скриншоты: `~/Pictures/Screenshots`, записи: `~/Videos/Recordings`. Проверено: png и mp4 создаются.
- Запись сейчас через `wf-recorder` (без звука). Для звука/паузы и PDF: `sudo pacman -S --needed gpu-screen-recorder img2pdf` (оба в extra).
- Остался неиспользуемый форк `~/.local/bin/swappy` + `~/projects/swappy` — можно удалить.

