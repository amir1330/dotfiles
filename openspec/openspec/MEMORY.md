## 2026-12-05 — rh-shell удалён полностью, учёт в INVENTORY

- Удалено: `~/projects/rh-shell` (1.7 ГБ), `~/.local/bin/rh-shell`, `~/.config/rh-shell`, юниты `rh-shell-{bar,osd,notify}`, кэши `~/.cache/rh-shell*`, `dotfiles/sway/config.bak`, скриншот. Waybar/rofi/swaync убраны раньше.
- Перед удалением вынесено: `prayer.json` → `~/.config/qs-shell/prayer.json`; `kbdtoggle.sh` + `kbd-external-count.sh` → `~/.config/sway/scripts` (их зовут lock/lid/keyboard-guard). Намаз теперь `qs-shell/scripts/prayer.sh` (валидный JSON через jq) + пикер `PrayerCities.qml` (5695 городов, пишет конфиг).
- `swayidle` перезапущен: старый процесс держал в argv `restart rh-shell-bar`; теперь after-resume restart qs-shell.
- Учёт: `qs-shell/docs/INVENTORY.md` (владение/удалено/чек-лист замены), `docs/DEFECTS.md`, `docs/SPEC.md`, `scripts/smoke.sh` (headless sway + qs, клики через `swaymsg seat cursor press`, скриншоты и проверки).
- Проверено: `pgrep rh-shell` пусто, бар и намаз работают после удаления, `~/.config/rh-shell` больше нет.

## 2026-12-05 — qs-shell: свой шелл на Quickshell вместо rh-shell

- Написан заново на QML/Quickshell: `~/projects/qs-shell`, конфиг `~/.config/quickshell/rh` (symlink), юнит `qs-shell.service` (`qs -c rh`, Restart=always). `rh-shell-*` юниты выключены; откат — `systemctl --user enable --now rh-shell-bar rh-shell-osd`.
- Внутри: бар (воркспейсы I3, часы, намаз, трей, wifi/bt, звук, микрофон, батарея, питание), шторка (быстрые тумблеры, 3 слайдера, списки сетей/устройств через nmcli/bluetoothctl только при открытии, уведомления, питание), OSD, лаунчер (DesktopEntries + `> команда`), клипборд (wl-paste watcher + файл), обои (~/Wallpapers, sourceSize), меню питания.
- Панели не unmapping'аются: поверхность постоянно смонтирована, закрытие = пустой input-region (`mask: Region {}`) + `contentItem.visible`. Работает и даёт открытие в тот же кадр.
- Замер: один процесс **RSS ~190 МБ, idle CPU ~0.3%** (было ~220 МБ и ~3% на трёх rh-shell). Уведомления — свой сервер на шине.
- Стиль: Linear playbook → `docs/design-rules.md` (сетка 4px, радиусы 6/8, тултипы 1000/0/350 мс, иерархия яркостью, без фоновых анимаций).
- Ключи: `$mod+z` шторка, `$mod+d` лаунчер, `$mod+v` клипборд, `$mod+Shift+w` обои, яркость через `qs ipc -c rh call brightness`.
- Грабли: у `ydotool click` левая кнопка = `0xC0`, а не `1`; у QtObject нет default property (дочерние объекты только через `property X x: X {}`); icon path — `Quickshell.iconPath(name, fallback)`.
- Не сделано: правый клик трея (DBusMenu), профили питания (нет powerprofilesctl), погода.

## 2026-12-05 — desktop shell: уходим с iced на Quickshell

- Решение: `rh-shell` (iced + iced_layershell) признан неотзывчивым. Waybar на той же машине летал при том же давлении на память → дело не в RAM (220 МБ на 3 процесса rh-shell при 11 ГБ занятых и 9.8 ГБ swap), а в архитектуре: полная перерисовка layer-surface, 3 процесса, опрос вместо событий.
- Эталон — Omarchy 4.0 (`omacom/omarchy`, ветка `quattro`): один долгоживущий Quickshell-процесс, всё плагины. Бар = `PanelWindow` на экран; виджеты ленивые (`WidgetPool` + `Loader active: host.placed`); скрытие = сдвиг `margins` за край (их замер: unmap 150 мс vs margin 20 мс); тултипы — `PopupWindow`; под fullscreen — `mask`.
- Sway: нативный `Quickshell.I3` (I3.workspaces / focusedWorkspace / monitorFor(screen) / dispatch) — i3-IPC, без форков. Трей/звук/нотификации/UPower — сервисы Quickshell.
- Разбор кода: `~/projects/qs-shell/docs/omarchy-notes.md`. Новый шелл: `~/projects/qs-shell` → `~/.config/quickshell/rh`.

## 2026-12-05 — rh-shell notify "not running": root cause

- The bar still called `swaync-client -D` every tick. That D-Bus-activates the disabled swaync unit, which races for `org.freedesktop.Notifications` and leaves a stuck client in the bar cgroup. Bar now reads `~/.cache/rh-shell/dnd`; no swaync references remain in the shell.
- `rh-shell-notify` was active and owned the bus all along; verified with `busctl --user list` and a real `notify-send` card. `doctor` now prints the bus owner (`notify-bus`).
- Killed 10 orphaned `pactl subscribe` listeners left by headless tests; OSD is back to ~1% CPU. Shade open/close and the notification card were re-tested on the live session.

## 2026-12-05 — rh-shell polish + old-shell cleanup

- Shade is a resident daemon now: first click starts it, later clicks write `/tmp/rh-shell-panel-<display>.toggle`; hidden loop = 60 ms stat, window destroyed on close. Measured hidden CPU 0%, open ~1%, RSS ~80 MB (before: ~6% and a fresh process per click).
- All backend I/O left the UI thread: sysfs 400 ms, audio 1.2 s + `pactl subscribe`, nmcli/bluetoothctl ~5 s, lists on wake/12 s; optimistic toggles with a 3 s hold.
- New: `rh-shell notify` (own org.freedesktop.Notifications, bottom-right stack, DND in `~/.cache/rh-shell/dnd`), `rh-shell clip` + `clip-store` (replaces cliphist/rofi), `rh-shell prayer` city picker, `check-config` and `doctor`.
- Design tokens applied: bar 36, shade 480/pad 15, tiles 144/220 gap 8, profiles 144 gap 8, power 80 gap 12, radii 6/8, light secondary text #665c54; HTML mockup + previews updated.
- Cleanup: removed waybar/rofi/swaync/wlogout stow packages and configs, old waybar scripts, cliphist cache; needed scripts moved to `~/.config/rh-shell/scripts`; `theme-apply` no longer restarts swaync; sway `$mod+z` = shade, `$mod+v` = clipboard.
- Switch was NOT applied to the live session. When ready: `systemctl --user disable --now swaync; killall swaync; systemctl --user enable --now rh-shell-notify; systemctl --user restart rh-shell-bar rh-shell-osd; swaymsg reload`.

## 2026-12-05 — scale: VPS deploy (browser BLE) + history removed

- Deployed to `scale.abuyunus.cc` (Cloudflare proxied): `/opt/scale` holds the binary + `web/build`, system user `scale`, `scale.service` on 127.0.0.1:8787, Caddy block `/etc/caddy/sites/scale.caddy`; LE cert obtained via HTTP-01 through Cloudflare on the first try.
- Hosted mode = the VPS serves the page only; the scale is reached by Web Bluetooth from the phone/laptop. `ble.rs` probes for an adapter at startup (3 × 5 s) and, when absent, `/api/scale` returns **503** so the page falls back to browser BLE (verified 200 page / 503 api from the VPS).
- Brew history removed per request: no save button, `/api/brews` gone (404), `data/` deleted; the summary stays on screen only.
- `./deploy.sh` = build web+server, stop the unit, rsync build, scp binary, start.
- Laptop DNS (router 192.168.10.1) does not resolve `abuyunus.cc` at all (even `meet.`); `curl --resolve scale.abuyunus.cc:443:<CF IP>` returns 200, so it is local DNS, not the site.
- Android Chrome works; iOS Safari has no Web Bluetooth; only one device can hold the scale at a time.

## 2026-12-05 — jira-ish TMS: reuse-first, no invent-then-slim

- User rule (repeated): before new entity/UI, search existing (Document, Issue/deal, AspNetUser, activity). DRY/KISS. No band-aids; finish deletions.
- Project rule: `.cursor/rules/reuse-before-build.mdc` (alwaysApply) + AGENTS.md index.
- TMS now: Vehicle + Trip + TripDeal only; CargoOrder removed. Transport UX = Success deals → assign trip.

## 2026-12-05 — quran-reader: финальная полировка Freya-клиента

- Палитра: единый `PHit` (АЯТ/СТР/СУРА), разбор `2:255`, числа как страницы, суры по имени, FTS; строка-тег + заголовок + сниппет, ↑↓/Enter, подсветка выбранной строки.
- Drawer: 4-я вкладка «Метки», подсветка текущей суры по диапазону страниц, колонка страниц выровнена вправо.
- Тосты-подтверждения (копирование/закладка) с автоскрытием 1.6 с; клик по пустому месту страницы закрывает панель.
- Окно: иконка приложения (Skia → winit Icon) + `with_maximized(true)`.
- Layout-фиксы: при открытом drawer страница центруется в оставшейся области (раньше страница заезжала под список); в развороте при открытой панели автоматически одна страница.
- Итог: 0 warnings в бинаре, AppImage 211 МБ, релиз 30 МБ, RSS 54 МБ.

## 2026-12-04 — quran-reader: «поставил и работает» + мгновенные страницы

- AppImage: `scripts/package-appimage.sh` → `dist/QuranReader-x86_64.AppImage` (~210 МБ: бинарь + 604 страницы + БД + шрифты). Никакого setup.sh/Python при установке.
- `quran_server::root()` теперь ищет data в рантайме: QURAN_ROOT → рядом с exe → `<exe>/../share/quran-reader` (AppImage) → `~/.local/share/quran-reader` → дерево репо.
- Декод страницы 1391×2166 ≈ 22 мс (release, libwebp), 12.1 МБ RGBA. Поэтому: синхронный декод текущей страницы до первого кадра + фоновый поток + LRU 16 страниц + префетч +1..+3/-1; при промахе показывается предыдущая страница, не пустая.
- Добавлено: закладки (панель + вкладка «Метки» в drawer), копирование аята в буфер (freya-clipboard), разворот двух страниц (Ctrl+D), навигация ↑↓/Enter в палитре, hover-состояния, fade топбара/панели/модалок, автоскрытие топбара через 3 с.
- Грабли Freya 0.5 (продолжение): (1) `expanded()` = 100% и переполняет ряд; (2) абсолютные элементы рисуются ПОД потоковым содержимым — нужен `.layer(Layer::Relative(n))`/`Overlay`, из-за этого подсветка аята не была видна; (3) drawer/модалки только `Layer::Overlay`; (4) `use_animation_with_dependencies` без `conf.on_creation(OnCreation::Run)` не запускает анимацию → панель с opacity 0; (5) состояние из `use_side_effect` в первом кадре не применяется — дебаг-хуки делать через инициализаторы `use_state`.
- Тесты интерактива: `freya-testing` (`examples/seetest.rs`, `seetest2.rs`) — `set_fonts`, `move_cursor`, `click_cursor`, `press_key`, `render_to_file`. В headless sway ввод не доставляется (seat caps 0), поэтому только так.
- Проверено на 1920×1200 в изолированной сессии: раскладка страницы 733×1143, разворот 2×~700, панель 440.

## 2026-12-04 — quran-reader: клиент на Freya (Skia) вместо iced

- Причина: iced не даёт CSS-уровня (тени, absolute, letter-spacing, transitions), а Freya даёт Skia + CSS-подобные стили. Шейпинг текста у обоих один (cosmic-text), но Skia SkParagraph = стек Chromium: bidi/шифейп/выделение.
- `crates/app-freya` (freya 0.5.4): страница-картинка, панель аята 440, drawer 400, палитра 720 (top 16%), настройки 470, топбар 52, edge-tab 22×72, прогресс 2px, пейджер со скрытием через 2 с.
- Подсветка аята — `RenderCallback` (Skia): точные пути по `segments`, радиус 4 по внешним углам, hover-кольцо. Hit-test по `PointerEventData::element_location()` — проверено `freya-testing` (клик в (800,300) → 2:253).
- Иконки рисуются Skia-путями (16-пространство, stroke 1.5, `PathBuilder`), а не юникод-глифами.
- Грабли Freya 0.5: `expanded()` = `width/height:100%` → переполняет ряд, использовать `main_align(SpaceBetween)`; модалки требуют `.layer(Layer::Overlay)`, иначе страница рисуется поверх; абсолютный элемент без размера схлопывается.
- Клиент собирается ~43 с с нуля (prebuilt skia), бинарь debug 268 МБ.
- Headless-сессия для тестов: `/tmp/qsway/start.sh`, `/tmp/qsway/run.sh out.png [ENV=..]`, `/tmp/qsway/shot.sh` (HEADLESS-1, 1920×1200). Ввод в headless sway не доставляется (seat без caps) → интерактив проверять через `freya-testing` или в сессии пользователя.

## 2026-12-04 — Windows PC: диагностика фризов + чистка фона

- Доступ восстановлен по LAN (`ssh iskak@192.168.10.13`), ключ ноута вернули в `administrators_authorized_keys`.
- За 90 дней чисто: 0 Kernel-Power 41, BSOD/WHEA/TDR/disk errors нет; idle CPU 2–3%, GPU 11%/0.9 из 12 ГБ, 60 °C; RAM 2×8 3200; SSD 477 ГБ (C: 252 free) + HDD 1 ТБ (16.9k ч, игры на F:).
- Падения: `vpn-tray.exe` 0xC0000409 при каждом логоне (задача `VPNTray`; VPN после краша off), `Harry1.exe` (F:\SteamLibrary\LHPCR), Sunshine 2× 18.11.
- Defender вырезан с июля 2026 (`DisableAntiVirus/Spyware=1`, нет `WinDefend`, фейковый AV `dnot.sh`, DCOM SmartScreen 0x80070002) — по решению пользователя оставлен выключенным.
- Удалено: Sunshine + Moonlight (MSI), Ollama (task+app; модели 4.87 ГБ оставлены), задачи Adobe/Edge/Google/Vivaldi/Ubisoft, службы edgeupdate/GoogleUpdater → Disabled, `SunJavaUpdateSched`; ранее — хвосты remote-hub (`AgentRestart`/`AgentUpdate2`, `agent-*.ps1`, `agent-new.exe`) и мёртвые Run-ключи `tvncontrol`/`RustDesk`.
- Ноут: удалены `~/.config/sunshine` и Moonlight config; пакеты `sunshine-bin`/`moonlight-qt` ещё стоят — нужен `sudo pacman -Rns`.
- Фризы: системных сбоев нет; главные подозреваемые — игры на HDD `F:`, свежий NVIDIA 621.47 (28.11), VBS/Hyper-V.
- Аудит 05.12: железо/драйверы/диски/память — OK; `sfc /verifyonly` нашёл нарушения, `DISM /ScanHealth` — «component store is repairable»; Windows Firewall выключен на всех профилях (решено оставить); RDP 3389 выключен 05.12 (`TermService` disabled), время синхронизировано (`w32tm /resync`); Secure Boot off, BitLocker off; DCOM SmartScreen и MDCoreSvc падают из-за вырезанного Defender.

## 2026-12-04 — remote-hub decommissioned (laptop + PC + VPS)

- Ноут: удалены user-юнит `remote-hub-agent` (disable + файл), `~/.local/bin/remote-hub-agent`, `~/.config/remote-hub`, `~/.config/wayvnc`, ключ `~/.ssh/pc_tunnel_ed25519*`, блок `Host pc-anywhere` из ssh config, known_hosts для 2222; `wayvnc` убран из sway config (пакет wayvnc ещё установлен, нужен `sudo pacman -Rns wayvnc`).
- ПК (Windows): удалены задачи `PCTunnel`/`RemoteHubAgent`, `C:\Users\iskak\remote-hub`, TightVNC 2.8.84 (msiexec /x), ключ ноута из `administrators_authorized_keys`; sshd оставлен. Верификацию вывода не получил — SSH-сессия шла через тот же туннель и оборвалась на его остановке; скрипт дошёл до конца (вход по ключу теперь `Permission denied`). Остался `C:\Users\iskak\cleanup.ps1`.
- VPS 89.167.79.221: снесены `remote-hub.service`, `/opt|/etc|/var/lib/remote-hub`, Caddy `sites/remote.caddy` + LE-сертификат, юзер `pc-tunnel`, RustDesk (`rustdesk-hbbs/hbbr`, пакеты + ufw 21115–21117). Порт 8088/2222/2111x пусты.
- Не тронуто: VPN (hysteria2 8443, amneziawg 51831, WireGuard), docker queue-bot; по решению пользователя оставлены код `~/projects/remote-hub` и pass-записи.
- Cloudflare A-запись `remote.abuyunus.cc` осталась (токена нет) — теперь отдаёт 404.

## 2026-12-04 — rh-shell: click responsiveness

- Shade did ~6 blocking spawns (bluetoothctl show, nmcli radio/wifi list, wired, signal, swaync) every 400ms in the UI thread; heavy block moved to every 2s and a 3s `hold` stops stale backend values from overwriting a just-toggled state.
- Optimistic updates: VPN now flips immediately; theme switches the shade palette instantly and writes /tmp/rh-shell-theme-hint so the bar recolors immediately (theme-apply catches up later).
- Bar reads panel_open every 250ms (was 1s) for the shade-open highlight.
- Deployment note: running services keep the old binary until `systemctl --user restart rh-shell-bar rh-shell-osd`.

## 2026-12-04 — rh-shell: OSD, layout, volume %, picker toggle

- OSD (`rh-shell osd`, systemd user unit): 340x76 bottom-centre overlay, 1.3s, volume 0-200 (yellow <=100, orange above), mic (red/gray when muted), brightness; triggered by `pactl subscribe` + sysfs brightness poll; input-transparent and invisible when idle.
- Bar: layout indicator (aqua, click = `swaymsg input type:keyboard xkb_switch_layout next`) and volume percentage next to the speaker.
- Picker: single-instance toggle via per-display pidfile — pressing $mod+d twice now closes instead of stacking (verified 1 -> 0).
- Both bar and OSD restart on resume via swayidle `after-resume`; services enabled.
- Next for the "full shell": own notification daemon (replace swaync) and clipboard panel (replace rofi+cliphist).

## 2026-12-04 — TMS-lite local (no commit)
- Backend Fleet/Order/Trip + migration AddTransportFleetTms; local oz_jira_db drop+update.
- Angular CRM tabs Orders/Trips/Fleet; create order from Done deal.
- API :5076; empty DB after rebuild (re-login/recreate org).

## 2026-12-03 — lag root cause: TLP stuck in powersave

- "Everything lags" was not the shell: on AC, CPU was `powersave`/EPP `power` (TLP profile balanced) despite platform_profile=performance. kitty cold start 340-420 ms; after `sudo tlp start` -> performance, 110-121 ms.
- Fixed the shade's profile action: /usr/local/bin/platform-profile-set now also writes scaling_governor + energy_performance_preference (performance / powersave+balance_performance / powersave+power), so eco/balanced/performance actually change the CPU state.
- Killed an 8-hour orphan `sway -c /tmp/qsway/config -d` + its swaybg (0% CPU but a second compositor on the GPU).
- rh-shell bar polling trimmed: fast loop 1s (was 500ms), dnd and default-route lookups moved to the 5s block; bar CPU ~1.7%.

## 2026-12-03 — rh-shell: alignment/waybar/binds fixes

- Bar right group was not flush right: the right row defaulted to Fill width inside its Fill container, so it sat at the start of its share. Fixed with `row(right).width(Length::Shrink)` (cluster now ends at 1901, clock centre at 959.5).
- Workspace numbers were pinned to the top of the cell; centred again via Space-fill rows.
- Duplicate bar surfaces (stray `rh-shell` with no args, waybar from theme-apply) made the bar look misaligned; added a single-instance guard (`/tmp/rh-shell-bar.pid`, alive check + kill) in bar::run.
- theme-apply was killing and restarting waybar on every theme change; now it only starts `rh-shell bar` when the bar is not running. Commit also in dotfiles (`scripts/.scripts/theme-apply`).
- $mod+d/$mod+Shift+d/$mod+Shift+w were running "unknown command": the apps/run/wall arms were lost in the main.rs rewrite. Restored; verified Super+2 and $mod+d.
- Shade section headers got the same 14px inset as list rows; slider values end at the same right edge.

## 2026-12-03 — quran-reader: макет docs/quran-ui.html перенесён в iced

- Токены/размеры взяты из макета: dark/light палитры, Inter (Regular/Medium/SemiBold TTF в data/fonts), страница H-56 с тенью, топбар 52, панель 440, drawer 400, палитра 720 (top 16%), настройки 470, edge-вкладка 24×72 слева по центру, прогресс 2px, подсветка acc-a с радиусом 4 и hover-кольцом.
- Арабский в панели 33/2.25 (Amiri); перевод 18, тафсир 16; заголовки 18/600, подписи 12 uppercase; иконки canvas 20px (eye/list/…).
- Убраны скроллбары у панели/списка (прозрачный rail), палитра без скролла (clip).
- Проверено в изолированной headless sway (1600×1000): чтение, панель 2:255, drawer, палитра, настройки, светлая тема.
- Окно просит maximized; в sway — workspace 4/fullscreen на время проверки.

## 2026-12-03 — rh-shell: spec overhaul (A/B/C/D)

- Glyphs are fixed boxes with em-sized line boxes (`ui::icon`), labels share a left edge; nf-md-* only, codepoints dumped from the TTF with fontTools; runtime cmap check logs missing glyphs.
- Sizes per spec: bar 16px text / 20px glyphs / 20px tray; entry padding 10, gap 14; shade 480 (content 448), tiles 146x60 (3) and 222/221 (2), sliders 44 with 32px mute and custom canvas track (6px, 8x20 handle, 100% tick), battery bar 8, profile 148x36, lists 32, power 84x52.
- Shade is a full-screen overlay with a transparent backdrop (click-away), keyboard Exclusive; Esc/status-cluster close. Verified clicks and Esc on the real session.
- State: wired/wifi/offline, bt devices with connecting/battery, volume/mic 0-200, dnd via swaync, profile via platform-profile-set, power arming with 3s timeout.
- `RHS_DEMO=wifi|wired` fakes states for docs/shots/*.png.
- Still missing: Tab focus, wheel on sliders, inline Wi-Fi password, tray DBusMenu, dashed connecting underline.

## 2026-12-03 — rh-shell: scale + wired network

- Scale up: bar font 16, tiles 62 high (icon 19, title 15), list rows 32, sliders 46 with 36px icon buttons, power 52.
- Shade height is computed at launch from the row count (`588 + 32*(net+bt)`), so no dead space when few devices; power row sits at the bottom.
- Network section adapts: wired -> "NETWORK / Wired connection 1 / IP", wifi -> "WI-FI" list; bar entry icon switches to ethernet (F0E8) when the physical uplink is wired, wifi glyph only on wifi; primary_iface ignores tun/wg.
- Battery shows "Full" at 100%.

## 2026-12-01 — IA: одна навигация, Linear-shell

- Сайдбар/шторка — единственная навигация: поиск, «Сегодня», граф, дерево, «Настройки»; создание `+` в шапке сайдбара/шторки.
- Топбар: меню/назад + заголовок (на десктопе хлебная крошка) + `⋯`. Поиска, плюса, настроек, графа и режимов там больше нет.
- Свойства: заголовок 48dp и видимая кнопка панели в топбаре на обеих платформах; на телефоне открывается шторкой справа.
- Дубли убраны: настройки только в сайдбаре (в палитре — как команда), граф только в навигации, `+` только в навигации.
- Мобильное: back в поиске/графе/настройках, клавиатура закрывается при уходе, шторка 86% с тёмным скримом, press-подсветка.
- Редактор: 15px sans, 24dp поля, иконки в тулбаре, accent-ссылки, пустое состояние.
- Поиск: папка у каждого результата, замена спрятана, «Найдено: N».
- Настройки: без tree-тумблера, сегментированная тема, хоткеи сохраняются на blur/Enter.
- Коммит `bea5496`. На телефоне в `settings.toml` остались legacy-поля синка/AI с токеном GitHub — UI их не показывает; токен стоит отозвать, если синк не нужен.

## 2026-12-01 — UX: один overflow вместо разбросанных кнопок

- Топбар: меню / заголовок / поиск / `⋯`. Режимы (чтение/правка/исходник), новая заметка, палитра, граф, свойства и настройки — в меню `⋯`.
- Телефон: без таб-бара и без сегментов режимов; Live Preview по умолчанию, кнопка «Править» появляется только в чтении/исходнике.
- Шторка: в шапке только граф и `+`, ниже дерево, внизу «Настройки». Убраны поиск в шторке, футер-экшены и плюсы у каждой папки.
- Панель форматирования сокращена до 9 частых действий + `⋯` (палитра).
- Проверено на телефоне: топбар из 4 элементов, overflow-меню, чистая шторка, короткий тулбар.
- Коммит `7ae7a69`.

## 2026-12-01 — graphite + sans UI

- Дефолтная тема gruvbox заменена на graphite: нейтральные графитовые поверхности, приглушённый текст, один индиго-акцент, hairline-бордеры. Старый theme.toml мигрирует автоматически.
- UI переведён с mono на пропорциональный sans; mono остался для кода, хоткеев и блоков кода. Заметка уже была sans.
- Меню в топбаре — ghost-иконка без рамки; мобильный таб-бар убран (одна заметка, `+` в топбаре), вкладки только на десктопе.
- Поиск без рамки, футер без разделителей, системные иконки статус-бара следуют теме (в light не белые на белом).
- Проверено на телефоне в light и dark; theme_mode возвращён в system.
- Коммит `d697749`.

## 2026-11-30 — стабильный заголовок, вырезан sync/AI

- Причина «глитча» названия: оптимистичный save пересчитывал title из body на каждом дебаунсе (raw `titleOf` против `clean_text`), вкладка/топбар прыгали. Убрал optimistic `replaceItem`: текст в редакторе мгновенный, а список/вкладка обновляются только после реальной записи. Вкладки фиксированной ширины 140dp.
- Из UI убраны sync, GitHub, git remote, AI, import; настройки = Интерфейс / Клавиши / О приложении. Сайдбар без статуса синка, старт без pull/push. Бэкенд-модули оставлены для плагинов.
- Во время тестов случайно дописал «г л 8 8 7» в заметку «Buy milk and bread» (тапы по клавиатуре) — файл восстановлен.
- Проверено на телефоне: при вводе 3 строк заголовок «UI test» не меняется.
- Коммит `cc08f32`.

## 2026-11-30 — теги, daily note, фокус

- Свойства: теги редактируются (поле через запятую, сохранить/отмена), FFI `set_tags`.
- Палитра: «Сегодняшняя заметка» → `notes/daily/YYYY-MM-DD` (FFI `today_date`).
- Новая заметка сразу в фокусе, заголовок выделен — печатаешь поверх «Без названия».
- Проверено на телефоне: палитра с хоткеями и fuzzy, пустое состояние, создание заметки с фокусом, редактирование тегов.
- Тестовые пустые заметки удалены локально и с GitHub.
- Коммит `7d85ec6`.
- Осталось: plugin API (ABI не выбран; рекомендую Lua), затем чат/задачи/напоминания плагинами; math/footnotes, таблицы в Live, canvas/workspaces/шаблоны, пресеты темы; Android widget/QS/share-target, фоновый sync.

## 2026-11-30 — Linear polish pass

- Взял из Linear: оптимистичный UI (заголовок/текст сразу, диск и git в IO под мьютексом), палитра из шторки + fuzzy + реальные хоткеи справа, стрелки/Enter в поиске, лёгкий hover на строках/тулбаре/результатах, пустые состояния с действием.
- Не стал тащить: J/K-навигацию (конфликт с вводом), peek-панель, breadcrumbs, физику графа, смену gruvbox на нейтральную палитру — это ломает текущую айдентику; можно добавить пресетом позже.
- Телефон заблокировался до финального скриншота; сборка, desktopTest и cargo зелёные.
- Коммит `924acf8`.

## 2026-11-30 — статус вместо тостов

- Убраны всплывающие тосты поверх интерфейса. Статус теперь — тонкая строка под вкладками: раздвигает контент, ничего не перекрывает, автоскрытие 3.8 с.
- Удалён full-screen overlay и composable Toast.
- Коммит `45cbc6e`.

## 2026-11-30 — убрана нижняя панель на телефоне

- Нижняя навигация Файлы/Поиск/Граф/Настройки убрана: дублировала сайдбар и ела место. Эти разделы остаются в шторке и палитре.
- Панель форматирования теперь видна только когда редактор в фокусе (клавиатура открыта); в остальное время заметка на всю высоту.
- Коммит `d83817a`, проверено на телефоне.

## 2026-11-30 — граф и поиск

- Граф связей: заметки по окружности, рёбра из `[[ссылок]]`, подписи-кнопки открывают заметку, счётчик заметок/связей; доступ из сайдбара, палитры и нижней навигации.
- Поиск: отдельный экран, запрос или `#тег`, результаты со сниппетами строк, клик открывает заметку; клик по тегу в заметке ведёт в поиск.
- Replace all с двухшаговым подтверждением: проходит по всем заметкам, `updateBody`, показывает число изменённых.
- Нижняя навигация: Файлы / Поиск / Граф / Настройки.
- Проверено на телефоне: граф (10 заметок), клик по узлу, поиск «milk» (3 заметки), открытие результата.
- Коммит `e727c49`.
- Дальше: плагины (сначала решить ABI: WASM/Lua/JS) или ещё core-фичи (daily notes, шаблоны, сноски, math).

## 2026-11-30 — вкладки, картинки, live-таблицы

- Вкладки как в Obsidian: несколько заметок, `×` закрыть, `+` новая, активная подсветка; состояние в App, не в core.
- Картинки: `![[local.png]]` и `![alt](url)` рендерятся в «Чтении»; локальные читаются через новый FFI `read_attachment` (Store::read_relative, запрет `..`), внешние качаются по URL; в Live — `🖼 имя`, внешняя без загрузки — кликабельный placeholder.
- Live-таблицы схлопываются в `Колонка · Значение`, разделитель скрыт; в «Чтении» — сетка.
- Исправлены: `***bold italic***`, алиасы `[[Note|alias]]`, вложенные списки с отступом, callout с остатком текста.
- Проверено на телефоне: вкладки (открытие/закрытие), картинка 600×300, таблица, callout, вложенный курсив.
- Коммит `05bcc5e`. Тестовая заметка `01J…02` и `local.png` удалены локально и с GitHub.
- Дальше: граф связей, поиск с сниппетами, затем plugin API.

## 2026-11-30 — Obsidian parity: links, tables, toolbar

- Скачал Obsidian 1.15.1 AppImage в `/tmp/opencode`, распаковал без окна: `resources/obsidian.asar` (24 МБ), `app.js` 3.3 МБ. REA CLI `analyze-javascript-application` прогнал structure-only, Evidence в `/tmp/opencode/obsidian-app-evidence.json`.
- Из артефакта вытащил 76 `editor:*` команд (toggle-bold/italics/code/highlight/strikethrough, insert-link/wikilink/table/codeblock/callout/footnote, toggle-checklist-status, set-heading-1..6, follow-link, toggle-source и т.д.) — используем как чеклист паритета.
- Редактор: вложенный inline-markdown, внешние ссылки/голые URL открываются в браузере (expect/actual), wikilinks с алиасами и `#разделом`, backlinks по цели ссылки, code fences с языком, HR, callout-заголовки, `%%комментарии%%`, таблицы в чтении, картинки как `🖼 alt`.
- Телефон: панель форматирования над клавиатурой (B/I/S/H/код/[[ ]]/ссылка/тег/H1/списки/чек-лист/цитата/блок кода/таблица/разделитель/сноска); палитра команд получила форматирование.
- Хоткеи: палитра Ctrl+P (старый Ctrl+K мигрирует), Ctrl+K ссылка, Ctrl+Shift+K wikilink; автосейв при потере фокуса.
- Коммит `a30776b`.
- Телефон отвалился от adb перед финальной проверкой toolbar/таблиц; APK собран. При подключении: `adb install -r composeApp/build/outputs/apk/debug/composeApp-debug.apk`.
- Окна на ноуте после указания не открывать не запускались; проверка только сборкой и unit-тестами.
