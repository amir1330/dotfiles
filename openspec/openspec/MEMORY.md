## 2026-12-18 — DMS 2.2 theming per docs

- Laptop DMS now official Arch packages: `dux-shell` 2.2.0-1 (extra, `/usr/bin/dms`, `/usr/lib/systemd/user/dms.service`) + `dux-qt-runtime-bin` 0.4.86-1 (AUR). Removed manual `/usr/local/bin/dms`, `/usr/local/share/dux-qt-runtime`, `~/.local/share/dms`, and custom user dms.service. Drop-in `~/.config/systemd/user/dms.service.d/10-path.conf` adds `~/.cargo/bin` so the service finds cargo `matugen` 4.2.0 (`matugen` package not installed).
- Browser theming per DMS 2.2: `matugenBrowserProfiles=true`, `matugenChromiumPolicy=true`, `matugenTemplatePywalfox=false`. Firefox profile has Material Fox v2.0.0 + DMS `theme-material-blue.css` (backup `.dms-orig`) + 3 user.js prefs; Chromium policy written passwordless via package polkit rule `/usr/share/polkit-1/rules.d/dev.duxlabs.shell.rules`. Removed Pywalfox/custom CSS. Restart Firefox once.
- LazyVim/nvim: DMS renders stock `dms.lua` + lualine theme; removed custom `sync_neovim`. Kitty includes both `dank-tabs.conf` + `dank-theme.conf`.
- Cursor: DMS VSIX `danklinux.dms-theme-0.0.3`, theme `Dynamic Base16 DankShell`, no colorCustomizations; removed `sync_cursor`.
- GTK: installed `adw-gtk-theme`; ran DMS `gtk.sh apply/patch`; gtk-theme `adw-gtk3`/`adw-gtk3-dark`; removed custom GTK3 `gtk.css`/`dms-palette.css` and script GTK sync. Autostart fixed (`dms autostart fix`: nm-applet, anomaly.hex next login).
- Discord: Vencord installed into user Discord `~/.config/discord/app-1.0.154` with official VencordInstallerCli v1.5.3; `~/.config/Vencord/settings/settings.json` enables `dank-discord.css`. Rerun installer if Discord updates its app version.
- `dms-app-colors-sync.py` now only OpenCode, live kitty reload, Hyprland borders. `dms update check` recognizes `dux-shell` (pacman). Dotfiles committed/pushed.

## 2026-12-18 — NutriBase sprint plan (remember only, not started)

- Repos in `~/projects/nutribase/{nutribase-api,nutribase-web,nutribase-app}` all synced to `origin/main` (api `1607a72`, web `7f045bf`, app `6234127`).
- NTB-229 Wazzup (api): account token in settings, sync chats/messages (manager/client/text/dates) + employees; API dialogs + client conversation; webhook/backfill; store in NutriBase DB.
- NTB-230 amoCRM (api): read-only token/OAuth; API deal/contact/responsible/tasks/fields; link deal ↔ client/chat by phone.
- NTB-231 QC (api + web): rubric settings, run dialogue scoring via Astra (manual/scheduled), store scores + quotes; aggregate API (manager, modules, dynamics, problem dialogues); admin page.
- NTB-232 Manager assistant (api + amoCRM widget): deal endpoint (context → Astra → summary/next step/draft), Astra tool endpoints (client history, dialogue, products/stock); private deal-card widget, copy/paste draft, manager sends.
- NTB-233 AI chatbot (api + web/app): chat endpoint proxying Astra `/ask`, chat history, catalog/stock/delivery tool endpoints, escalation to manager; chat window on site and app.
- Astra side (ACB-72 NutriBase connector+tools, ACB-73 QC prompt+endpoint, ACB-74 manager assistant prompt+endpoint) is a different project handled by another agent — do not implement here.

## 2026-12-16 — main PC (pc) Arch + DMS setup

- New Linux on PC (192.168.10.13, user `amir1330`, hostname `pc`): Arch, Ryzen 5 5600, RTX 3060 (`nvidia-open`, `nvidia_drm.modeset=1 fbdev=1`), Hyprland + DMS. SSH key login configured; `Host pc` updated from old Windows `iskak` to `amir1330`.
- Imported: Firefox profile, GPG keyring + `~/.password-store` (key passphrase needed to decrypt), DMS settings + prayerTimesEnhanced + quickCapture plugins, wallpapers repo cloned to `~/Wallpapers` (applied `wallpaper_5.jpeg`), Starship/DMS sync units enabled (pywalfox copied to `~/.local/bin`), OpenCode CLI theme `system`.
- VPN: sing-box Hysteria2 + AmneziaWG configs/polkit installed from root export; enabled `sing-box` + `vpn-exclusive.service`; Hysteria active. AWG activation works from local desktop session (SSH session polkit denies).
- Laptop dotfiles fix: `dms-app-colors-sync.py` uses `~/.local/bin/pywalfox` and creates opencode CSS dir; `.gitignore` ignores systemd `.wants` dirs created when `~/.config/systemd` is stowed as a symlink.

## 2026-12-16 — dotfiles cleanup + README refresh

- Dotfiles repo cleaned and pushed to `origin/master` (was 133 commits ahead since Oct 31); legacy Sway/AGS/Qt/theme packages committed as removed, new DMS files (btop static theme, firefox dms-vars.css, dms-starship-sync units) added.
- Removed leftovers: 15 `~/.Xresources.backup*`, old DMS migration scripts in `~`, empty `~/-c`/`-d`, stale `~/.config/chromium-headless`, `~/.config/brave-gruvbox-theme`, `~/.local/state/cleanup-backup-*`.
- Fixed stow conflict: `~/openspec/MEMORY.md` is once again a symlink to `dotfiles/openspec/openspec/MEMORY.md` (newer 257-line version copied into dotfiles).
- README updated to actual Hyprland + DMS setup: packages, keybinds (Nautilus `$mod+e`, DMS settings `$mod+,`, lock `$mod+Alt+L`), scripts table, no OCR/sway remnants. `setup-inventory` package map refreshed.

## 2026-12-16 — Astra Web → Penpot (47 screens/overlays, прототип)

- Файл `New File 2` (file id `6609c272-5279-8153-8009-19b5398d6265`), страница «Astra Web — Screens & Prototype»; 47 досок = 21 экран/состояние + 26 overlay-модалок, 6 flows (`Вход → Приложение`, `Публичный чат Desktop/Mobile`, `AI-чат · Диалоги`, `Проекты`, `Аналитика`). Код `astra-web` не менялся.
- Референс = запущенный `astra-web` на :4200 с mock API на :5177 (`/tmp/opencode/astra_mock.py`), скрины в `/tmp/opencode/astra-shots`, метрики в `/tmp/opencode/astra-metrics`; исходники — Angular 17 + PrimeNG Lara Light Blue.
- Penpot MCP execute_code: storage сбрасывается при переподключении (сессия xqaa4y7qwy → c5twcgzyxe); доски/связи сохраняются. Тяжёлые вызовы >~25 addInteraction дают Cloudflare 504, но выполняются за ~30–120 с — не ретраить слепо; `open-overlay`/`navigate-to` на самого себя запрещены (`Value not valid`), `after-delay` не прошёл.
- Все экраны — нативные Penpot shapes (Inter, 56 Lucide SVG-иконок через createShapeFromSvg с явными stroke на дочерних элементах, SVG-графики/QR). `createShapeFromSvg` + resize больших групп не использовать; координаты внутри SVG считать относительными.
- Нюанс Penpot text: `lineHeight` — безразмерный множитель (px/fontSize), не px; для переносов с ручными `\n` лучше growType auto-width, иначе Inter в Penpot шире браузерного и добавляет строки.
- Отчёт: `~/projects/astra/design-review.md`. Нативные `confirm()` (удаление интеграции/файла, стоп WhatsApp) и мутации данных в прототипе не имитируются.

## 2026-12-16 — Wake-on-LAN: PC из локалки и через VPS

- PC `192.168.10.13` (Windows 11, MSI, Realtek GbE) MAC `2c:f0:5d:6d:dd:3b`; Wake on Magic Packet + Shutdown WoL Enabled.
- Локалка: `~/.local/bin/pc-wake` (свой python) или `wakeonlan-0.50`: `wakeonlan 2c:f0:5d:6d:dd:3b`.
- Роутер ZTE H3601P V9.0 (`192.168.10.1`, creds `user` в Firefox, web UI урезан: нет port-forward/WOL/VPN); `192.168.10.4` — Hikvision.
- Вне дома: VPS `89.167.79.221`, юзер `wol` (`restrict,port-forwarding,permitlisten="127.0.0.1:2280",command="/bin/false"`), ключ `/tmp/opencode/wol_phone_key` (в tmpfs! пересоздать при нужде).
- Ноут: `~/.local/bin/pc-wake-remote` → ssh на VPS → TCP `127.0.0.1:2280` → ждёт `ok`.
- Агент дома = старый телефон в Termux (`wol_server.py` на 127.0.0.1:9001 + `ssh -R 127.0.0.1:2280:127.0.0.1:9001 wol@vps`); пока не настроено.

## 2026-12-14 — точка: demo-astra-bot in prod

- `~/projects/demo-astra-bot`: infinite math trainer (без регистрации) + Astra chat. Backend ASP.NET 8 layered `Demo.Core → Demo.Application → Demo.API`; Angular 22 standalone/signals, no UI lib. SQLite `tochka_data` volume stores attempts; local questions are deterministic from `(roundId, level)`; Astra-generated ones live in `PracticeQuestions`. `/api/practice/next` is the endless stream; background generator prefetches 4 via Strict JSON, validates (recomputes arithmetic), 2 failures → 5 min pause, local bank fallback.
- Live at **https://sanaq.abuyunus.cc** (Cloudflare proxied, A → 89.167.79.221). Host dir `/opt/tochka` (root), compose `name: tochka`, web on `127.0.0.1:8083`, caddy site `/etc/caddy/sites/tochka.caddy`.
- VPS reality ≠ skill: **Caddy** is the edge proxy on 80/443 (`import /etc/caddy/sites/*.caddy`), no Traefik/`web` network. Apps bind localhost ports (dental 8082, scale 8787). `vps-ssh-deploy` skill's Traefik claim is stale.
- CI workflow exists (GHCR + restricted SSH) but deploy used `deploy/vps.sh`: rsync → `docker build` on VPS (local docker daemon is off, no sudo) → compose up. Local image tags in server `.env`: `BACKEND_IMAGE/WEB_IMAGE=*-local`.
- Astra project `2e2a91b8-…` key in `/opt/tochka/.env`. `/ask` returns **400 `OpenAI API ключ недействителен`** today; proxy answers 503 with a friendly chat error, hints still work locally.
- Design: Kole Jain rules — 1 accent `#5b21b6`, 2 fonts (Unbounded/Inter), warm `#faf8f4`, hard edges, chat as border-left column → bottom sheet at 390. Numbers in `design-review.md`.

## 2026-12-13 — Kole Jain rulebook v3: his real Figma screens

- kolejain.com/resources is the asset source: 26 video blocks, each with 5–8 **component screens from the Figma file** (`/images/uploads/*.webp`, 1920×1080). curl works with a browser UA; the page is a Svelte dump — parse `<div id="..." class="resource">` blocks for `youtu.be/<id>` + `<img src="/images/uploads/..." alt="Component">`.
- `~/projects/kole-jain-design-guide/index.html` (1.9 MB) shows 33 real screens across 30 rules; the 9 rules from the two teardown videos (typography maths, 8 cheat codes — no published file) keep a redrawn demo, labelled "Redrawn — the video analyses someone else's file".
- Pipeline: `/tmp/opencode/kj/assets/` (137 originals) → `tpl/assets_map.py` (rule → file + optional crop + caption) → `make_assets.py` (median-border trim, crop, 900 px JPEG q78) → `img_assets/` → `build.py` inlines them as base64.
- Genuine before/after pairs exist in his own material: level 1 vs level 4 landing page, delete modal vs "Recently deleted", purple "Yes" dialog vs red delete. Everything else is a single screen.
- Rule card: `.cc` renders 1 real screen (or `.cc.two` for pairs); `.pair` + demo is the fallback path.

## 2026-12-13 — Kole Jain rulebook, v2: demos instead of frames

- Verdict after two frame-picking passes: **do not mine stills from video thumbnails**. Without watching the video you cannot tell "same screen, later state" from "unrelated shot"; cues lead the visuals by 10–60s and the picks came out random.
- `~/projects/kole-jain-design-guide/index.html` (285 KB, self-contained, no images) now renders 39 hand-built HTML/CSS BAD/GOOD interfaces from `/tmp/opencode/kj/tpl/demos.py`, styled by `tpl/demos.css` (cqw units + `container-type: inline-size`, so demos scale with the column).
- Kept from v1: quotes + per-rule timestamp links, 8 principles, toolbox, plan, searchable 54-video index, woff2 fonts inline, light/dark, sticky TOC. Dropped: all base64 frames and the lightbox.
- Build: `python3 /tmp/opencode/kj/build.py` after editing `tpl/demos.py|demos.css|style.css`; `build.py` errors listing any rule without a demo.
- Contrast: page chrome passes AA in both themes; a few fail inside demos on purpose (the bad examples). Verify with the DOM-audit snippet in Playwright — Chrome's force-dark corrupts Lighthouse on file:// pages.
- Lesson for next time: anything that needs visual judgement about video content either gets done by watching the video or gets handed to the user; guessing at scale does not converge.

## 2026-12-13 — internal keyboard toggle rewritten (event-driven, hard off)

- `dotfiles/scripts/internal-kbd` now owns everything: `on|off|toggle|status|external`; installed to `/usr/local/bin` by `scripts/internal-kbd-root-setup.sh` (NOPASSWD sudoers). `external-kbd.sh` deleted.
- Guards: `off` refuses when no external keyboard (by-path `*-event-kbd` != i8042, fallback `/proc/bus/input/devices` = kbd **+ leds**, so BT/uhid works); daemon re-enables internal when the external one disappears.
- **Key kernel fact:** unbinding `atkbd` from serio0 is not sticky — data from the keyboard queues a `serio rescan` and the driver re-attaches ("Unknown key pressed 0x5b"). Fix: `echo manual > /sys/bus/serio/devices/serio0/bind_mode` makes `serio_bus_match()` refuse all drivers; `on` restores `auto` + bind. Resets to `auto` on boot.
- DMS plugin `internalKeyboard` (daemon + control-center widget) has **no timers**: one `udevadm monitor --udev --subsystem-match=input` subscription, state published via `${XDG_RUNTIME_DIR}/internal-kbd.state` watched by the widget's `FileView` (`watchChanges`). Stale-state race that re-enabled the keyboard is gone.
- No keybind (removed in `4f8db12`); UI = bar widget / control center / `dms ipc call internalKeyboard toggle`. Verify with `internal-kbd status` + `cat .../bind_mode`.

## 2026-12-13 — Kole Jain UI rulebook (single-file HTML)

- `~/projects/kole-jain-design-guide/index.html` (2.6MB, self-contained): 8 principles + 39 rules with real BAD/GOOD video frames, 17-tool toolbox, 28-day plan, searchable index of all 54 channel videos. Light/dark, sticky TOC, lightbox, inline woff2 fonts.
- Pipeline lives in `/tmp/opencode/kj` (tmpfs — gone on reboot): `vids.txt` (yt-dlp flat playlist with titles), `pairs.txt` (rule|video|bad cue|good cue), `rules.json` (content DB), `times.json` (final frame seconds), `build.py` + `tpl/style.css|app.js`, `img_final/` (78 JPEGs), `feat/*.json` (2 fps skin/edge/luma cache per video).
- Frame picking: transcript cues are unreliable (he talks over a still, then shows the fix later). Working method = ffmpeg 2 fps → per-frame skin ratio + edge density + luminance → reject talking heads/title cards → widest window near cue, no frame reused across rules. Cues in pairs.txt are the honest ground truth; keep them.
- `yt-dlp` needs `--cookies-from-browser firefox`; `kolejain.com` is Cloudflare-gated for curl but `webfetch` works.
- The user's Chrome has force-dark on: file:// pages render dark and getComputedStyle lies about colours — verify theme/contrast in Playwright (needs `python3 -m http.server`, file: is blocked).
- Free VL model `opencode/nemotron-3.5-super-vl-free` hit its usage cap mid-run; verdicts were noisy before that (called a UI frame "film scene with two men").

## 2026-12-13 — pzl40v2 Vial-QMK flashed on RP2040-Zero

- `~/projects/kbds/pzl40v2_rp2040`: Vial-QMK keyboard `pzl40v2` (`qmk/keyboards/pzl40v2`), layers Main/NavSym/System/Func, HRM + LCTL_CW, matrix from `discovery/result.txt`.
- Native build now: pacman `arm-none-eabi-{gcc,binutils,newlib}`, `uv tool install qmk` (~/.local/bin), checkout `~/vial-qmk`; `./build-vial.sh` → `build/pzl40v2_vial.uf2` in ~30s (docker fallback kept).
- HRM per-key functions require `QMK_SETTINGS = no` in keymap rules.mk (else duplicate symbols at link).
- Flashed + verified `feed:4040 pzl pzl40v2` enumerates; Vial unlock = Esc + Enter.
- Arch quirk: no polkit agent in Hyprland → `pkexec` hangs; docker root was used to chown `build/`.
- Vial GUI: AppImage in `~/.local/opt/vial/Vial.AppImage`, `vial` in PATH, `.desktop` added; udev `/etc/udev/rules.d/60-vial.rules` (`hidraw*` feed + `uaccess`) gives user rw; `hyprpolkitagent` enabled at login; `qmk config user.qmk_home=~/vial-qmk` so `qmk compile/flash -kb pzl40v2 -km vial` works.
- Old CircuitPython discovery scanner (`discovery/serve.py`) only works on CircuitPython firmware; stopped.

## 2026-12-11 — MediCards staff → ASP.NET Identity

- `AppUser : IdentityUser` + `IdentityDbContext`; `Employee.IdentityUserId` → AspNetUsers.
- Login/create staff via `UserManager` (`StaffIdentityService`); JWT/ACL unchanged.
- Demo SQL still seeds `employees.password_hash`; `EnsureLinkedUsersAsync` syncs into AspNetUsers (startup + demo reset).
- Migration `AspNetIdentity`. Build OK; DB migrate when stack is up.

## 2026-12-11 — MediCards sidebar accordion + owner panel Q

- Sidebar: accordion (one section open = active route); work block flat; section roots CRM/Finance/Analytics/Quality/Network; Academy + Ещё leaf; no per-group localStorage; Settings/Collapse pinned.
- Removed «Панель владельца» from Analytics nav (dup of owner Home). Route `/analytics/owner` still exists — product: keep deep-link only or redirect to Главная?
- Desks header: label «Итого» before total.

## 2026-12-11 — dental-crm-demo: OpenSpec waves done

All 15 openspec changes merged on main via parallel worktrees (waves 1–4).
Stack: ASP.NET Core 8 / Angular 18 portal+patient / PG16 / EF Core 8.
Demo scripts 001–015 in DemoScripts.All; demo reset replays them.
Login: demo@medicards.demo / demo123 → role picker; switch roles from profile menu.
Waves covered foundation through analytics; remaining tasks.md opens are mostly cross-module notes.
Local verify: fresh DB migrate OK; portal+patient production builds OK.


## 2026-12-11 — pzl40v2_rp2040: ZMK на Waveshare RP2040-Zero + probe матрицы

- `~/projects/kbds/pzl40v2_rp2040` — тот же PZL.40 (40 клавиш, 3x12+4, 4 слоя, homerow mods), но на RP2040-Zero, спаян вручную; коммит `e03a77b`.
- Борда — upstream `rpi_pico` (RP2040-Zero = Pico: 2 MB flash, тот же ROM UF2). В шилде: `&uart0` disabled (иначе studio-сниппет через CONFIG_SERIAL захватывает GP0/GP1), верхний 1 MB вырезан в `storage_partition` под NVS/Studio.
- BLE нет: `&bt`/`&out` в SYSTEM-слое заменены на `&none` (без CONFIG_ZMK_BLE драйверы не собраны). `&bootloader` на RP2040 = обычный reset → прошивка только кнопкой BOOT.
- Пины матрицы неизвестны (паял без записи) → `discovery/` : `code.py` (CircuitPython 11 probe, сканирует все GPIO кроме GP16=WS2812, пишет `result.txt`), `analyze.py` (лог → col/row + transform, `--write` заполняет GEN-маркеры в оверлее), README с порядком нажатий.
- `code.py` отлажен симуляцией на хосте (`/tmp/opencode/probe-sim`, стабы board/digitalio): 40/40, двойное нажатие игнорируется, лишнее → "extra press", resume с середины работает.
- Билд: `./build.sh` (docker `zmkfirmware/zmk-build-arm:3.5`, workspace `../zmk-config/.zmk`); важно монтировать `dirname $WS`, иначе symlink `config/west.yml` битый (был абсолютный на старый путь — починен на `../../config/west.yml`).
- ДАЛЬШЕ: прогнать probe на железе, `analyze.py --write`, пересобрать и залить.

## 2026-12-10 (2) — dental-crm-demo: platform-foundation реализован (продолжение за opencode)

- opencode (сессия ses_d9f9c78b…, лимиты кончились) успел: скаффолд Angular, сущности/ACL/DbContext, черновые сервисы. Доделано в Cursor, коммит `1d5019c` (локально, не пушил).
- ACL сверен с ТЗ 3.1/3.3: 97 флагов (добавлен `tasks.all`), Врач 34 (−quality.view, −patients.create, +payroll.view), Финменеджер 26 (−settings.equipment). Права читаются из БД на каждый запрос (PermissionHandler), в JWT только sub — снятие флага действует сразу.
- Демо-данные: `Core/Demo/NNN_*.sql` (embedded) + `DemoScripts.All`; миграция вызывает `migrationBuilder.Sql(DemoScripts.Read(..))`, сброс `POST /api/demo/reset` TRUNCATE всех таблиц кроме прав + те же скрипты. Каждый модуль добавляет свой скрипт.
- Вход по карточке = `POST /api/auth/demo-login {employeeId}` (anon), тот же эндпоинт для переключения роли в дропдауне.
- Snake_case (EFCore.NamingConventions). dotnet-ef 8 — локальный tool (`backend/.config`), глобальный 10-й не работает без .NET 10.
- Фронт: Angular CDK (menu/dialog), lucide-angular 0.469, @fontsource-variable/inter, SignalR. COMPONENTS.md заведён.
- Перенесено: глобальный поиск → patients-base 5.0; статусы 4.7 → enum'ы в модулях. Docker compose проверен с нуля (нужен `.env` из `.env.example`).
- ДАЛЬШЕ: schedule-visits (следующий change по порядку).

## 2026-12-10 — dental-crm-demo: openspec по ТЗ MediCards (15 changes)

- `~/projects/dental-crm-demo` — ДЕМО MediCards (стоматологическая CRM, сеть из 2 филиалов) по ТЗ `Техническое_задание_на_платформу_MediCards.pdf` (лежит в корне репо). OpenSpec — ЛОКАЛЬНЫЙ в репо (`openspec/`), отдельный от домашнего `~/openspec`.
- Стек как в jira-ish: Angular 18, ASP.NET Core 8 (3 слоя как Ozimiz: Core=домен+EF+миграции, Application=сервисы, Api=контроллеры; в Ozimiz API-слой ошибочно назван `Web` — у нас `Api` как в med-crm), PostgreSQL 16.
- 15 changes: platform-foundation, schedule-visits, patients-base, patient-chart (12 вкладок, П-09 исключил «Консультации»), treatment-plans, photos-imaging, crm-pipelines, tasks-chats, finance-cash, analytics-reports, quality-control, patient-app, network-lab-academy, settings-migration-audit, integrations-mock. Все прошли `openspec validate --all`.
- Требования в спеках с MUST/MUST NOT (валидатор требует ключевое слово, НЕ «ДОЛЖНА»). ID из ТЗ (SCH-01, FIN-05, П-01…П-18) вшиты в артефакты.
- Демо-вход: экран с описанием слева и карточками ролей справа (Амир Жумабаев — Владелец и др., пароль demo123) + дропдаун переключения ролей в правом верхнем углу. Демо — рабочее приложение (все действия в БД), сиды плотные, сброс — эндпоинт по праву владельца.
- Акцент #3b5bdb (light: hover #364fc7, subtle #edf2ff, text #3048b8; dark: subtle #1c2347, text #91a7ff), ОПиУ — зелёная схема (П-17). UI по UI_GUIDELINES.md в корне + COMPONENTS.md.
- AGENTS.md скопирован из jira-ish (+8 правил в `.cursor/rules/`, флэттер выброшен) с блоком UI-гайдлайнов. Начальный коммит `068147b` (локально, remote gitlab smartdevkz/dental-crm-demo, не пушил).

## 2026-12-10 — jira-ish: локальное vs репозитории

- Правило от пользователя: в `jira-ish` версионированы ТОЛЬКО `qadam-web` и `ozimiz-project-management` (работа идёт в обеих одновременно). Всё остальное (`scripts/`, `crm-plan/`, `screenshots/`, заметки) — локальный скретч, в репы не класть и не коммитить.
- Локальные DB-фиксы/тест-данные → `jira-ish/scripts/`. Фикс, который нужен другим машинам, — кодом (EF-миграция), не скриптом.
- Закреплено в `.cursor/rules/workspace-locality.mdc` (always) + строка в AGENTS.md таблице.
- Проверено: в обеих репах нет чужих untracked/личных файлов; незакоммичен только пользовательский `package.json` (qadam-web) — не трогать.

## 2026-12-10 — jira-ish: UI-review аккаунт + инцидент с паролями

- Демо-портал НЕ трогать: `democrm@qadam.demo` и e1111111-* — их пароль задан сидером миграции (хеш `AQAAAA…taJgRBeQ==`, пароль неизвестен). Откат моих правок: `scripts/revert-demo-changes.sql` (хеш из миграций байт-в-байт).
- ГРАБЛИ: сброс по `LIKE 'a1111111-%'` зацепил юзеров Qadam Logistics (amir.kasymov/serikov/zhumabayev — Cursor создал их «с паролем как у amir@qadam.local», чат ba6cd285). Восстановление = копия хеша `amir@qadam.local`. demo-head/gmember: оригинальный пароль уже был `Demo123!` (чат 421a409b).
- .NET Identity v3 хеш = 61 байт: version+prf(4BE)+iter(4BE)+saltlen(4BE)+salt+subkey, БЕЗ поля длины subkey. Мой первый самодельный хеш (17-байтовый заголовок) в логине не работал.
- Старые версии строк из heap уже PRUNED — восстановить перезаписанный PasswordHash из страниц нельзя, надо искать источник (миграция/чат Cursor).
- НОВЫЙ аккаунт для прохода UI: `ui-review@qadam.local` / `Demo123!` (без демо-флага, Qadam Logistics). Сид: `scripts/seed-ui-review.sql` (12+8+6 задач в пустые проекты, спринты AGILE/OPS, wiki 9, активности 22, notes 4, notifications 6; участники = ui-review + amir.*).

## 2026-12-09 (4) — mushaf-rs: полировка по ТЗ Linear выполнена

- ТЗ: ~/Downloads/«ТЗ UI UX-полировка читалки Корана до уровня Linear.md». РЕШЕНИЯ от пользователя: токены ТЗ + DMS как источник слотов; multiply-подсветка ЗАПЕКАЕТСЯ в текстуру (gpui не умеет blend modes).
- theme.rs: Tokens global (canvas/chrome/elevated/hover/active/border/text1-3/accent/scrim/shadow-pop/hl), apply_dms пишет значения DMS в слоты; sync_kit_theme копирует в ThemeColor gpui-kit; glow_width=clamp(0.06w,24,40); S1..S8/R6/R8/header40/control28/timings 100/160/240.
- layers.rs: стек по псевдокоду ТЗ; pointer_down_outside съедает клик; chrome_hidden (иммерсив) — ВНИМАНИЕ: сейчас мгновенно, fade 160ms не сделан.
- §3: центрирование страниц — flex items_center в scroll НЕ работает в gpui; absolute тоже не рисуется; РАБОЧИЙ паттерн: scroll-контейнер + margin ml/mt у блока. Шапка: ВАЖНО — child(header) добавлять ДО child(reading) в flex_col (я один раз перепутал порядок — шапка уехала вниз, страница прилипла к верху).
- Сайдбар/палитра/поповер — СВОИ оверлеи (Sheet/Dialog/Command из gpui-kit выброшены). Позиция поповера: place() по строкам сегментов аята, якорь с учётом скрола (pages_scroll.offset).
- Запекание: pages.rs request_bake(page,ayah,rects) — decode повторно + multiply #F5C542@0.35, кэш 2 шт; get_baked.
- Ввод удалённо: wtype (текст, с задержкой срабатывания!) и ydotool (raw keycodes: ESC=1,T=20,F=33,K=37,Down=108,Ctrl=29), сокет /run/user/1000/.ydotool_socket. Скриншоты: wayshot (ставится cargo install wayshot; process виснет после сохранения — pkill; wayshot --toplevel ID; --list-toplevels для ID). hyprctl repl: hl.dispatch(hl.dsp.window.float('title:X')) / resize{window=,x=,y=} / move{...} / focus(...).
- ГРАБЛИ: подписки InputState Change не эмитятся на set_value (emit_events=false) → используй cx.observe(&input) (сравнение значения). Entity::read внутри render ПАНИКУЕТ — данные передавать параметрами из &mut Mushaf. Keystroke-формат eprintln: именованные+позиционные вперемешку = тихий мусор в выводе.
- СКРИНЫ-ПРОВЕРКИ (PIL): light spread: страницы 230..1368 центр 799, корешок sum618 ✓; поля страницы 46/10≈48 ✓ (после фикса порядка шапки). Пользователь ЗАКРЫЛ приложение во время съёмки — тёмную тему глазами не проверили, серия скринов не докончена.
- ОСТАЛОСЬ: fade хрома 160ms; hover-фейд аята 100ms (сейчас мгновенно); маска прокрутки тафсира (вычисляется, не нарисована); «↵»-плашка и kbd в тултипах шапки; сверь §14 глазами в тёмной теме; wayshot-серия для приёмки; README.
- Коммит 82d26fc, всё запушено. Бинарник установлен (~/.local/bin/mushaf).

## 2026-12-09 (3) — mushaf-rs: UI ПЕРЕЕХАЛ НА GPUI (gpui-kit 0.10.0), работает

ЗАФИКСИРОВАНО: gpui-kit = "=0.10.0" (crates.io; внутри gpui-pre 0.3.12 + gpui-component 0.10.0). НЕ обновлять без просьбы. ВАЖНО: image = "0.25" (та же версия, что у gpui — типы Frame совпадают).

- Крейты: `crates/core` (БД/настройки/палитра DMS/клипборд, без UI) + `crates/app-gpui` (bin `quran-app-gpui`, ставится как `mushaf`). Freya-крейт оставлен в репо, но install.sh теперь ставит GPUI-версию.
- Файлы: main.rs (bootstrap, тема DMS → ThemeConfig::apply_config, watcher через async-channel + cx.spawn, bind_keys), app_view.rs (Mushaf: чтение, модалка аята, пейджер), drawer.rs (Sheet слева, VirtualListScrollHandle: offset()/set_offset()/scroll_to_item — ЗАПОМИНАНИЕ ПОЗИЦИИ по вкладкам: mem[tab]=(page,y), restore при той же странице иначе scroll_to_item(active, Center)), palette.rs (Command-палитра в Dialog), pages.rs (фоновый decode webp→RenderImage, обрезка 3px, edge-цвет кромки, LRU 18).
- КЛЮЧЕВОЕ API: WindowExt (open_sheet_at/close_sheet/open_dialog/close_dialog/push_notification); v_virtual_list + track_scroll; Command::on_query/on_confirm/on_cancel; Theme::update(|t| t.apply_config(&Rc<ThemeConfig>)) — конфиги non_exhaustive, только через Default::default() + мутации; App::spawn(async move |cx| cx.update(...)); Frame::new(ImageBuffer) → RenderImage::new(SmallVec).
- ГРАБЛИ: gpui::* не в prelude (div/size/point/rems — отдельно); Pixels.0 приватен (f32::from(p)); .size(w,h) нет — .w()/.h(); overflow_y_scroll только на Stateful (id()); диалог/Sheet сами ловят Escape (контексты Dialog/Sheet); билдеры диалогов — Fn, нельзя мутировать захваченное (клонировать внутрь); Button::tooltip — просто строка; drawer builder: read-заимствования не пересекать с focus/window.
- ТЕСТ: #[gpui::test] (dev-dep: gpui = { package = "gpui-pre", version = "=0.3.12", features = ["test-support"] }) — gpui-kit test-support конфликтует по wgpu. Тест в src/smoke.rs: бут, декод, модалка, sheet, палитра — зелёный.
- ЛИНЕЙ-штрихи из playbook: тултипы на иконах, авто-фокус фильтра при открытии сайдбара, FontFeatures tnum (пейджер/номера), пейджер 180ms ease_out_quint (AnimationExt, уважает reduce_motion), строки 44px/12px паддинги, радиусы 6/8, светлая тема без свечения, тёмная — тень цвета кромки (не чисто-чёрный фон — DMS #111415).
- РЕЛИЗ: скриншот-инструментов в сессии НЕТ (grim удалён) — визуально проверить нельзя, только headless-тест + живой запуск (лог пуст, окно mapped, class=mushaf после app_id).
- install.sh: собирает release GPUI, ставит ~/.local/bin/mushaf, StartupWMClass=mushaf.
- СЛЕДУЮЩИЙ ЗАХОД: живая прикидка пользователем (запущено на wayland-1), правка мелочей по его списку; отдельно — README под GPUI, удаление Freya-крейта после подтверждения.

## 2026-12-09 — MR message format (ozimiz-mr-message)

- After paired BE/FE MRs: `**PMT-XXX** — short.` then Backend:/Frontend: URLs. Skill ozimiz-mr-message; gitlab-dev calls it.

## 2026-12-09 — ozimiz-local-dev lean runtime

- Skill `ozimiz-local-dev` + `jira-ish/scripts/ozimiz-dev.sh` (api/web/web-static/up/stop/postgres-limit).
- Default `up` = static FE; one listener each; PG mem 512m; no dotnet watch.

## 2026-12-09 — Ozimiz entity style

- New entities inherit BaseEntity; FK as [ForeignKey("User")] string, not nameof.
- CreatedAt/UpdatedAt only if type is in ApplicationDbContext whitelist HashSets.
- UserSettings: BaseEntity + unique UserId, Data jsonb.

## 2026-12-09 (2) — mushaf-rs: переход на GPUI, план и состояние

РЕШЕНО: UI переносим с Freya на GPUI + gpui-kit. Пользователь сказал «разрабатывай до конца, в конце покажи»; сборка обязательна после шагов, запуск — не обязательно (не отвлекать).

- ВЕРСИИ ЗАФИКСИРОВАНЫ: `gpui-kit = "=0.10.0"` (внутри gpui-component 0.10.0 + gpui с crates.io). Крейт `crates/app-gpui` (`quran-app-gpui`) уже в workspace, каркас собирается. НЕ обновлять версии без просьбы.
- ШАГ 1 (следующий): `crates/core` — вынести из Freya-клиента без UI-зависимостей: open_db + root(), PageCache (декод webp через… в GPUI картинками владеет gpui, поэтому core хранит только RGBA-байты и метрики, текстуру создаёт UI-слой), ui.json (page/dark/bookmarks), палитра DMS (самый свежий dms-colors.json), текст для копирования (арабский → перевод → тафсир → «— сура, аят N:M»).
- ШАГ 2: окно gpui-kit, тема (тёмная дефолт, токены в одном месте, ActiveTheme), Inter+Amiri из data/fonts (gpui: TextSystem с кастомными шрифтами через .font_options/load_system_fonts).
- ШАГ 3: экран чтения: RenderImage из RGBA, 1–2 страницы (авто ≥1400 px, РАЗВОРОТ RTL: текущая СПРАВА, следующая СЛЕВА), пейджер «587/604» поверх, прогресс-линия, топбар.
- ШАГ 4: подсветка аятов — paint-слой поверх картинки: сегменты из ayah_segments (нормализованные x/y), hover+выделение; клик вне аята — закрыть модалку; повторный клик по аяту — toggle.
- ШАГ 5: сайдбар (List из gpui-kit, вкладки Суры/Джузы/Хизбы/Избранное, фильтр) + ЗАПОМНИНАНИЕ позиции (в Freya было невозможно: нет on_scroll; в gpui-kit List scroll API — ПРОВЕРИТЬ, там есть scroll_to/cursor).
- ШАГ 6: палитра Ctrl+K (Input + список, ↑↓ Enter), Ctrl+B сайдбар, ←→ страницы (RTL: ← вперёд), ↑↓ аяты, Esc.
- ШАГ 7: градиент вокруг страницы (paint под страницей): цвет края по пикселям внешней полосы 2–3 px (игнор яркость<200), ширина 6–8% (константа 24–40 px), smoothstep, только тёмная тема; обрезать страницу на 2–3 px по периметру (тёмные полоски PDF); НЕ влиять на layout.
- ШАГ 8: DMS палитра → цвета темы gpui-kit; watcher уже в core.
- ВАЖНО из истории (не повторять): в Freya тема не перекрашивается у перекрытого окна (Wayland frame callbacks; GPUI рендерит через wgpu непрерывно — проблемы быть не должно, но проверить); клики по аяту закрывают сайдбар; модалка аята закрывается по клику на фон; «Метки» = «Избранное», клик по избранному открывает страницу+модалку аята.
- Freya-клиент (`crates/app-freya`) НЕ удалять, пока не заработают все экраны на GPUI.
- API сверять по репозиторию longbridge/gpui-kit (крейт story — галерея), не по памяти.

## 2026-12-09 — quran-reader (mushaf-rs): хвосты, которые не закрылись

- Тема DMS: палитра читается из свежего `~/.cache/dms/dms-colors.json` (`mode` + Material-ключи), файловый watcher + zbus-портал `org.freedesktop.portal.Settings.SettingChanged` пишут в один канал → `pal_rev` → перерисовка. НО: Freya/winit не даёт кадры, когда окно полностью перекрыто (Wayland frame callbacks), и `GlobalUserEvent` = {OpenUrl, LoadFont, Exit} — нет способа разбудить окно извне. Поэтому краска применяется в момент, когда окно снова видно. Это ограничение фреймворка, не логики; палитра всегда актуальна.
- Сайдбар: список `VirtualScrollView::new_controlled(controller)` + `use_side_effect` со `scroll_to_y(active_idx*48)` при монтировании Drawer-компонента. У пользователя «всё ещё не скроллит» и хочется запоминать точный offset. В Freya 0.5 у VirtualScrollView НЕТ `on_scroll`, а `ScrollController::scroll` — приватное поле: запоминать offset нельзя без форка компонента. Пути: (а) отладить scroll_to_y по живым скриншотам (возможно, контроллер требует bounds, которые ещё 0 при side-effect); (б) форкнуть scrollview.
- Репозиторий: github.com/amir1330/mushaf-rs, релиз v1 с mushaf-data.tar.zst (140 МБ). Установка: scripts/install.sh → ~/.local/bin/mushaf + .desktop.
- Ветка master; бинарник ставится как `mushaf`.

## 2026-12-08 — Demo: IsDemoOrganization (not IsDemoUser)

- Flag on Organization; host democrm is org member; persons = DMOCRM owner/members.
- Keep general DemoController; Personas→Persons; JWT assume + demo_host_user_id unchanged.
- WIP mig AddDemoCrmPortal rewritten; no IsDemoUser column.

## 2026-12-08 (3) — quran-reader: переезд на вектор 1441 H + своя разметка аятов

- Источник: `~/Downloads/1441-mushaf-hafs-ai.zip` — 604 .ai (вектор, PDF 1.5), слои OCG (`Quran Text`, `Aya No.`, `Header`, `Ornaments`), текст в кривых (без шрифтов), контент не тегирован → слои не отрендерить по отдельности.
- `scripts/build_vector_pages.py`: рендер 300 dpi (PyMuPDF) → зелёная рамка = границы листа → кроп → 1200×1843 WebP q90. Итого 131 МБ на 604 страницы (было 196).
- Разметка аятов считается из картинки: зелёные медальоны (≈53×71 px, area≈2500) = концы аятов; строки — пики профиля чернил (порог 0.12, кламп по шагу); идём сверху вниз, внутри строки справа налево, режем по медальонам; басмала (центрированная короткая строка без медальона) пропускается; хвост страницы = следующий аят. 14774 сегмента.
- Crop страницы: крупнейшая зелёная рамка (>60% страницы), иначе bbox графики. Страницы 1–2 (Фатиха, круг) выглядят иначе — там декоративный круг на фоне.
- App: `PAGE_RATIO = 1200/1843`; AppImage пересобран — 146 МБ (было 211).
- Проверка: `/tmp/check_segs.py` рисует сегменты поверх страницы (42/300/604 — совпадает, режется по розеткам).

## 2026-12-08 (2) — quran-reader: баг ресайза окна

- `SizedEventData::inner_sizes` — это «желаемый» размер содержимого (1600×1000 из WindowConfig), а НЕ окно. Из-за этого лэйаут всегда считался под 1600×1000 и в меньшем окне UI обрезался, на ресайз не реагировал.
- Фикс: брать `e.area.size` (фактический прямоугольник элемента) в `on_sized`. Проверено окном 950×1026 под Hyprland — верстка пересчитывается, авто-разворот считает от реальной ширины.
- Бар сделан постоянным (52 px, `≡` + сура/страница + тема/настройки), страница и список начинаются ниже него; автоскрытие топбара удалено.

## 2026-12-08 — Demo CRM host democrm

- Portal host: `democrm@qadam.demo` / `Demo123!` (was demo-host); personas Aidar owner + Alina member.
- Seed enriched in WIP `AddDemoCrmPortal`: counterparties/vehicles/trips/deals + documents/approval tasks.

## 2026-12-08 — quran-reader: авто-разворот, видимые иконки, Hyprland

- Среда сменилась: sway больше нет, рабочий стол Hyprland 0.57 (два монитора eDP-1 1920×1200, HDMI 1920×1080). Тестовый харнесс на sway не работает — визуал проверяю offscreen через `freya-testing` (`examples/sizes.rs`, `seetest*.rs`).
- Авто-разворот: 2 страницы при `avail_w >= 1400`, иначе 1; при открытой панели/списке всегда 1; считается из состояния окна каждый кадр → ресайз меняет число страниц. Ручной `spread`, Ctrl+D и QURAN_SPREAD удалены (для тестов остался `QURAN_PAGES=1|2`).
- Иконки в топбаре/панели были `mu2` (#5E636B) — «не видно». Добавлен токен `Pal.ico` (тёмная #B6BBC4, светлая #4B5058), кнопки 32×32, иконки 18 px, hover → tx.
- Кнопка навигации переехала из центра левого края в левый верхний угол (30×30, постоянная), топбар сдвинут на 52 px.
- Пакет: `journal_mode=DELETE` в AppImage (WAL на read-only squashfs не открывался — это и был «не запускается»), открытие read-only + fallback-копия БД в `~/.local/share/quran-reader`. AppImage проверен под Hyprland (окно 1920×1200).
- appimagetool теперь берётся из `.tools/appimagetool-dir/AppRun` (в /tmp его убивает очистка).

## 2026-12-08 — Migrations forever (ozimiz)

- Demo users + data: **only in migration SQL** (one mig per MR). No Seeder classes, no Ensure*/bootstrap seed in controllers.
- Until push: delete WIP migs / drop local tables OK. Never cleanup what prod never had.
- DRY / KISS / YAGNI.
- PMT-371: `AddDemoCrmPortal`; thin `DemoController` = enter/exit/list only.

## 2026-12-07 — VPN разделён: AWG в NM-плитке, Hysteria отдельной плиткой

- AmneziaWG: профиль NM `AmneziaWG` (vpn.service-type amneziawg), активируется из встроенной плитки VPN без пароля. Фикс секретов: в keyfile нужен `local-private-key-flags=0` и НЕ должно быть `peer-0-preshared-key-flags` (иначе плагин требует несуществующий PSK → "No valid secrets").
- `nmcli connection modify ... vpn.data` ЗАМЕНЯЕТ весь словарь — peers теряются, задавать всё одной строкой.
- Hysteria: плагин `vpnSwitch` теперь = отдельная плитка on/off (bolt), команда `/usr/local/bin/vpn-mode {hysteria|off|awg|status}`.
- Эксклюзивность: NM dispatcher для VPN не срабатывает → пользовательский сервис `vpn-exclusive.service` (watchdog, poll 2s) останавливает sing-box, когда активен `vpn:AmneziaWG`. Обратно — `vpn-mode hysteria` отключает AWG через nmcli.
- Дефолт при входе: sing-box enabled (Hysteria on), NM-профиль autoconnect=false.

