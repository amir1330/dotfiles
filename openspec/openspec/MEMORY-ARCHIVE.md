## 2026-11-29 — разворот к Obsidian Live Preview

- Пользователь отверг v4: правка была textarea + превью, «выглядит как блок». Новое направление: сначала нормальный редактор-клон Obsidian, чат/задачи — потом плагинами.
- UI вычищен до Files + Editor + Settings; нижняя навигация Файлы/Настройки.
- Live Preview по умолчанию: заголовки, bold, italic, code, ссылки, теги, чекбоксы и цитаты рендерятся на лету; сырой markdown виден только на строке под курсором (как в Obsidian).
- Отдельный режим «Код»; Ctrl+E — чтение/правка, Ctrl+Shift+E — исходник. Автосейв 650 мс и при выходе из правки.
- Документ — sans (настоящий bold/italic), код — mono; UI остаётся mono. Рамка/фон textarea убраны.
- Проверено на телефоне: live, raw-строка, «Код», чекбоксы, выделение/зачёркивание.
- Скилл `reverse-engineer-anything` установлен в `~/.agents/skills/` (для будущего разбора Obsidian).
- Коммит `768f1f8`. Дальше: табы, граф, вложения, plugin API.

## 2026-11-29 — blacknot UI v4 (Void + задачи)

- Реализован макет `docs/blacknot-ui.html`: gruvbox, radius 0, spacing 4, Canvas-иконки без ассетов.
- Void-чат: пузыри, чипы «→ tasks/…», ответ на сообщение правит срок («позже», «раньше на час», «завтра», «не в 5, а в 7»); журнал `.void.json`, заметки по-прежнему `.md`.
- Core: `void.rs` (журнал, cap 500), `tasks.rs` (группы overdue/today/tomorrow/later/backlog/done + неделя), `clean_text`, `adjust_due`, `due_from_reply`, snooze.
- FFI: `void_send/void_messages/void_clear/task_board/snooze_task`; `update_body` обновляет title.
- Тема мигрирует со старого `blacknot` на `gruvbox` при загрузке.
- Экраны: Files (рендер/правка, чекбоксы, ссылки), Tasks (статы, полоса недели, quick add), Settings (две панели, токены маскируются), drawer с safe-area, системный back.
- Коммиты: `14691ac` core, `372c40b` ui.
- На телефоне проверено: захват «print treaty by 6» → tasks, reply «later» → 19:00, чекбокс, split-редактор с live-превью, настройки списком, маскированный токен, sync push в GitHub (4 файла). Тестовую задачу и `.void.json` удалил.
- Дальше: QS tile/widget/share-target, напоминания внутри приложения.

## 2026-11-26 — Cursor artifacts shared with opencode

- Cursor-only skills symlinked into `~/.agents/skills/`: `gitlab-dev`, `systematic-debugging`, `taste-skill`, `vps-ssh-deploy` (source `~/.cursor/skills/`).
- jira-ish `.cursor/rules/*.mdc` treated as canonical (core, errors, token-budget always; aspnet/angular/flutter by glob; no-seed; git-worktrees).
- Cursor plans in `~/.cursor/plans/` are inputs for CRM/backlog work, not just chat history.

## 2026-11-25 — SSH к PC из любой сети

- PC поднимает обратный туннель до VPS: пользователь `pc-tunnel` (nologin, `restrict,port-forwarding,permitlisten="127.0.0.1:2222"`), ключ `~/.ssh/pc_tunnel_ed25519` (на PC: `C:\Users\iskak\remote-hub\pc_tunnel_ed25519`, ACL только SYSTEM+Administrators).
- Задача `PCTunnel` (onstart, SYSTEM) крутит `tunnel.cmd`: `ssh -N -R 127.0.0.1:2222:localhost:22 pc-tunnel@89.167.79.221`, лог `tunnel.log`.
- Ноут: `Host pc-anywhere` в `~/.ssh/config` (`ProxyJump root@VPS`, порт 2222, user iskak). Проверено: `whoami` → `pc\iskak`, `scp` вверх/вниз работает.
- `ssh pc` (LAN) остаётся; хаб — резервный путь (терминал/файлы), если SSH лёг. PC должен быть включён.

# MEMORY (recent only)

Load at most the newest 2–3 entries (first ~40 lines) unless the user asks for older context.
Full history: ~/openspec/MEMORY-ARCHIVE.md — do not read unless needed.

## 2026-11-24 — Cursor token-budget fixes

- Trimmed always-on context: home `AGENTS.md` no longer requires full MEMORY read
  (newest 2–3 entries / ~40 lines only).
- Archived 129 older MEMORY entries → `MEMORY-ARCHIVE.md` (stowed); MEMORY ~14KB.
- jira-ish: replaced 415-line always-on `AGENTS.md` with short index + scoped
  `.cursor/rules/*.mdc` (token-budget, core, errors always; aspnet/angular/flutter by glob).
- Installed `token-frugal` skill under `~/.cursor/skills/` and `~/.agents/skills/`.

## 2026-11-24 — PMT-328 XSS sanitize shipped

- Web !187 / API !362 on branch `PMT-328`: DOMPurify in `descriptionToHtml`, drop
  `bypassSecurityTrustHtml`; API `HtmlContentSanitizer` (HtmlSanitizer 11.0.26) on
  issue/wiki save (+ AI). No migration.
- Local serve verified on :4200 / :5076 before push.

## 2026-11-24 — CRM stack merged to main

- Web: !182/!183/!184 + hotfix !186 on main; local `qadam-web` on `main` @ 1e9ff0ec.
- API: !358/!359/!360 on main; local `ozimiz-project-management` on `main` @ d023eed.
- Worktrees 345/346/hotfix removed; only two repo roots left.

## 2026-11-24 — CRM currencies global Dictionary (TL)

- TL: currencies are global Dictionary rows (`OrganizationId = null`), not per-org.
  Seed via Fluent `HasData` in `OnModelCreating` (fixed GUIDs), not a Seeder class and
  not org-create / SeedOrganizationCurrencies migration.
- EDMS dictionaries stay org-scoped; `GET /api/Dictionaries/currencies` has no orgId.
- CrmDealService validates currency with `OrganizationId == null` + parent NameEn Currencies.
- Restacked/pushed API+web 345→346→347 (!358–360, !182–184). Dropped org currency seed
  commits from 347. Board `getCurrencies()` no longer passes organizationId.

## 2026-11-24 — Never create seed classes (TL)

- TL: for seeds never make a separate class; use model builder carefully (HasData) or migration SQL + private create-path method for org-scoped data.
- Fixed CRM currencies: removed currency logic from DictionarySeeder; seed via migration SeedOrganizationCurrencies + private SeedOrganizationCurrenciesAsync on org create; GET stays query-only.
- Rule: jira-ish/.cursor/rules/no-seed-classes.mdc (alwaysApply).

## 2026-11-24 — alien-translater MVP

- New project `~/projects/alien-translater` (not a git repo yet): `index.html` + `engine.js` + `test.js` + `README.md`.
- Engine: digraph-aware sound units, weighted consonant/vowel tables, **budget 1–2 edits per word** (per-letter mutation was unreadable), curated LEX (`photos→bogos`, `friend→zeeb`), per-word seeded PRNG so seed = stable accent.
- Protects URLs/@/#/`code`/digits/ALLCAPS; cyrillic passthrough. `node test.js` green (24 checks).
- UI: two panes, Convert, intensity 10–100, seed + reroll, live, copy. Played with, then closed.
- Open loops: no chat integration (sway hotkey / userscript), no git init, other tone packs (uwu/pirate) not started.

## 2026-11-23 — TL comments audit CRM MRs

- Verified API !358–360 + web !182–184 discussions vs code on PMT-347.
- Human TL on !358 all fixed in code: Phone/Email, Dictionary currencies, GetIssue Include, no CurrenciesController.
- !360 stuck-days thread obsolete (stuck feature removed); bot «no tests» nits unaddressed.
- GitLab resolvable threads still marked OPEN (not resolved in UI).

## 2026-11-23 — pacman: libjxl 0.13 vs python-dlib

- `yay -Syu` падал: AUR `python-dlib` собран под `libjxl.so=0.12`, репа тянет 0.13; yay собирает AUR до апгрейда репы, поэтому билд оставался на 0.12.
- Решение: `pacman -Rdd python-dlib` → `pacman -Syu` (libjxl 0.13, 58 пакетов) → ручная сборка `python-dlib` 20.1 из yay-кэша с `_build_cuda=0` (CPU-only, howdy не нужен CUDA) → `pacman -U`. Плюс `cursor-bin` 3.31.15 вручную.
- Итог: `dlib 20.1.0` линкуется с libjxl 0.13, howdy/PAM не тронуты, pending repo upgrades нет. В кэше yay PKGBUILD помечен `_build_cuda=0`; при следующем апдейте AUR может снова захотеть cuda/cudnn.
- `yay` в неинтерактивной сессии не может ввести sudo-пароль — собирать через `makepkg --nodeps` и `sudo -S pacman -U`.

## 2026-11-23 — keyboard lockout guard

- `keyboard-guard.service` (user, WantedBy=default.target) каждые 2 с: крышка закрыта → внутренняя клавиатура принудительно off (сумка, случайные нажатия); крышка открыта и внешних клавиатур нет, а внутренняя off → включает и шлёт notify (защита от локаута).
- `lid.sh close` ждёт запуск swaylock и выключает внутреннюю клавиатуру; `lid.sh open` включает её (иначе не разблокировать).
- `lock.sh` включает клавиатуру перед блокировкой только при открытой крышке; после разблокировки возвращает off, если внешняя клавиатура подключена.
- Проверено: fake lid closed → off; реальная открытая крышка → guard вернул enabled.
- Wake от клавиатуры сделан lid-aware: `/usr/local/bin/kbd-wake.sh on|off` (i8042 serio0), sudoers NOPASSWD, `kbd-wake.service` включает при boot; lid.sh/guard включают при открытой крышке и выключают при закрытой. Проверено fake closed/open.
- Батарея: i8042/serio0 wakeup был `disabled` (клавиатура не будит ядро), включён XHCI (USB) и PWRB. Добавлен `/etc/systemd/system/systemd-suspend.service.d/resume-check.conf`: после resume при закрытой крышке через 20 с снова suspend (`lid-resume-check.sh`), открытие крышки отменяет по состоянию на момент срабатывания.
- Абсолютной гарантии нет; disable не персистентен — после перезагрузки клавиатура работает.

## 2026-11-23 — TL review fixes: Phone/Email + Dictionary currencies

- CounterpartyPhone/Email → Phone/Email (API+web).
- Removed Currency entity/CurrenciesController; Issue.CurrencyId → Dictionaries.
- GET api/Dictionaries/currencies?organizationId=; CrmCurrencySeeder seeds KZT/USD/EUR/CNY/RUB.
- GetIssue uses Include Currency/Counterparty.
- Restacked/pushed 345→346→347 API+web (!358/359/360, !182/183/184).

## 2026-11-23 — CRM layers/mapper fix on 347

- Currency: CurrencyService + CurrencyDto + CurrencyProfile; CurrenciesController no DbContext.
- CRM helpers moved to CrmDealService (IsCrmProject, ValidateDealRefs, ApplyDealFilters,
  IsClosedStatus, GetDealDisplayLookups); IssuesController only fills CurrencyCode/ShortName.
- Paged list deal fields kept in uncommitted IssueListResponses + GetPagedIssues Select.
- Local on PMT-347-crm-close-reports; build OK; not committed/pushed.

## 2026-11-23 — CRM 6 MR convention audit

- Reviewed full diffs of API+web PMT-345/346/347 vs stacked bases (all 6 MRs).
- No new try/catch; no DB queries inside loops; no new sealed/comments.
- One migration only (AddCrmDealFields on API 345). SetDealFieldsAsync batch-loads.
- Soft nits: CrmReportDto in Application/Dto; CurrenciesController anonymous type;
  counterparties/project-form valueChanges without untilDestroyed (matches local style);
  board `updatedIssue: any` pre-existed.
- Uncommitted local UI/list fixes still not in remote MR tips.

## 2026-11-23 — CRM demo data + deals list columns

- Deals list: columns Контрагент + Сумма for CRM; API PagedIssueListItemResponse now returns dealAmount/currencyCode/counterpartyShortName.
- Seeded on amir@amir.amir / CRM Funnel: Контрагент 1–3; deals CRM-3/4/5 with clear titles, amounts, assignees.
- Junk deals deleted; API restarted via subagent after sandbox kill.

## 2026-11-23 — CRM Funnel demo seed (amir)

- Project `6eb5a934…` CRM Funnel lived under CRM E2E Org with owner crm-e2e@test.local and zero members → amir got 403.
- Granted amir ProjectMember + OrganizationMember so API works for screenshots.
- Deleted junk deals: erty, 345, 23, ам, empty CRM-7; kept Deal Alpha / Deal USD Bravo.
- Created CRM-3/4/5: Контрагент 1 100k KZT (amir, New), Контрагент 2 5k USD (amir, Proposal), Контрагент 3 250k KZT (unassigned, New).
- Paged `/api/Issues/paged` returns dealAmount, currencyCode, counterpartyShortName.

## 2026-11-22 — CRM browser E2E pass

- Walked in browser on localhost:4200 + API 5076 (fresh DB).
- OK: CRM project create, seed New/Proposal/Payment/Success, board sums,
  Lost status create, deal→Lost sets ResolvedDate, reopen clears it,
  report stages/conversion (no stuck), date filter works, CRM filters
  Status/Client/Amount/Date only.
- Client create dialog flaky under automation fill (validators); CP created.

## 2026-11-22 — CRM flow review fixes

- Bug: CRM report from/to UI params ignored → applied on CreatedDate in CrmReportService.
- Bug: PostIssue treated Epic as deal → exclude Epic from isCrmDeal.
- Bug: create in Success skipped ResolvedDate → set for Done|Fail.
- Cleanup: empty isCrmDeal if in PatchStatus leftover removed.
- Stuck still out; leftovers clean.

## 2026-11-22 — Drop stuck deals from CRM 347

- Removed IsStuck, stuckDays filter, StuckDeals report section, board UI/i18n.
- 347 keeps Fail + ResolvedDate + stages/conversion reports; no stuck, no migration.
- API !360 / web !184 retitled; force-with-lease pushed.

## 2026-11-22 — Drop 347 cleanup migration

- Prod never had DealRejection/PreviousDeal → no cleanup migration needed.
- Removed AddCrmCloseAndReports from API 347; Fail is TypeId-only (no schema).
- Local oz_jira_db dropped+recreated; history ends at AddCrmDealFields (345).
- API !360 tip 1d86114, 10 files, 0 migrations. Web 347 unchanged.

## 2026-11-22 — CRM Fail-only (option B)

- Dropped PreviousDealId, reopen link, CrmIssueStatusRules, last-Lost seed/lock.
- Fail remains creatable IssueStatusType; ResolvedDate on Fail; stuck + reports kept.
- Migration AddCrmCloseAndReports: DROP-only cleanup (rejection leftovers + PreviousDealId).
- API !360 tip 696b100 (12 files); web !184 tip 251da78b (22 files); force-with-lease pushed.

## 2026-11-22 — CRM MR cleanup restack (local)

- Backup: ~/backups/PMT-crm-clean-20261122-045307
- Dropped rejection entirely from API+web 347.
- API 347 squashed onto 346: 18 files, 1 migration AddCrmCloseAndReports
  (PreviousDealId + Lost seed; idempotent drop of leftover rejection).
- API layers: 345 deal-fields mig, 346 no mig, 347 close mig.
- Web 346: +profile summary-cards-side stretch fix.
- Web 347 rebuilt on new 346 tip: 22 files, no rejection routes/UI.
- Local commits only; not pushed (branches ahead/behind origin).

## 2026-11-22 — Drop CRM rejection reasons entirely

- Removed DealRejectionReason entity/CRUD/UI/dialog/report section.
- Migration AddCrmCloseAndReports now only PreviousDealId + Lost status seed;
  drops leftover reasons table/columns if present.
- Reports keep stages, conversion, stuck.
- Uncommitted on API+web PMT-347; no push yet.

## 2026-11-22 — CRM rejection reason optional (no seed)

- Bitrix-like: loss reason optional; no auto-seed on CRM create/GET.
- Removed `EnsureDefaults`/`DefaultNames`; dropped migration INSERT defaults.
- API Create/Update/Patch: validate reason Id only if provided.
- Web: dialog/create select only when reasons exist; confirm without selection.
- Local DB: soft-deleted 25 seeded defaults; cleared Issue FKs to them.
- API rebuilt+restarted locally; no commit/push yet.

## 2026-11-21 — CRM configurable rejection reasons

- PMT-347 API+web: replaced DealRejectionReason enum with entity
  (`Id`, `Name`, `Order`, `ProjectId`), Issue FK `DealRejectionReasonId`.
- Defaults seeded for all CRM projects (Too expensive / Competitor / No need /
  No contact / Other) on create, GET list, and migration.
- CRUD: `GET/POST api/projects/{id}/deal-rejection-reasons`,
  `PUT/DELETE api/deal-rejection-reasons/{id}`.
- Web: board/report use reason Id+Name; project profile card + settings page
  `/project/:id/profile/rejection-reasons`.
- Migration `AddCrmCloseAndReports` rewritten idempotent (one MR / one migration).
- Pushed: API !360 tip `157496c`, web !184 tip `05bee5e4`.

## 2026-11-21 — CRM hide Timeline tab

- Web !183 (346): hide Timeline for CRM (same filter as Backlog/Sprints).
- Rebased !184 (347) onto new 346 tip `0c297814` → tip `04c05939`.
- Browser smoke OK: tabs without Timeline; create→Lost+reason; reports Lost=5.

## 2026-11-21 — CRM restack: polish into owning MR

- Review rule: if polish touches a file already owned by an earlier unmerged MR,
  put the change on that earlier MR — tip must not rewrite the same file again
  for the same concern.
- Web restack: create-client, stacked quick-create, FIO (manager only), project-list
  icons → `PMT-346` (!183). Close/reopen/reject, reports, Lost-on-create/card-save →
  `PMT-347` (!184) rebased on new 346 tip. Pushed FF 346, force-with-lease 347
  (`c60667de`). Worktrees: qadam-web-346-restack, qadam-web-347-restack.
- API unchanged layering: Lost-update + funnel Fail exclusion stay on !360 tip;
  IssuesController/ProjectController overlap with 346 is intentional Task3 layering.
- Backup: ~/backups/PMT-crm-restack-{api,web}-20261121-195347.

## 2026-11-21 — CRM polish on PMT-347 after new-user E2E

- Browser new-user flow found: Lost via deal-card Save skipped rejection reason;
  funnel conversion counted Fail as a linear stage; closed card still showed Delete;
  manager field fell back to company shortName.
- Initially landed on tip; later restacked per review-layering rule (see entry above).
- Pushed: API !360, web !184. Retest OK before restack.

# MEMORY archive

Older cross-session notes. Do not load unless explicitly needed.

## 2026-11-21 — remote-hub: files, shell, light theme

- Новые сервисы агента: `kind="fs"` (листинг/чтение/запись/удаление/rename, root-ограничение, старт с home) и `kind="shell"` (PTY: bash на Linux, PowerShell на Windows; resize через JSON).
- Hub: `/files/{device}` + `/ws/files/{device}` (JSON поверх length-prefixed кадров, id коррелируется хабом), `/shell/{device}` + `/ws/shell/{device}` (xterm.js, кадры kind+len). xterm вендорен в `hub/web/xterm`, статика `/xterm` (кэш-бастинг `?v=1` из-за CF 404).
- UI: светлая тема через `prefers-color-scheme` (без переключателя), все кнопки в ASCII `[ ... ]`, статусы `[+]`/`[ ]`; карточки устройств с `[ экран ] [ файлы ] [ терминал ]`; в VNC-вьюере `[ <- ] [ файлы ] [ терминал ] [ выход ]`.
- Проверено: fs list/read/write на Linux и Windows, upload через браузер (файл дошёл), shell bash/PowerShell с вводом через xterm, VNC с выходом.
- Windows fs ограничен `root = "C:\\Users\\iskak"`; shell идёт от SYSTEM (агент-задача).
- Waybar VPN: текст "VPN" (не hy2), on = aqua, off = серый; клик переключает без пароля через `/etc/sudoers.d/sing-box-vpn` (NOPASSWD только start/stop sing-box), скрипт ждёт смены процесса и шлёт сигнал waybar. Polkit 128 JS-правила игнорирует — не сработало.
- UI переразложен: pathbar (где я: устройство+крошки+статус) отделён от toolbar (действия, группы с разделителями); скобочные подписи убраны везде, статус — цветная точка + онлайн/офлайн; viewer/shell получили две строки.
- Files UI переделан по образцу Filebrowser/проводника: крошки, сортировка, фильтр, скрытые, выбор строки, контекстное меню, превью текста/картинок, drag&drop, прогресс, клавиши (↑↓, Enter, Backspace, F2, Delete, Esc), запоминание папки/сортировки; проверены rename/delete/фильтр в браузере.

## 2026-11-21 — CRM org required; stack rewritten

- Product rule from CRM-tasks: clients are org-shared → CRM project requires OrganizationId.
- Implemented on PMT-345 (API ValidateCrmOrganizationAsync on Create/Update/UpdateConfiguration;
  web project-form forces Organization Project + CTA to create org).
- Stack rebased: 347→346→345; force-pushed all three branches API+web.
- Also on PMT-347: Lost create needs rejection reason; column sum shows 0 KZT; Sections icons aligned.
- MRs unchanged numbers: API !358/!359/!360, web !182/!183/!184.
- Backups: ~/backups/PMT-crm-stack-api-20261121-162433, ~/backups/PMT-crm-stack-web-20261121-162433.

## 2026-11-21 — PMT CRM stack rewrite backups

- Pre-rewrite backups: `~/backups/PMT-crm-stack-api-20261121-162433`, `~/backups/PMT-crm-stack-web-20261121-162433`.
- Each has `workdir.tar` (incl. `.git`), `uncommitted.patch`, `status.txt`, `log.txt`, `branches.txt`.
- Sources: `ozimiz-project-management`, `qadam-web` under jira-ish.

## 2026-11-21 — PMT-347 Task3 shipped

- Branches `PMT-347-crm-close-reports` committed+pushed (API+web), stacked on PMT-346.
- Browser smoke: create deal, Lost+TooExpensive, reopen, closed readonly form, CRM report
  (projectLoaded gate — no sprint/velocity toasts). Bug fixed before ship.
- MRs (target PMT-346): API !360, web !184. Earlier: !358/!182 (T1), !359/!183 (T2).

## 2026-11-21 — PMT-347 Task3 MRs created

- API MR: https://gitlab.com/smartdevkz/ozimiz-project-management/-/merge_requests/360 (`PMT-347-crm-close-reports` → `PMT-346-crm-board-funnel`)
- Web MR: https://gitlab.com/smartdevkz/qadam-web/-/merge_requests/184 (same branch pair)
- No code changes; branches already pushed; glab mr create --yes.

## 2026-11-21 — vpn-app: GUI + TUI + config.toml

- `~/projects/vpn-app`: `core` (config.toml → sing-box JSON, Tunnel, status), `gui` (egui, Windows, glow backend), `tui` (ratatui, Linux).
- Конфиг единый: `%USERPROFILE%\singbox\config.toml` / `~/.config/vpn/config.toml` — сервер, пароли, SNI, скорости, KZ/ads/UDP, tun/mtu.
- Windows: `vpn-gui.exe` (7.3 МБ) — статус, режимы, все настройки, проверка IP, автозапуск, журнал; ярлык VPN на рабочем столе и в Start Menu. `vpn-tray.exe` (717 КБ) — демон: владеет sing-box, горячий reload по mtime, status.json, автозапуск.
- Linux: `vpn-tui` в `~/.local/bin` — s/f/o, space, r, q; `vpn-tui --status`.
- Проверено: GUI рендерится (скриншот с Windows и Linux), hot-reload конфига перезапускает туннель, IP через VPN; TUI стартует/выходит в PTY.
- Старые hy2-split/full.json удалены, источник правды — config.toml.

## 2026-11-20 — vpn-tray (Windows)

- `~/projects/vpn-tray` (Rust, Win32 Shell_NotifyIcon, 357 KB): трей вместо трёх ярлыков, меню «Раздельный / Полный / Выключен / Автозапуск / Выход», зелёная/серая иконка, tooltip с режимом.
- Сам владеет `sing-box.exe`: переключение убивает старый процесс и стартует новый с hy2-split/hy2-full; читает `mode.txt` (таймер 1.5 с), пишет его при переключении. Лог `C:\Users\iskak\singbox\tray.log`.
- На PC: `C:\Users\iskak\singbox\vpn-tray.exe`, задача `VPNTray` (onlogon, RunLevel Highest, без UAC). Удалены ярлыки VPN *.lnk и задачи SingBox_boot/start/split/full/off.
- Проверено: split/full → внешний IP 89.167.79.221 (VPS), off → 178.88.129.134; pid sing-box меняется; Shell_NotifyIcon add=1.
- Windows 11 может спрятать иконку в overflow «^» — перетащить на панель.

## 2026-11-20 — remote-hub PoC live

- Проект `~/projects/remote-hub` (git): `shared` (протокол), `hub` (axum, TOTP, noVNC-прокси), `agent` (Linux+Windows).
- Агенты: ноут (systemd --user `remote-hub-agent`, wayvnc лениво на 127.0.0.1:5900) и Windows (TightVNC loopback, задача `RemoteHubAgent` от SYSTEM).
- Hub на VPS: `/opt/remote-hub`, `/etc/remote-hub/config.toml`, `remote-hub.service`, Caddy site `remote.abuyunus.cc` (A-запись в Cloudflare, proxied).
- Проверено публичным wss: браузер→hub→agent→VNC отдаёт `RFB 003.008` на обеих машинах; логин только с TOTP, 401 без кода.
- Auth финал: логин+32-символьный пароль, TOTP убран; 3 ошибки = вечный бан IP (`/var/lib/remote-hub/bans.json`, CLI `unban <ip>`). Origin locked to Cloudflare ranges.
- `/devices`: стабильные установщики — `setup.exe` (агент + trailer с hub URL и `install_key`, самоустановка в ProgramData + TightVNC loopback + задача SYSTEM) и `install-linux.sh` (бинарь, конфиг, systemd --user). Плюс ручная форма и удаление.
- Страница просмотра: fit/fullscreen/Ctrl+Alt+Del/качество per-device; подсказка про бан с логина убрана.
- `install_key` (64 hex) в конфиге и в `pass`; файл-установщик даёт право добавить устройство, но не доступ к хабу.
- Windows VNC: TightVNC требует `AllowLoopback=1` вместе с `LoopbackOnly=1`, иначе «loopback connections are not enabled»; чинится в установщике (`tighten_vnc_loopback`). Проверено полным RFB-auth: 1920x1080, auth ok.
- Отклонения: токены вместо mTLS, состояние в памяти, нет SQLite/argon2, Windows через VNC а не RDP.
- Проверено: `https://remote.abuyunus.cc`, оба агента на wss через Cloudflare; `pass show remote-hub` — логин/пароль/токены (pass запушен в GitHub).
- Открыто: тест с телефона, аудит-UI, mTLS/argon2/SQLite (фаза 2).

## 2026-11-20 — PMT-347 Task3 WIP

- Branches `PMT-347-crm-close-reports` (API+web) from PMT-346.
- API: Fail/Lost stage, DealRejectionReason+PreviousDealId migration (seeds Lost for existing CRM), close/reopen rules (owner+same month+reason), readonly closed update/delete, stuckDays board filter, GET `/api/projects/{id}/crm-report`.
- Web: rejection+reopen dialogs on board, stuck highlight/filter, closed deal readonly (form+modal), CRM reports page replaces velocity/burndown for CRM.
- Builds: `dotnet build` OK, `ng build` OK. Uncommitted; no push/MR yet.
- Open: migrate+smoke-test against running API; optional previousDeal picker on create; push when asked.

## 2026-11-20 — PMT-346 Task2 pushed

- Branches `PMT-346-crm-board-funnel` pushed API+web (on top of PMT-345).
- Commits: API `fc2db3e`, web `2ed37009`. Working trees clean.
- Task1 remote tips unchanged (`0eb1957` / `161743b9`), fully synced.
- MR2 should target `PMT-345-add-crm-functionality` (stacked). `glab` API 401 — create via GitLab UI links.
- Open: Task3; glab auth login for API MR create.

## 2026-11-20 — PMT-346 audit fixes

- Validate Counterparty/Currency belong to project org on create/update deal.
- Issue form counterparties from `project.organizationId` (same as board).
- CRM deals list (`GetIssuesPaged`) filters like board (top-level, no epic/draft).
- UpdateIssue deal detection keeps child tasks from being treated as deals.
- Still uncommitted on `PMT-346-crm-board-funnel`.

## 2026-11-20 — PMT-346 CRM naming aligned

- UI labels use Counterparty (`documents.counterparty`) + `crm.*` Transloco (en/ru/kk).
- Tabs: Deals / Deals list via layout Transloco; deals list page + create/edit titles; hide Issue type on deal form.
- Stages remain EN in API: New / Proposal sent / Payment / Success.
- Still uncommitted on `PMT-346-crm-board-funnel`.

## 2026-11-20 — PMT-346 CRM board WIP

- Branches `PMT-346-crm-board-funnel` from Task1 in API+web.
- Backend: CRM default stages (Новый/КП/Оплата/Успех), board deal fields+filters, CRM board ignores sprint/parent-children, notify assignee on stage move, block SP update in CRM.
- Frontend: hide Backlog/Sprints tabs, CRM board card (client/amount), column currency sums, CRM filters, hide SP, +Сделка opens detail.
- Not done yet: commit/push; Task3 success/fail types.

## 2026-11-20 — skill gitlab-dev

- Personal skill `~/.cursor/skills/gitlab-dev/` (SKILL.md + reference.md).
- Multi-repo parent workspaces: discover child `.git`, scope, loop per repo.
- Workflows: Sync, Push (review gate before push), MR via `glab`, Grab (mr checkout / new branch).
- Defaults: rebase onto default branch; tests only if asked; MR after explicit yes; no force to main.
- Note: local `glab auth` was 401 at create time — git SSH push ok, API MR needs `glab auth login`.

## 2026-11-19 — PMT-345 Task1 committed + pushed

- Backend `ozimiz-project-management` + frontend `qadam-web` on `PMT-345-add-crm-functionality`.
- Commits: API `0eb1957` (AddCrmDealFields, currencies, deal/CP fields); web `161743b9` (Crm type, deal form, CP phone/email, Transloco in IssueModule).
- Prod-safe Up: additive only (nullable Issue cols, Currencies+HasData, partial unique BinOrIin). No DropDatabase/EnsureDeleted; startup still `Migrate()`.
- Local verified: migration in `__EFMigrationsHistory`, Currencies KZT/USD/EUR/CNY/RUB, `/api/Currencies` 200 after login, front :4200 compiles.
- Task2–3 still open (CRM board/sums, stage success/fail, reports).

# Session memory (newest on top)

## 2026-11-23 — PG Dojo: empty editor

- Removed `starter` SQL from the lesson model, JSON and all 59 lessons. The editor
  now opens empty (`-- write SQL here` placeholder) so the learner writes the whole
  statement. `Clear` wipes the editor; clearing is persisted (last_sql overwritten,
  not COALESCEd) so an old draft does not come back.
- Docker image rebuilt; light/dark, progress and draft check still pass.

## 2026-11-23 — PG Dojo: system light/dark theme

- Added gruvbox light palette via `@media (prefers-color-scheme: light)`; no theme
  toggle. All chrome uses tokens; light green/yellow/aqua darkened for contrast.
- Updated `<meta name="color-scheme">` to `dark light` + theme-color per scheme.
- Rebuilt the Docker image; verified both palettes with Puppeteer emulation and
  live switching without reload. Progress table untouched (still empty).

## 2026-11-21 — scale: demand-driven BLE link + gruvbox light theme

- Battery drain had a concrete cause: the bridge held the BLE link 24/7 and retried every 1–10 s, so a sleeping Dot was woken constantly (the phone app only connects during a session). `ble.rs` now counts `clients` (`AtomicUsize`) with `attach()`/`detach()`; the SSE handler owns a `Watcher` guard, so the link exists only while a page is subscribed. `run()` idles with no clients, retry backoff is 5→30 s (was 1→10), `session()` polls `watched()` each second and `release()` disconnects the stored `bluer::Device`.
- Frontend closes its `EventSource` on `visibilitychange` when the tab is hidden and no brew is running (arming/brewing/paused), and re-attaches through `useServer()` when visible again.
- Verified: curl SSE → connected; killing it → `client detached` → idle; opening the page → connected; synthetic `document.hidden` + dispatch → detached within a second. Logs print `client attached/detached`.
- Light theme: full gruvbox light token set under `@media (prefers-color-scheme: light)` in `app.css`, no toggle. Hardcoded yellow tints became `--accent-rgb` / `--glow` / `--notice-bg`, green/aqua glows use `color-mix`, and `theme-color` has per-scheme metas. Screenshots checked in both schemes.
- Open: while the tab stays visible the scale stays connected (same as leaving the phone app open); hiding/closing the tab releases it.

### Same day, second pass (ratio bar + lift)

- Progress bar is now a **ratio** bar: fill = current ratio (`liquid / dose`), a line + yellow caret marks the target, and the scale runs 25 % past the target (`ratioMax = ratio * 1.25`, so 1:16 sits at 80 %). The live row shows `1:x` instead of grams-left. Verified: at 42.9 g / 18 g the fill was 11.9 % (1:2.4) and the marker 79.6 %.
- Lift detection: 45 g drop **held for 700 ms** (no reaction to swirls); on pause the poured amount is frozen at the peak, so removing the dripper does not subtract its mass from the result. Verified in the scripted demo: paused at 286.3 g / 1:15.9 after the lift.
- A >2 s gap in the weight stream resets the lift/flow-stop timers, so a BLE hiccup cannot fake either one.
- Ambient messages removed (BlueZ waiting, "scale disconnected", "saved", bridge errors surface only as status); notices remain only for failed user actions.

## 2026-11-20 — brew modes (pour-over / espresso) in `~/projects/scale`

- Added `openspec/changes/scale-brew-modes/` (proposal, design, tasks) and implemented it.
- `web/src/lib/brew.svelte.ts`: phase machine `idle → dosing → dosed → arming → brewing ⇄ paused → done`. Dose auto-captured when weight ≥0.6 g and max−min ≤0.3 g over 1 s; first drop ≥0.6 g backdates the timer; flow = least-squares slope over the last 3 s (the 1 Hz idle stream makes shorter windows useless); lift = peak−current ≥50 g (a dripper is 60–180 g; the original 8 g fired on every swirl); espresso end = flow 0 for 2.5 s. Tare is the device's own tare; frames ignored for 700 ms after it.
- UI (`+page.svelte`): mode tabs, ratio stepper (pour 12–20, espresso 1–4), phase label, flow chip, remaining, progress bar, summary + save. No charts by design. Button rows use a 2-column grid — flex `1 1 0` did **not** equalise the widths (min-content won), grid does.
- Second UI pass from live feedback: the front screen is now just **two mode buttons** (pour-over / espresso) that start the flow themselves; ratio moved into the dosing/dosed screen (defaults 1:16 and 1:2); tare is a footer link plus the `t` key (it also happens automatically on mode start). `arming` renders the full brewing UI (flow 0.0, bar at 0, timer 0:00) so the layout does not jump at the first drop. `.fill` lost its `width` transition: with a frozen animation timeline the bar stayed at 0 px — a 1 Hz bar does not need interpolation.
- Third pass: the idle screen is now only the big grams — no mode name above, no battery/ratio/target row; battery moved to the footer (`rust · bluez · 72%`). Decimal-point centring bug: `.frac { min-width: 1ch }` made the fraction 8.4 px wider than the integer (`ch` ≠ the digit advance in JetBrains Mono at this size), pushing the dot 4 px left; removed the rule, so int/frac are both 82.8 px and the point measures exactly at the viewport centre.
- Fourth pass: ratio is one block inside an `.info` slot under the number (label **above** the stepper) and is identical in `dosing`/`dosed`; nudge buttons 26 → 35 px; the dose stats row (dose/ratio/target) is gone — only the coffee weight. Stability is enforced with a reserved `.phase` line (empty in idle, `min-height`) and `.info { min-height: 6.2rem }`, so the big number sits at the same y in every phase — measured 231–232 px across idle/dosing/dosed/arming/brewing.
- Fifth pass: tare is a full-width button at the bottom of `.controls`, present in every phase at the same y (measured 592), disabled during arming/brewing/paused so a brew cannot be zeroed mid-flight. Footer is now only `rust · bluez · 69%`; the raw-frame log, the demo button and the footer tare link are gone (`?demo=1` still drives the scripted demo for testing). `addLine`/`addBytes`/`hex` plumbing deleted with the log.
- Server: `POST /api/brews` appends to `data/brews.jsonl` (validated: mode, dose, liquid, ratio, seconds), `GET /api/brews` last 20. Tokio needs `fs`, `io-util`.
- Demo (`?demo=1`, browser mode only) is scripted now: holds, jumps to 18 g, first drop, pours to target, lifts — phases testable without hardware.
- Verified: `svelte-check` clean; phases driven in the browser (dose 18.0 → target 288 / 36, flow ~3.6 g/s, pause/resume/finish, espresso 1:2); real-device tare through the new UI (scale came online at 0.0 g, battery 75%); centres of readout, flow row, progress and target line all = `innerWidth/2`.
- Open: hardware pass — dose-pour stability, flow quality at the real packet rate, lift auto-pause, espresso end; then tune `DOSE_STABLE_MS` / lift threshold.

## 2026-11-20 — PG Dojo: Postgres progress + Docker

- Progress, drafts and attempts moved from localStorage to a dedicated
  `dojo_progress` DB (`lesson_progress` table) via GET/POST `/api/progress`.
  Survives browser-storage wipe, app restarts and `docker compose down/up`.
  Sandbox worlds are still re-seeded on boot; the progress DB is never reset.
- Content de-spooned: one conceptual hint per lesson (no ready SQL), syntax
  example collapsed behind a link. UI stays flat/quiet.
- Docker: multi-stage `Dockerfile` (Vite → Rust → Debian), `docker-compose.yml`
  joins external `dev-infra_default`, container `dojo-trainer` on
  `127.0.0.1:8790`, non-root, healthcheck, restart unless-stopped.
  Run: `docker compose up -d --build`; network override `DOJO_NETWORK=...`.
- Verified: 59/59 `cargo run --bin verify`, Playwright QA (progress/draft after
  localStorage wipe), progress after full container recreate, container healthy.

## 2026-11-20 — scale app resumed: port + BLE connect robustness

- Rebuilt and restarted `~/projects/scale` on `127.0.0.1:8787`. The stale instance from last session still held the port; killed with `pgrep -x scale-server` — never `pgrep -f` on a path pattern, that matched my own shell and SIGTERMed the command.
- Bluetooth was **rfkill soft-blocked again** (adapter `Powered: no`, server logged `power on adapter: Failed`). Fixed with `rfkill unblock bluetooth` + `bluetoothctl power on`; adapter now `Powered: yes`.
- `server/src/ble.rs` hardened: 20 s timeout around `device.connect()` with `disconnect()` on expiry; BlueZ `In Progress` (stale op left by a killed client) now triggers disconnect + retry instead of looping forever; retry backoff capped at 10 s (was 20). UI shows "did not respond — is the scale on?" rather than hanging on `connecting`.
- Scale is currently off, so the bridge sits in `error` and retries every ≤10 s; turning it on should connect within one cycle. Server left running detached (log `/tmp/opencode/scale-server.log`).
- UI alignment pass: the readout had `min-width: 2ch` + right-align on the integer, which pushed the number ~45 px right of the ruler/meta/tare; removed it, made `.weight` a `grid-auto-flow: column` with a **zero-width** `.unit` (`padding-left` + negative `margin-right`) so "g" hangs outside without shifting the value. Narrow header: `.conn` was `space-between` (dot far left, label centred, button right) → `flex-start` + `margin-left: auto` on the button/badge. Verified numerically: ink/ruler/meta/tare centres all == `innerWidth/2` for 0.0/9.9/15.8/150.0, no horizontal overflow.
- Open loop: confirm live weight + tare with a cup on the plate, then continue development.

## 2026-11-20 — PG Dojo UI de-slopped

- Simplified the trainer UI after feedback "overloaded / AI-specific": removed badges,
  big PASSED stamps, hard offset shadows, dotted background, `//` labels, uppercase
  mono chrome, and the boxed clause chips.
- Curriculum is now an accordion (one track open), hints/solution are text links,
  verdicts are a small colored label + sentence, schema rail is a plain table list,
  editor is shorter (120px). Plex Sans headings, orange as the only accent.
- Frontend only; backend, 59 lessons and checkers unchanged. Docs screenshots
  (`docs/*.png`) refreshed. Still served at `127.0.0.1:8790`.

## 2026-11-19 — PG Dojo (psql-trainer)

- New app `~/projects/psql-trainer`: Rust/axum + tokio-postgres backend, Svelte 5
  + Vite UI. Gruvbox dark hard, zero radius, three rails, clause rail, schema
  browser. Serves on `127.0.0.1:8790` (8787 is taken by scale-server).
- 59 lessons across 9 tracks (SELECT → filters → aggregates → joins → subqueries/
  CTEs → windows → DML → schema/constraints → indexes/EXPLAIN).
- Four real DBs in existing `dev-postgres` (admin/admin): `dojo_shop`, `dojo_hr`,
  `dojo_cinema`, `dojo_scratch`. Auto-seeded on boot; per-world reset button.
- Every user statement runs in a rolled-back transaction (4 s timeout, 500-row
  cap, single statement). Checker compares against solution/probe results; shape
  regexes and EXPLAIN plan assertions. `cargo run --bin verify` = 59/59 green.
- UI has hints/solution reveal, expected-vs-actual preview, plan highlighting,
  progress in localStorage. Screenshots in `docs/`.
- Plan/spec: `~/openspec/changes/psql-trainer/`. README has run steps.

## 2026-11-19 — CRM: без CounterpartyContactPerson

- Убрали `CounterpartyContactPerson`. Контакт для связи = существующий
  `ManagerFullName` + новые `CounterpartyPhone`/`CounterpartyEmail`.
- Миграция `AddCrmDealFields` обновлена (колонки ContactPerson нет);
  локально колонку дропнули вручную.

## 2026-11-19 — CRM клиент = Counterparty, без Contact

- Решение: отдельной сущности Contact не будет. Контактные поля лежат
  прямо на `Counterparty`: `CounterpartyContactPerson`, `CounterpartyPhone`,
  `CounterpartyEmail` (+ существующие ShortName/FullName/BinOrIin/
  IsPhysicalPerson). Компания — БИН обязателен; физлицо — ИИН опционален.
- `CRM-business-logic.txt` П2 про «несколько контактов / основной контакт»
  устарел относительно этого решения — ориентир: `CRM-tasks.txt` + поля
  на Counterparty.

## 2026-11-19 — PMT-345 Task1 review + fixes

- Reviewed WIP vs `CRM-tasks.txt` Task1. Already OK: `ProjectType.Crm`, Issue deal
  fields, Currency seed+API, Counterparty contact fields, optional BIN + partial unique,
  CRM project type in UI, deal fields on issue-form, board already hides non-Epic children.
- Fixed gaps: `GetIssue` now returns dealAmount/currency/counterparty (CP via
  IgnoreQueryFilters); `ExistsBinOrIin` skips null/empty + trim; Update/Delete CP use
  `CanAccessOrganization`; create-client dialog on deal form; detail `canManageCounterparties`;
  CRM client/currency required only for top-level deals (not child tasks).
- Soft-delete Counterparty = archive (no hard delete). Task2/3 still open (board CRM
  card/sums, stage types, reports).

## 2026-11-19 — Qadam CRM (PMT-345): контекст для Cursor

- Workspace: `~/projects/jira-ish/` — обёртка (не один git). Внутри два репо:
  `ozimiz-project-management` (ASP.NET Ozimiz API) и `qadam-web` (Angular 18 SPA).
  Спеки: `CRM-tasks.txt` (3 задачи) + `CRM-business-logic.txt`. Макет доски:
  `~/projects/ozimizedu/crm-board-mockup.html`.
- Продукт сейчас: Jira+EDMS (Issue/Sprint/Board/Wiki/Document/Counterparty).
  Цель: базовая CRM внутри Кадама.
- **Решение (актуальное, не gap analysis 11-18):** сделка = существующий `Issue`
  (+ `DealAmount numeric(18,2)`, `CurrencyId`, `CounterpartyId`); режим задаёт
  `ProjectType.Crm = 3`; один проект = одна воронка; этапы = статусы проекта;
  доска/DnD/статусы уже есть. Отдельные `Deal`/`Pipeline`/`DealStage`/`Contact`
  из gap analysis 2026-11-18 — **отменены**.
- YAGNI базовой версии: лиды, несколько воронок, товары/склад, счета, почта,
  роботы/триггеры, кастомные поля.
- Ветка в обоих репо: `PMT-345-add-crm-functionality` (от main, коммитов CRM ещё нет).
  WIP незакоммичен: миграция `AddCrmDealFields` (Currencies seed KZT/USD/EUR/CNY/RUB,
  поля на Issue/Counterparty, partial unique BinOrIin), `CurrenciesController`,
  CRM-валидация в Issues/Counterparties; на фронте — `ProjectType.Crm`,
  currency.service, поля сделки в issue-form, контактные поля контрагента.
  Задачи 2–3 (CRM-доска, типы этапов success/fail, отчёты, зависшие) — ещё нет.
- Локальный стенд (11-18): API `localhost:5076`, web `4200`, DB `oz_jira_db` в
  `~/projects/dev-infra` (postgres/postgres). Логины: `admin@local.test` /
  `Admin123!`, `dev@local.test` / `Dev12345!`.
- Правила агента: корневой `jira-ish/AGENTS.md` — MedCRM-стиль (DTO в API,
  без try/catch и т.д.); реальные гайды стека — `ozimiz-project-management/AGENTS.md`
  и `qadam-web/AGENTS.md` (Ozimiz.Core/Application/Web; Angular pages + NgRx Signals
  + PrimeNG). При конфликте с MedCRM-путями в корневом файле следовать структуре Ozimiz.

## 2026-11-19 — Hex: локальный форк с gruvbox-темой

- UI Hex = движок `rune` (anomalyco/rune), тема — крейт `rune-theme-opencode`, палитра в `themes/opencode/assets/theme.json` (1197 токенов на тему). GTK/веба там нет, поэтому «просто тему» не выбрать — только system/light/dark.
- Форк: `~/projects/hex-src` (dev HEAD) + тема вынесена в `~/projects/hex-gruvbox/theme` (зависимости переписаны на git с пином `eb5ae6c9…`, иначе тянется вторая копия rune). В hex `Cargo.toml` добавлен `[patch."https://github.com/anomalyco/rune"]`.
- Конвертер палитры: `/tmp/opencode/theme-system.py` — нейтральные по рангу светлоты на системную шкалу, цветные квантуются в акценты из `~/.config/theme/palette.json`, затем ключевые токены kit (`v2-background-bg-*`, `v2-text-text-*`, `v2-border-border-*`, `surface-*`, `text-*`) переопределяются ровно системными hex (фон `#282828`, текст `#ebdbb2`, акцент `#fabd2f`). Радиусы: `Radius {0}` в `theme/src/lib.rs` + обнулены жёстко зашитые 8/2/1 px в `sidebar.rs`, `lists.rs`, `general.rs`; в выпадающих списках остаётся 4 px из `rune-kit`.
- Сборка: нужен rustup `1.99.1` (oxc 0.156 требует rustc ≥1.97, в системе 1.94); Vulkan-фича выключена (нет `vulkan-headers`), BLAS через симлинк `~/.local/lib/libopenblas.so → /usr/lib/libcblas.so` + `LIBRARY_PATH`; `build.rs` больше не требует openblas безусловно. Команда: `LIBRARY_PATH=$HOME/.local/lib cargo +1.99.1 build --release --bin hex` (~3 мин инкрементально).
- Установлено поверх `~/.local/share/hex/versions/3.4.0/hex`; оригинал — `hex.orig`, `install.json` → `.bak` (автообновление отключено). Откат — вернуть оба файла.
- HUD диктовки (пилюля при Super+C) живёт в `src/rune_hud.rs` + `src/rune_hud/dot_scope/scope.rs`: радиусы NOTCH/ISLAND/EARS и `field_radius` обнулены, цвета палитры `palette()` переведены на gruvbox (fg `#ebdbb2`, blue `#83a598`, red `#fb4934`, фон `#1d2021`, рамка `#504945`).
- Проверка внешнего вида: `hex app -- --snap out.png --scene menus|history|commands` (нужна фича `tooling`), плюс живой скриншот окна.
- Открыто: скрипта синхронизации с upstream нет (нужно: git pull обоих репо, перегенерировать тему, пересобрать); для паритета с оригиналом поставить `openblas` и `vulkan-headers`.

## 2026-11-19 — Hex (локальная диктовка) установлен

- Hex 3.4.0 поставлен официальным `install-linux.sh` (проверяет sha256 + ed25519, sudo не нужен) в `~/.local/bin/hex`; автозапуск — `~/.config/autostart/anomaly.hex.desktop`, юнит `hex.service` (disabled, стартует через autostart). CLI: `hex status|start|quit|model|settings|transcribe|window`.
- Модель: **parakeet_v3** (`parakeet-tdt-0.6b-v3-Q8_0.gguf`, 739 МБ) — автоопределение языка, ru+en. Проверено `hex transcribe` на ru/en TTS-сэмплах (Google TTS → ffmpeg 16k mono): распознала обе фразы дословно.
- `transcription.language` read-only и берётся из локали (`en_US`), но parakeet_v3 всё равно понимает русскую речь. Nemotron 3.5 (751 МБ) качал как альтернативу — не нужен.
- Хоткей у Hex по умолчанию `option+space`, но Alt+Space конфликтует с Firefox, поэтому диктовка повешена на **`$mod+c` (Super+C)** в Sway; `paste-last` не нужен — у пользователя `$mod+v` = cliphist. Ввод через `wtype`/`wl-clipboard` (оба стоят).
- **На Sway нет портала `org.freedesktop.portal.GlobalShortcuts`** → Hex не может сам привязать хоткей (в логе `no GlobalShortcuts portal`). Решение: биндинги в `~/dotfiles/sway/.config/sway/config`: `bindsym --to-code $mod+c exec ~/.local/bin/hex dictation toggle`; `shortcut_mode` переведён в `toggle`. Проверено инъекцией реального Super+C через `ydotool` → `Capture recording`. Живая диктовка проверена и через виртуальный микрофон (null-sink + TTS wav → верный текст).
- На диске 3 модели ~2.1 ГБ: нужная parakeet_v3 + лишние nemotron (~717 МБ) и parakeet_unified_en (~698 МБ) — удаление не подтверждено.

## 2026-11-19 — Waybar: модуль туннеля + единый стиль правой части

- Добавлен `custom/vpn` (`waybar/scripts/vpninfo.sh`): `hy2` (aqua) когда sing-box активен, `off` (gray) когда нет; в тултипе endpoint и счётчики `hy2/direct` из Clash API. Клик → `scripts/vpntoggle.sh` (`sudo -n`, иначе kitty с вводом пароля), правый клик → `vpn live`.
- `netinfo.sh`: длинный IP заменён на `wi 65%` / `eth` / `off`, IP и SSID остались в тултипе, туда же добавлена строка `tunnel: hysteria2 up`.
- `config`: `power-profiles-daemon` balanced `bln` → `bal` (в один ряд с `eco`/`prf`).
- `style.css`: `#custom-vpn` — aqua, `.off` — gray. Все `border-bottom-color` заменены на явные `border-bottom: 2px solid <color>`: у `mic` базового правила не было вообще, и полоска пропадала (базовый `.modules-right > widget > *` до него не доставал).
- Цвета правых модулей: два соседних не повторяются (`ru` aqua, трей gray, `vol` green, `mic` aqua, `bl` yellow, `kbd` green, `hy2` aqua, `wi` blue, `bt` green, `bal` orange, `bat` green, питание red) — проверено сэмплингом цвета подчёркиваний на скриншоте (0 повторов). У `custom/prayer` подчёркивание убрано.
- Спейсинг: зазоры были 4/10/16 px вперемешку — встроенные модули (pulseaudio, battery, power-profiles) рисуют бордер на виджете, кастомные на label, поэтому padding/margin считались по-разному. Общий селектор `.modules-right > widget`/`> *` в этом waybar не матчится; заменил на явный список из 12 ID с `padding: 0 5px; margin: 0 2px; border-bottom: 2px solid transparent` (16 → 8 → 4 px по просьбе). Проверено по пикселям: все зазоры ровно 4 px.
- Всё в `~/dotfiles/waybar/.config/waybar/` (stow), `setup-health` — PASS (0 FAIL, 3 предсуществующих WARN).
- Открыто: для мгновенного клика нужен sudoers drop-in `/etc/sudoers.d/vpn-waybar` (start/stop/restart sing-box без пароля) — команда выдана; без него клик открывает kitty с sudo.

## 2026-11-19 — VPS: AmneziaWG + Hysteria2 против DPI (КЗ)

- На `89.167.79.221` (Hetzner FI) добавлены: `awg0` (AmneziaWG, UDP 51831, DKMS-модуль под 6.8.0-149, подсеть `10.8.0.0/24`, пиры ноут .2 / PC .3 / телефон .4, обфускация `Jc=4 Jmin=40 Jmax=70 S1=50 S2=100 H1..H4`) и `hysteria2` (UDP 8443, obfs salamander, самоподписанный CN `www.bing.com`, masquerade на bing, юнит `hysteria`). Caddy (443/tcp + udp/h3) и `wg0` (51830) не тронуты. BBR+fq в `/etc/sysctl.d/99-bbr.conf`. ufw: `+51831/udp`, `+8443/udp`. Бэкап `wg0.conf` — `/root/wg-backup/`.
- Замер с ноута (Wi-Fi): hysteria2 **21.8 MB/s** против **10.5 MB/s** напрямую, TTFB youtube 265 ms. Причина — джиттер канала (mdev 42 ms), который QUIC+Brutal сглаживает.
- Клиентские файлы: `/tmp/opencode/awg/` — `laptop.conf`, `pc.conf`, `phone.conf`, `phone-hy2.png` (QR), `sing-box.json`, `install-singbox.sh`. Приватные ключи только на VPS `/root/awg-clients/` и локально; в git не класть.
- sing-box 1.14: старые форматы удалены — `dns.servers` нового вида (`type: https` + `domain_resolver`), обязателен `route.default_domain_resolver`, `sniff` в inbound убран (только route action), `detour` на пустой direct-аутбаунд запрещён (DNS-сервер без detour идёт через final).
- sing-box на ноуте установлен (`/etc/sing-box/config.json`, сервис active, TUN 172.19.0.1, внешний IP = VPS). Проверено: реклама режется (doubleclick → 0.0.0.0), HDrezka идёт **direct** (сокет sing-box с 192.168.10.11 к CF, не через туннель), скорость ~10 MB/s — как напрямую (ранние 21.8 MB/s были всплеском, не воспроизвелись).
- Утечка плеера HDrezka: `stream.voidboost.one` (сменился TLD) уходил в `hy2` → заглушка «отключите VPN». Правило переведено с `domain_suffix` на `domain_keyword` `[voidboost, hdrezka, rezka, obrut]`. Для контроля добавлены Clash API `127.0.0.1:9090` и хелпер `~/.local/bin/vpn` (`status`, `live`, `test <домен>`, `direct add/list`, `on/off`).
- Открыто: проверка HDrezka в браузере (CF отдаёт JS-челлендж curl'у), импорт hysteria2 QR в Hiddify на телефоне, исключения приложений (браузер HDrezka, банки), решение по PC (лежит только `pc.conf` для awg).

## 2026-11-18 — Qadam: превращение Jira-подобного в CRM (gap analysis)

- Код: `~/projects/jira-ish/qadam-web` (Angular) + `~/projects/jira-ish/ozimiz-project-management` (ASP.NET, `Ozimiz.Core/Entities`, 66 сущностей). Сейчас это Jira+EDMS: `Issue`(+Status/Type/Priority/Sprint/StoryPoint), `Document`+`ApprovalRoute/Stage/Task`, `Counterparty`, `Product`(только Name), `Comment` (Issue/Wiki/Document), `Notification`+`TelegramIntegration`, `Dictionary`, `Organization/Member`, `AspNetUserActivity`, `Upload`.
- CRM-сущностей нет вообще: ни `Deal`, ни `Pipeline`, ни `Stage`, ни `Contact` (проверено grep'ом по обеим репам и веткам).
- План (переиспользуем): `Comment` += `DealId`; `Upload`/`Notification`/`Dictionary`/`AspNetUserActivity`/`Organization`/отчёты/доска — как есть; `Counterparty` = «Компания».
- Добавить: `Deal`, `Pipeline`, `DealStage` (не `IssueStatus`!), `Contact` + связи, `DealItem` (+`Product.Price`), `DealStageHistory`; активности = `Issue.DealId` + значения `IssueType`, а не новая сущность.
- YAGNI сейчас: отдельный `Lead` (это стадия), кастомные поля, счета/PDF, почта/телефония, импорт/экспорт.
- Макет доски (Gruvbox + corporate-тема) лежит вне реп: `~/projects/ozimizedu/crm-board-mockup.html`.

## 2026-11-18 — Gruvbox 4K wallpaper pack (ink + real mountains only)

- Added 32 wallpapers to `~/Wallpapers` (own GitHub repo `amir1330/Wallpapers`), all 3840×2400 (2× 1920×1200 panel). After review removed objects/streets/books/music/forest/coast/abstract and then the synthetic/AI-looking pieces, keeping **8**.
- Kept: `gruvbox-light-ink-mountains`, `light-ink-landscape`, `mountain-ink`, `white-mountain`, `mountain-peaks`, `alpine-dusk`, `canyon`, `lake-cabin`.
- Removed as AI/synthetic: the perfect-reflection teal lake (`mountain-lake`) and the geometric mountain/sun logo (`mountain-logo`). Policy now also says no AI-generated images.
- Sources: `AngelJumbo/gruvbox-wallpapers` + `dharmx/walls/gruvbox`, curated by eye. Hard filter: no people/animals/creatures, no eyes/faces/skulls, no rainbow/pride imagery.
- Added `~/Wallpapers/README.md` with sources + policy. All removed files are recoverable from `/tmp/opencode/wp-final`.
- Not committed/pushed: repo already had 12 unstaged deletions from earlier user work; staging only the 8 new files + README needs an explicit order.

## 2026-11-18 — Moonlight/Sunshine streaming both directions

- Network fix: PC's `pc_wg` was full-tunnel → WireGuard WFP kill-switch blocked all non-tunnel traffic (LAN dead, PC couldn't even ping its gateway). Replaced by split tunnel `pc_wg_split` (`AllowedIPs 10.0.0.0/24`, new keypair, VPS peer rotated, backup `/root/wg0.conf.bak-*`), imported into the Windows GUI from `C:\Users\iskak\Downloads\pc_wg_split.conf`. LAN streaming now ~2 ms.
- PC: Sunshine fresh config (`nvenc`, `nvenc_preset p1`, `nvenc_twopass disabled`, ipv4, upnp off, LAN web UI), creds `amir / Gruvbox-PC-2026`; Moonlight installed + config 1920x1200/60/50 Mbps/packetsize 1024.
- Laptop: Sunshine user service `app-dev.lizardbyte.app.Sunshine.service`, fresh config (`capture wlr`, `encoder vaapi`, `output_name HEADLESS-1`), creds `amir / Gruvbox-Laptop-2026`; Moonlight at 50 Mbps.
- "PC as second monitor of the laptop" works via a Sway headless output: `~/.scripts/second-display` (create HEADLESS-1 @1920x1080, position 1920 0) wired into sway config with `exec_always`; Sunshine captures that output, PC Moonlight shows it fullscreen.
- Blocker: VDD (virtual display on the PC, for laptop-as-second-monitor when PC is host) — winget package `VirtualDrivers.Virtual-Display-Driver` ships only ARM64/x86 INFs (`MttVDD.inf`), no x64, so no virtual monitor appears. Needs the official x64 release or the VDD Control app.
- Pairing was **already in place** (laptop Sunshine trusts the client identity `pc1330`), so no PIN step was needed — my "pairing missing" diagnosis was wrong.
- **Root cause of "nothing changed on the PC":** GUI apps launched over SSH run in session 0 and are invisible. Launch interactive apps with a scheduled task (`schtasks /create /tr ... /it`) — required `-ExecutionPolicy Bypass`, otherwise `Last Result: 1`.
- Laptop streaming modes via `~/.scripts/stream-display {second|mirror}` (rewrites `output_name` to `HEADLESS-1` or `eDP-1` and restarts Sunshine). `HEADLESS-1` = the PC working as a real second monitor.
- Sunshine unit override at `~/.config/systemd/user/app-dev.lizardbyte.app.Sunshine.service.d/override.conf` (XDG_RUNTIME_DIR/PULSE_SERVER/DBUS address). Cosmetic leftover: startup logs `Failed to create client: Daemon not running` (tray/portal), video unaffected.
- VDD uninstalled (winget build lacks an x64 INF) → PC-as-host is mirror-only until a working virtual display driver is installed. All my temp artifacts removed from the PC (`C:\wgtmp`, scheduled tasks, Desktop conf).
- **No autostart (on request)**: laptop Sunshine `systemctl --user disable --now`; the Sway headless output is no longer created at login (removed the `exec_always`), and `HEADLESS-1` must be removed with `output <name> unplug` — sway reuses/increments the name (`HEADLESS-2`, `-3`…), so scripts must detect any `HEADLESS*`. PC Sunshine set to Manual + "Start Sunshine" desktop shortcut.
- Aliases (`~/.scripts`): `stream-host on|off|status` (creates headless output, sets `output_name`, starts/stops Sunshine), `stream-pc` (opens Moonlight on the laptop), `second-display on|off|status` (headless output only). Verified full on/off cycle.

## 2026-11-18 — jira-ish running locally (Ozimiz API + qadam-web)

- Stack: `Ozimiz.Web` on `http://localhost:5076` (`dotnet run --launch-profile http`, log `/tmp/opencode/ozimiz-api.log`) and qadam-web on `http://localhost:4200` (`npx ng serve`, log `/tmp/opencode/qadam-dev.log`). Node 26 is unsupported by Angular 18 (warning only, build works); npm 12 blocks install scripts but esbuild's binary still works.
- DB: restored the old `postgres-ozjira.sql` dump into `dev-infra` → `oz_jira_db` (1 project "name"/code, 4 statuses, 3 issues, org "danguen"). `appsettings.json` still says `postgres/postgres`, so I created a superuser role `postgres` with password `postgres` in the shared instance instead of editing the repo.
- Seeded logins (registered through `/api/Auth/register`, which requires `inviteType` even with no token): `admin@local.test` / `Admin123!` (project owner + org member + role `Admin`) and `dev@local.test` / `Dev12345!` (member + role `User`). The pre-existing `amir@test.com` has no known password.
- Gotchas: backend auto-runs `Database.Migrate()` at startup (applied `AddRootCauseToIssue`); the login page exposes no useful a11y refs, so it was driven with JS value setters + click; `/project/:id/board` shows columns even with no active sprint.
- Open loop: demo data is thin — no sprint, 2–3 issues; user may want richer seeding.

## 2026-11-18 — One dev Postgres for all projects (`~/projects/dev-infra`)

- User asked whether to replace Dockerised Postgres with a system-wide install for all dev projects. Verdict: no — Arch ships PG 18 while projects pin `postgres:16`, host major upgrades become dump/restore chores, and one cluster means one blast radius. A single *shared container* gives the same convenience with version pinning.
- Inventoried every cluster on the box (Docker only; `/var/lib/postgres` exists owned by `postgres` from Jul 25 but the package is absent — unverified without sudo). 11 clusters across 7 containers + 4 orphan volumes; interesting finds: `postgres` container held **`oz_jira_db`** (jira-ish), `medcrm-postgres` held `math_app_db` and 6 `medicaldb_verify*` copies, and `medcrm_design`/`medicaldb_prod` existed twice with different sizes.
- Role discovery on orphan volumes: guessing roles failed; `postgres --single -D /var/lib/postgresql/data postgres` with SQL on stdin bypasses auth — that's how `coffee` (erassyl) and `marketplace` (infra) were found.
- Backed up all 11 clusters with `pg_dumpall` → `~/pg-backups/*.sql` (324 MB, all verified `cluster dump complete`), then deleted every Postgres container and volume. Round-trip tested a restore, then dropped the test DB/role.
- New stack `~/projects/dev-infra/docker-compose.yml`: `postgres:16-alpine` on `127.0.0.1:5432` (admin/admin, `pgdata` volume, healthcheck) + `dpage/pgadmin4` on `127.0.0.1:5050` with `pgadmin-servers.json` pre-registering the server. pgAdmin rejects `admin@localhost` (needs a dotted domain) — use `admin@example.com`. README there has restore/reset recipes.
- Lessons: pg_dumpall output includes `template1` **and** the `postgres` DB sections; restoring several dumps needs `ON_ERROR_STOP` off because `CREATE ROLE postgres` repeats. Docker `ps -a --format` with `grep postgres` is the quick way to find stray DBs; `docker rm -v` does *not* delete named volumes.
- Open loop: user still has to restore whichever dumps they want; 26 GB of reclaimable Docker images left untouched.

## 2026-11-18 — Windows PC: SSH access for the agent

- PC: `10.0.0.4` over WireGuard (LAN `192.168.10.13` is dead while its WG is full-tunnel), Windows 11 Pro, Ryzen 5 5600, 15.9 GB, user `pc\iskak` (admin).
- Set up Windows OpenSSH server; laptop key `~/.ssh/id_ed25519` (`SHA256:boo7Ig…`, same as VPS) in `C:\ProgramData\ssh\administrators_authorized_keys`.
- Hardened: `PubkeyAuthentication yes`, `PasswordAuthentication no`, `KbdInteractiveAuthentication no`, `PermitEmptyPasswords no`, `MaxAuthTries 3` — inserted **before** the `Match Group administrators` block, service restarted, verified fresh key login works and password auth now returns `Permission denied (publickey)`. Backup: `C:\ProgramData\ssh\sshd_config.bak-harden2`.
- Reachability requires the laptop's `laptop_wg` up (full tunnel). Optional next: split-tunnel profile `laptop_wg_split` with `AllowedIPs 10.0.0.0/24`, and DHCP reservation for the PC.

## 2026-11-18 — one canonical Gruvbox across the desktop

- Single source of truth: `dotfiles/theme/.config/theme/palette.json` (morhetz Gruvbox, dark + light, roles base/chrome/raised/surface/border/fg/accent + semantic). No Material/contrast variants.
- New scripts: `theme-render` (python, renders every app artefact into `~/.local/state/gruvbox/{dark,light}`), `theme-apply dark|light|toggle` (flips `.../current`, reloads waybar/swaync/sway, kitty live repaint, GTK/Qt/icons, Rider scheme, opencode desktop bg), `theme-check` (asserts every hex is canonical). `wallpaper-picker.sh` and `ctl theme` now call `theme-apply`.
- Configs import/symlink state (`waybar/colors.css`, `swaync/colors.css`, `wlogout/colors.css`, kitty current-theme, btop gruvbox-live, qt5ct/qt6ct, gtk4 gtk.css + settings.ini, sway theme-colors, starship via `STARSHIP_CONFIG`, fastfetch wrapper, rofi via `@import`). Switching light↔dark leaves `git status` unchanged.
- GTK: installed `~/.themes/Colloid-Yellow-{Dark,Light}-Gruvbox`, built from Colloid with palette patched to exact morhetz (`dotfiles/gtk-theme/build-colloid.sh`, no sudo; uses local npm `sass` shim when sassc missing). GTK3 CSS audit: 0 off-palette colours.
- Fixes: light `aqua` was `#665c54` (now `#427b58`), sway `$yellow` override removed (light borders), kitty Pavel palette replaced with gruvbox-contrib mapping, btop typos (`#fb4394` etc.) gone, Qt light scheme added, swaylock light via `lock.sh` args, nvim `contrast=medium`, opencode `theme.mode=system`, tuictl accent yellow (rebuilt), Firefox tab underline `#fabd2f/#b57614`.
- Verified: `theme-check` clean, `theme-apply light` + dark screenshots (Nautilus, pavucontrol, KeePassXC, rofi, wlogout, waybar), `setup-health` PASS (3 pre-existing WARN), switch-clean git status. Left theme = dark.
- Open loops: browsers/Rider need restart to repaint; Discord/Telegram/Steam/mpv/BambuStudio have own themes (not touched); old per-app `themes/dark|light` files and Catppuccin/Kvantum leftovers remain but are unreferenced; symlink targets are absolute `/home/amir1330/...`.

## 2026-11-18 — Dot scale: opcode bug + Rust/BlueZ bridge (fixes "does not scale")

- **Root cause of the dead readout**: the Dot tags weight notifications with opcode `0x01` (idle) or `0x02` — my parsers only accepted `0x02`, so every weigh-in was silently dropped while the link stayed "connected". Parse by command id: `0x01` weight, `0x05` battery, `0x03` ack/ignore. Live frame proof: `a5 5a 01 01 00 09 00…` at 0.0 g, ~1 Hz idle.
- Transport moved into Rust: `server/src/ble.rs` (bluer 0.17) owns the BlueZ connection, reconnects with backoff, parses frames, broadcasts snapshots. Endpoints: `GET /api/scale`, `GET /api/scale/events` (SSE), `POST /api/scale/tare`. Page prefers it and only falls back to Web Bluetooth when `/api/scale` is absent; header shows `bluez`, footer `rust · bluez`, no connect button in that mode. Peak readout removed on request.
- Verified on hardware: auto-found `60:D8:77:C4:72:3F`, battery ~85%, weight frames 1 Hz, tare 204, SSE replays current snapshot then live changes, `svelte-check` clean, console clean.
- bluer gotchas: default features are **empty** → need `features = ["bluetoothd"]`; `CharacteristicWriteRequest` lives in `bluer::gatt::remote`; `notify()` stream needs `pin_mut!`; writes use `write_ext(.., WriteOp::Command)`.
- Static serving bug worth remembering: `ServeDir` sends no `Cache-Control`, so Chromium reused a stale `index.html` and rendered the old build (looked like the API had failed). Added axum middleware: `no-cache` for HTML/API, `public, max-age=31536000, immutable` for `/_app/immutable/`.
- Headless `chromium --screenshot` now hangs while the page holds the open SSE stream (virtual time never settles); use the in-app browser for visual checks.
- Open loop: user still has to confirm a non-zero reading + tare with a cup on the scale. Server was left running detached (log `/tmp/opencode/scale-server.log`).

## 2026-11-18 — Timemore Dot scale app (`~/projects/scale`)

- Stack: Rust axum host (`server/`, 127.0.0.1:8787, `/api/health`, SPA fallback) + SvelteKit 3 / Svelte 5 static SPA (`web/`, adapter-static `fallback: index.html`). `./run.sh` builds web then `cargo run --release`. Gruvbox dark, one page: grams, timer, battery, big tare, raw-frame log, `?demo=1` for fake pour; `t`/`c` keybinds.
- SvelteKit 3 gotchas: no `svelte.config.js` — `sveltekit({ adapter })` goes in `vite.config.ts`; `$lib` is now `#lib`; generated `$app/tsconfig` pins `types`, so `@types/web-bluetooth` only applies if the project tsconfig sets `"types": ["$app/types", "web-bluetooth"]`.
- TS 6 typed arrays: `BluetoothRemoteGATTCharacteristic.writeValue` needs `Uint8Array<ArrayBuffer>`; a bare `Uint8Array` return type fails to compile.
- Firefox preflight: rfkill unblocked, WebBT manifest + `webbt@ff` extension still in place. Opened `http://127.0.0.1:8787` in the running Firefox (that instance has no 9222, so no BiDi driving).
- Superseded by the entry above for protocol details, transport and open loops.

## 2026-11-18 — Web Bluetooth in Firefox via WebBT + waybar BT toggle

Goal: make Firefox handle BLE devices like Chrome. Gecko has **zero** Bluetooth code (verified: no `navigator.bluetooth`/`dom.bluetooth` strings in `libxul.so` or `omni.ja`), Mozilla position is negative (bug 674737), so it cannot be enabled — only bridged.

Installed **WebBT 0.6.0** (`stevennyman/webbt`, MIT, AMO-reviewed, signed):
- Server: `WebBT-Server-for-Firefox-0.6.0-linux.tar.gz` (sha256 `27ff027…`) → `~/.local/share/webbt-server/BLEServer` (user install, no sudo). `uninstall.sh` documented in README.
- Installer bug: probes only `/usr/sbin|/usr/bin/bluetoothd`; Arch has `/usr/lib/bluetooth/bluetoothd` → worked around with `PATH=/tmp/opencode/bt-shim:$PATH ./install.sh --user` (symlink shim, no system change). It also false-positives "Flatpak Firefox detected" because `~/.var/app/org.mozilla.firefox` exists — harmless extra wrapper.
- Manifest: `~/.mozilla/native-messaging-hosts/webbt.server.json` (`allowed_extensions: [webbt@ff]`). Confirmed this is the path Firefox 160 reads **even though the profile lives at `~/.config/mozilla/firefox/…`** (user manifests root is `$HOME/.mozilla`, not XDG).
- Extension installed by handing the XPI to the running instance (`firefox /path/webbt-0.6.0.xpi` → prompt → Add); profile `extensions.json` shows `webbt@ff` active, signedState 2.
- Verified live on `http://127.0.0.1:8765/` (threw away the python harness): `typeof navigator.bluetooth === "object"`, `getAvailability() === true`, `requestDevice()` → picked `TIMEMORE_Dot`, `gatt.connect()` connected, **5 primary services**. BLEServer spawns on demand.
- Known gaps in WebBT: `requestLEScan`, serviceadded/changed events, `getIncludedServices`, `availabilityChanged` unimplemented.

Bluetooth itself was **rfkill soft-blocked** (`ideapad_bluetooth` + `hci0`) which is why `Powered: no` despite `bluetooth.service` active. `rfkill unblock bluetooth` fixed it. Waybar had no toggle at all (`on-click` opened `bluetui`), so added `waybar/.config/waybar/scripts/bttoggle.sh` (drives rfkill **and** `bluetoothctl power`, refreshes bar via `signal 8`) and changed `custom/bluetooth`: `"signal": 8`, left-click = toggle, right-click = bluetui. Tested on→off→on.

### userChrome polish (same session)

- Rounded card that survived every earlier sweep = **`#tab-preview-panel`** (tab hover preview, not a menu). Only it re-declares `--panel-border-radius` (`= --border-radius-large` under `browser.nova.enabled`, default true), so a root-level token never reaches it. Radius is painted on `panel::part(content)` from that token → fixed by setting the token **on the panel** with `!important`, plus squaring its children / `#tab-note-preview-panel`.
- Selected tab (vertical tabs are on: `sidebar.verticalTabs=true`): fill was `transparent`, so only the underline showed. Fill is painted on `.tab-background`, sized `calc(100% - 2 * --tab-margin-inline-inner)` while the underline is a `box-shadow` on the full-width row — hence "line wider than fill". Fixed with `--tab-margin-inline-inner: 0` + `width: 100%` on `[orient="vertical"] .tab-background`.
- Colours now follow waybar's own tokens (`colors.css`): selected `#32302f` = `@bg-alt` (not Gruvbox `bg1 #3c3836`, which looked brown against the `#282828` strip), hover = `color-mix(#32302f 55%, #282828)`.
- Content-area corner (`--content-area-start-radius` on `#tabbrowser-tabbox` / `.browserContainer`) forced square.
- Lesson: `firefox chrome://restart` from a shell does **not** work (chrome:// URLs are refused from outside); the user has to type `chrome://restart` themselves.

### WireGuard on server1330 (same session, correcting a hardening mistake)

- VPS runs `wg-quick@wg0`, **UDP 51830**, peers `10.0.0.2`–`10.0.0.6`; laptop is `10.0.0.3` via NetworkManager profile `laptop_wg` (GUI profile `~/.config/wireguard-gui/profiles/laptopwg.conf`, full tunnel `AllowedIPs = 0.0.0.0/0`, `PersistentKeepalive = 20`, endpoint `89.167.79.221:51830`).
- **Mistake**: the hardening pass deleted the ufw rule `51830/udp` as "unexplained". Cause of the misdiagnosis: `ss -tulpn` is TCP-only and WireGuard has no visible process entry, so the port looked unused. Lesson: map every rule to a service first, and use `ss -lunp` for UDP.
- Why it kept working for hours anyway: ufw allows `RELATED,ESTABLISHED`, and the server's own handshake/keepalive traffic kept a UDP conntrack entry alive, so peer replies matched it. It died when that entry expired (~02:13, handshake went stale) and would also have died on any reboot.
- Fixed: `ufw allow 51830/udp comment 'wireguard'` (both v4+v6). Verified end to end: tunnel up → `ping 10.0.0.1` 58 ms via VPS, server showed a fresh handshake (18 s old) and growing counters; tunnel down → default route back to `192.168.10.1` on wlan0, internet fine. `ssh -o BindAddress=10.0.0.3 root@10.0.0.1` failed only on host-key verification (known_hosts), not the tunnel — untested further.
- Remaining rule deletions from that pass are correct: `4430/tcp` was MeshCentral, now only reachable through Caddy on 443.

### Token-budget setup (same session)

Context: OpenCode Go allowance — 5-hour window = 20% of monthly, weekly = 50%, monthly resets 13 Dec. Measured at ~30% monthly. Endpoint: `opencode api get /api/experimental/usage/limits`.

- Skills: created `~/.opencode/skills/ozimizedu-review/SKILL.md` (MA-196 rules moved out of AGENTS.md) and trimmed `dotfiles/agents/AGENTS.md` 58 → ~24 lines, added a rule to load `token-frugal` at the start of any multi-step task. Rationale: AGENTS.md is re-sent every request in every project; the OzimizEdu block was dead weight outside those repos.
- `~/.config/opencode/opencode.json` migrated V1 → V2 (`provider`→`providers`, `npm`→`package`, `options`→`settings`, package `@opencode/ai/providers/openai-compatible`). Backup: `/tmp/opencode/opencode.json.bak`.
- Cost switches: `agents.compaction.model = opencode/deepseek-v4.1-flash-free` (summaries were billed at session-model rates), `agents.explore.model = opencode-go/longcat-2.5-free` (search loops on a free model), `compaction.buffer = 25%`, `warming = false`.
- New `dotfiles/scripts/.scripts/oc-usage` (`~/.scripts` is a symlink into dotfiles, so PATH already has it): prints used/left/resets per window, `-q` for one-line statusline output.
- Quirk: `~/.config/opencode` is a **symlink** into dotfiles, so the config watcher logs `inotify_add_watch ... Not a directory`; reload still happens (config.updated events fire). Harmless log noise, not a config failure.
- Note: `compaction.background: false` did not appear in `/api/config` output — either normalised away or unsupported; behaviour is correct either way.

## 2026-11-18 — VPS server1330 upgraded + rebooted

- Host `root@89.167.79.221` (`server1330`, Ubuntu 24.04.4 LTS, 2 vCPU / 3.7 GiB / 38 GB disk). Key-only SSH works with `BatchMode=yes`.
- Found: running kernel `6.8.0-111` while `6.8.0-149` was installed, `reboot-required` since 2026-11-14, 47 packages queued. Cause: unattended-upgrades enabled but `Automatic-Reboot` commented out, so kernel updates never activated.
- Did: `apt-get update && full-upgrade` with `--force-confdef/--force-confold` (47 packages, 0 left), then reboot. Verified after ~55s: kernel `6.8.0-149-generic`, no failed units, reboot flag clear, all 6 containers up (`telegram-queue-bot`, `jitsi-meet-{web,jvb,jicofo,prosody}`, `meshcentral`, all `unless-stopped`), `meet.abuyunus.cc` and `meshcentral.abuyunus.cc` both HTTP 200.
- Leftover: `/etc/default/grub.ucf-dist` (kept their `/etc/default/grub`, new default saved aside).
- **fail2ban is inert**: sshd jail reports 0 failed / 0 banned despite ~28k `Invalid user` lines, because the systemd backend's `journalmatch` points at `sshd.service` while Ubuntu's unit is `ssh.service`. SSH itself is already safe (`passwordauthentication no`, `permitrootlogin without-password`, root password locked `L`), so this is log noise not exposure.
- Stack on the box: Caddy (auto-TLS) → meet + meshcentral, Postgres 16 on localhost, ufw active. Open loop: fix the fail2ban journalmatch and decide on `Automatic-Reboot` for kernel updates.
- **Security review (no compromise found)**: root logins only from 10.0.0.3 via key `SHA256:boo7…` (683 uses); `queuebot` logins from 52.165.103.52 / 20.49.13.189 (Azure = GitHub Actions) with key `github-actions-queue-bot`. 0 password logins, root password locked, single UID 0, no empty passwords, no rogue cron/timers/units, no `/etc/ld.so.preload`, no `/tmp` executables, no suspicious history, kernel taint 0, `dpkg -V` clean apart from 3 intentional conffiles (nginx default site, Caddyfile, sysctl.conf).
- Notes from that review: second root key `SHA256:eNsP…` (added 2026-08-27) has **0 uses** — prune if not a backup key; MeshCentral runs `net=host` and ufw rule 4 exposes `4430` directly in addition to Caddy on 443; unexplained ufw rule `51830/udp`; no rkhunter/chkrootkit installed.

### Hardening pass (same session, applied)

- Backups of touched configs in `/root/hardening-backup-20261118-0013/` and `/root/.ssh/authorized_keys.bak-20261118`.
- fail2ban: `jail.local` rewritten — `backend = systemd`, `journalmatch = _SYSTEMD_UNIT=ssh.service + _COMM=sshd`, `ignoreip` covers `10.0.0.0/8` so the laptop/VPN can't be banned. It now reports failed attempts (was permanently 0).
- SSH: `/etc/ssh/sshd_config.d/98-hardening.conf` (sorts before the hosting panel's `99-dashboard.conf`, which matters because sshd takes the first value): `MaxAuthTries 3`, `LoginGraceTime 20`, `X11Forwarding no`, `AllowAgentForwarding no`, `ClientAliveInterval 300/CountMax 2`, `LogLevel VERBOSE`. Deliberately did **not** set `AuthenticationMethods`/`AllowTcpForwarding` to avoid lockout/tunnel breakage. `sshd -t` + reload (existing sessions untouched).
- sysctl: `/etc/sysctl.d/99-hardening.conf` (dmesg_restrict, kptr_restrict=2, yama ptrace_scope=1, log_martians, no source routes/secure redirects, icmp broadcast ignore). Left `rp_filter=2` because `ip_forward=1` is set.
- Firewall: removed `4430/tcp` (MeshCentral is proxied by Caddy to 127.0.0.1:4430 — verified `443` still 200 and `4430` now filtered externally) and `51830/udp`. Remaining: 22, 80, 443, 10000/udp, 4443/tcp.
- Keys: unused root key commented out (restore by uncommenting or from the `.bak`); 1 active key left.
- Patches: `Unattended-Upgrade::Automatic-Reboot "true"` + `Automatic-Reboot-Time "04:00"`, `needrestart` auto mode (`/etc/needrestart/conf.d/50-auto.conf`), `rkhunter` installed with a Sunday 05:00 cron and a clean `--propupd` baseline.
- **Gap left**: no backup strategy on the box at all (no restic/borg/rsync target found) — the most important remaining risk, needs a destination + credentials from the user.

## 2026-11-18 — Firefox made the default browser

- `xdg-settings set default-web-browser firefox.desktop` + `gio mime`/`xdg-mime` for `x-scheme-handler/http`, `x-scheme-handler/https`, `text/html`, `application/xhtml+xml`. Written to `~/.config/mimeapps.list`; verified with `xdg-settings get` and `xdg-mime query default`.
- Brave stays the browse-paired automation target (browse extension + Gruvbox theme untouched); nothing in sway/dotfiles hardcoded Brave except `wallpaper-picker.sh` calling `brave-gruvbox-switch`.
- `~/.mozilla` does not exist yet — Firefox 160 (deb, `/usr/lib/firefox`) has never been launched with a real profile, so the first launch creates `~/.mozilla/firefox/*.default-release`. No `chrome/` dir and `toolkit.legacyUserProfileCustomizations` unset.
- Firefox 160 has retired CDP; automation is WebDriver BiDi on `--remote-debugging-port` (verified: `session.new`, `browsingContext.create/navigate`, `script.evaluate`). `/json/*` endpoints 404, so CDP-style tooling does not work.
- Open loop: userChrome.css (Gruvbox + 2px `#fabd2f` active-tab underline) and/or BiDi launcher wrapper not set up yet — needs a profile to exist first.

## 2026-11-18 — Firefox look + agent driving done

- Real profile is at `~/.config/mozilla/firefox/o8ux1imh.default-release` (not `~/.mozilla`); `toolkit.legacyUserProfileCustomizations.stylesheets=true` was already set and a Gruvbox `chrome/userChrome.css` already existed (radii zeroed, orange `inset 0 2px` line on top).
- Edited that CSS only: active tab indicator moved to the bottom in waybar yellow — `box-shadow: inset 0 -2px 0 #fabd2f` (dark) / `#d79921` (light). Corners were already 0.
- New `scripts/.scripts/firefox` wrapper: `exec /usr/bin/firefox --remote-debugging-port=9222 "$@"` (BiDi on loopback). `~/.local/share/applications/firefox.desktop` Exec lines retargeted to it (backup at `/tmp/opencode/firefox.desktop.bak`) so xdg-open launches also expose the port.
- Set `browser.startup.page=3` in `prefs.js` before restarting so the 2-day session came back; verified restore (5 contexts / 9 tabs) and drove a tab to example.com over BiDi.
- BiDi gotcha: Firefox allows one active session, and a closed socket did not free it — call `session.end` in scripts, otherwise `session.new` fails with "Maximum number of active sessions".
- Open loop: their profile's URL bar renders a red diagonal hatch that a clean profile with the same userChrome does **not** — profile-specific (prefs/extensions), unrelated to the CSS edit; needs Browser Toolbox to pin down. (RESOLVED below: it is Firefox's `:root[remotecontrol]` automation marker, not a profile issue.)
- Tooling lesson: `pkill -f` / `pgrep -f` patterns match your own `bash -c` line and killed the shell three times; use `ps -C <comm>` or exact PIDs.
- **Solved the red urlbar hatch**: not a profile bug. Firefox's `urlbar.css` has a nested rule `& #urlbar > .urlbar-background` under parent `:root[remotecontrol]` — it marks a remotely-controlled window. It appeared only because the wrapper passed `--remote-debugging-port` on every launch (a clean profile without automation never showed it). Fix: `~/.scripts/firefox` is now a plain launch, `~/.scripts/firefox-auto` is the opt-in automation launch, and the `.desktop` Exec lines are reverted to `/usr/lib/firefox/firefox`.
- Chrome-context inspection recipe (useful later): `firefox --marionette` + `MOZ_REMOTE_ALLOW_SYSTEM_ACCESS=1`, length-prefixed JSON frames, replies are `[cmdID, id, error, result]`, `Marionette:SetContext {value:"chrome"}`, `InspectorUtils.getMatchingCSSRules(el, null, true)` names the winning rule and its parent selector; `WebDriver:ExecuteScript` in chrome scope can read computed styles.
- URL bar stayed pill-shaped because the fill element is `div.urlbar-background` (class, no id) — the userChrome rule used `#urlbar-background`, which matches nothing. Fixed by adding `#urlbar > .urlbar-background, .urlbar-background` to the zero-radius block. Same id-vs-class mistake existed in the earlier hatching attempts.
- Side effect seen: after enough SIGTERM restarts Firefox showed an about:sessionrestore tab instead of restoring the 9 tabs; `browser.startup.page` still not persisted (Firefox drops it). If it matters again, put it in the profile `user.js`, not `prefs.js`.
- **Why the address bar stayed a pill** (the real lesson): `userChrome.css` starts with `@namespace …xul`, so a bare class/id selector is namespace-qualified and only matches **XUL** elements. The address bar is HTML (`moz-urlbar`, `div.urlbar-background`, `div.urlbar-input-container`, `moz-button.searchmode-switcher`), so `.urlbar-background { border-radius: 0 !important }` never matched — proven by adding `#nav-bar { background-color: magenta }` (XUL, worked) vs probe colours on `.urlbar-background` (none rendered). Fix: `*|*#urlbar, *|*#urlbar *|*` plus `*|*.searchmode-switcher::part(button)` (the chip's pill lives in a `moz-button` shadow part). Two earlier theories were wrong: it was not the startupCache (clearing changed nothing) and not a specificity tie.
- Bookmarks toolbar: `browser.toolbars.bookmarks.visibility = "never"` plus a `#PersonalToolbar { display: none !important }` backstop in userChrome (the pref alone had shown the bar once, so belt and braces).
- Dropdowns needed a second lesson on top of the namespace one: when both the user sheet and Firefox's own sheets declare `!important`, an equal-specificity user rule **loses** (the user sheet is ordered before the browser's). `.subviewbutton` stayed at 16px until the selector got extra specificity via `:not(#zz)` (id that never exists) — `#appMenu-popup *|*:not(#zz):not(image)` now zeroes panels, menu rows, urlbar results, context menus and the select popup. Icon images are deliberately excluded so avatars stay round.
- **The panel rounding was the `:root` trap**: `:root` expands to `*:root` and the universal `*` is namespace-qualified, so `:root { --panel-border-radius: 0 }` never matched the HTML root. Panels paint their background from `panel`'s shadow `slot[part=content]` using `--panel-border-radius` (24px default), so the box stayed rounded even though `#appMenu-popup` computed 0px. Fixed by rewriting all three `:root` blocks as `*|*:root`, which also made the sheet's Gruvbox colour vars apply for the first time (nav bar went from Firefox's default `#3f4142` to their `#282828`). Verified: `--panel-border-radius = 0`, shadow slot radius 0px, app menu visibly square.
- **`::part()` is ignored in user sheets**: the search-engine chip (`moz-button.searchmode-switcher`, shadow `span[part=button]`) kept its 24px pill because `::part(button) { border-radius: 0 !important }` in userChrome does nothing (it works when injected as an author `<style>`, which masked the problem in testing). Fix: override the variable the shadow rule reads — `--button-border-radius: 0 !important` on `*|*:root` and on `.searchmode-switcher` / `#identity-box`; custom properties do cross the shadow boundary. Verified `0px` at startup.

## 2026-11-18 — Brave Gruvbox theme actually loads now

- Root cause found: the Gruvbox theme was staged (`~/.config/brave-gruvbox-theme/manifest.json`) but never loaded — no `--load-extension`, `extensions.theme` was null, so only the NTP pref colour landed. Brave had also been started directly by `browse install` (`/opt/brave-bin/brave <store-url>`), bypassing the wrappers.
- `scripts/.scripts/brave-gruvbox-launch`: now passes `--load-extension=$HOME/.config/brave-gruvbox-theme` (theme flag applies; `extensions.theme` set with pack path). `scripts/.scripts/brave` (PATH shadow) now just execs the launcher, so one place owns the flags.
- `scripts/.scripts/brave-gruvbox-switch`: NTP colour needs `show_background_image = True` + `custom_background_enabled = True` + `background = {type: 'color', selected_value: '<hex>', random: False}`. With `show_background_image=false` Brave's refresh NTP paints its own default gradient and ignores the colour. Dropped the speculative `show_branded_background_image` key (not in Brave's pref registry).
- Verified: `--ntp-background: #282828` persists across 3 reloads; chrome frame `#1d2021`, toolbar `#32302f`, tab text yellow; `setup-health` PASS (0 FAIL, 3 pre-existing WARN).
- Notes for next time: Chromium has **no userChrome.css** (UI is native Views); only theme-extension colours + NTP bg are reachable. Brave's refresh NTP uses `brave.new_tab_page.*` prefs; `browse navigate` refuses `brave://` URLs, so settings pages must be driven by hand or via CDP with `--remote-debugging-port` (temporary).
- Uncommitted (dotfiles stow); user did not ask for commit/push.
- Asked for square corners + waybar-style active-tab underline. Corners: only `brave.web_view_rounded_corners` (already false) is configurable; tab/omnibox/button corners are native Views — tested `--disable-features=ChromeRefresh2023` in a throwaway profile, tabs stay rounded and the UI regresses, so refresh stays on. Underline: no theme/flag exists (theme API is colors only); Chromium only underlines *tab groups* (`BraveTabGroupUnderline`). Instead made the active tab read as a highlight: dark manifest `background_tab`=frame `#1d2021`, `toolbar` `#3c3836`, dimmer `tab_background_text` `#928374`; light manifest `background_tab` `#d5c4a1`.

## 2026-11-18 — browse (real browser for agents) installed

- Ran `~/.local/bin` installer from https://opencode.ai/browse/install (v0.1.4, stable channel, checksum-verified); binary at `~/.local/bin/browse`.
- Added as local MCP server in `~/.config/opencode/opencode.json` (`browse mcp`); tools appear as `browse_*` only after OpenCode reloads MCP servers (restart needed).
- Paired browser: **Brave** (`brave-laptop1330`, default) — this machine has no Google Chrome; Brave is the Chromium/Chrome-family browser (`xdg` default too). Relay on `http://127.0.0.1:19988`.
- Smoke-tested via CLI: `browse navigate https://example.com` → snapshot → `browse tabs close` all OK.
- Other agents detected (Claude Code, Cursor, Codex, Gemini CLI, Antigravity) were NOT wired; add with `browse install --agent <names>`.

## 2026-11-12 — telegram-queue-bot /exam command (deployed)

- Added `/exam` admin command: generates a mixed Russian/Arabic exam result card.
- Wizard flow: inline buttons choose джуз/хизб → inline list of sections → ForceReply for student name → ForceReply for grade (0-100) → bot posts formatted result.
- Sections: for джуз (`جزء عم`, `جزء تبارك`, `جزء قد سمع الله`); for хизб (`حزب الأعلى`, `حزب عم`, `حزب الجن`, `حزب تبارك`, `حزب جمعة`, `حزب قد سمع الله`, `حزب الرحمن`).
- Score converted to Eastern Arabic digits in the report; Arabic grade text only for 70-100: 95-100 `ممتاز جداً`, 90-94 `ممتاز`, 80-89 `جيد جداً`, 70-79 `جيد`; below 70 accepted but grade text left empty.
- New `handlers/exam_handler.py`; wired into `bot.py`, `command_menu.py`, `handlers/param_reply.py`, `README.md`.
- Committed `c544e8e`, pushed, CI run `43261718366` passed: build 26s, deploy 16s, container recreated on VPS.

## 2026-11-12 — telegram-queue-bot feature trim + defaults tune

- Removed from the bot per user request: language selector (`/lang` hidden; Russian stays default), `/header`, `/copy` alias, Jitsi integration (`/meet`, `/endmeet`, `JITSI_DOMAIN`), and all scheduled-question features (`/setask`, `/asks`, `/delask`, `/askduration`, `/askpost`).
- `/info` now shows only schedule/settings data, no command descriptions.
- Default lesson windows changed: `open_before_min=60`, `lifetime_min=300`; timer default already 420 s (7 min); timezone default `Asia/Almaty` kept.
- Deleted obsolete source files: `handlers/meet_handler.py`, `handlers/ask_handlers.py`, `tests/test_ask_wizard.py`, `tests/test_meet_ask.py`. Updated `README.md`, `.env.example`, `docker-compose.prod.yml` to drop Jitsi/ask refs and new defaults.
- Verified: `python -m py_compile bot.py handlers/*.py scheduler.py db.py message_builder.py command_menu.py` clean, `python tests/test_db.py` passes.

## 2026-11-10 — waybar internal-keyboard toggle (done, verified)

- New waybar `custom/keyboard` module: click toggles laptop kbd (`1:1:AT_Translated_Set_2_keyboard`, serio0) via `swaymsg input ... events disabled/enabled`, no sudo. Bar shows `kbd` (green) / `kbd off` (gray), tooltip explains state.
- New `waybar/.config/waybar/scripts/kbdtoggle.sh` (`toggle|on|off`, status JSON single-line for this waybar build, signal 9 refresh, interval 5s). Wired after `custom/backlight` in `config` modules-right + block; CSS `#custom-keyboard` green / `.off` gray.
- Verified live: off->send_events=disabled, on->enabled, left ON; config JSON ok, sway reload, waybar respawned, grim screenshot shows `kbd` in bar, `setup-health` PASS (0 FAIL, 3 WARN pre-existing). External ZMK pzl40 + ydotoold + power buttons unaffected.
- Safety: TTY consoles bypass sway (recovery hatch); if external disconnects while internal off, no kbd in sway. Uncommitted (dotfiles stow); user did not ask for commit/push.

## 2026-11-02 — gestures dead: stale libinput-gestures after sway restarts

- Sway restarted twice (22:42, 23:03, reason unknown — user relogs?) leaving old libinput-gestures bound to dead socket (PID 1824). Fix: killed stale, relaunched both daemons via current sway exec (gestures + swayidle before-sleep-only). Verified running.
- Footgun x2: `pkill -f "pattern"` matches own shell — use `pgrep -f "[p]attern"` bracket trick. Recurring theme: any sway restart orphans socket-bound daemons (gestures, manually-started swayidle); autostart execs only run at sway start.

- v1 bug (user-reported): swayidle 180s idle-suspend fired its debt right after quick close-open. Fixed: suspend scheduled ONLY on lid close (`lid.sh` → `systemd-run --user --unit=lid-suspend --on-active=180s systemctl suspend`), cancelled on lid open. Verified schedule+cancel cycle.
- Policy: lid close → lock + eDP-1 off; lid open → cancel timer + eDP-1 on. swayidle: before-sleep → lock only (time-based autolock REMOVED per user 2026-11-02). logind HandleLidSwitch=ignore (lid.conf). Internal kbd wake already disabled (serio0); XHCI/TXHC/PWRB stay (externals + button wake). mem_sleep default = deep.

- Stack: AUR `howdy-git` (native pam_howdy.so; v2 unusable — no pam_python.so on Arch), `python-dlib` rebuilt CPU-only (`_build_cuda=0` in yay cache; CUDA variant failed), IR sensor /dev/video2 (GREY), color /dev/video0, video1/3 empty metadata nodes. If4 = vendor emitter bridge, no driver.
- Emitter: `linux-enable-ir-emitter-git` v7 (stable 6.1.2 needs opencv4, system has opencv5-only). Wizard found unit=14 selector=6 via MANUAL mode (auto analyzer blind). Config ~/.config/linux-enable-ir-emitter.toml. PAM runs emitter each unlock: `auth optional pam_exec.so ... run --config ...` before howdy line. Models: all on IR (Front + 2nd), color model dropped, light-probe auto-switch removed from lock.sh as obsolete.
- lock.sh: us-layout switch + bg swaylock + ydotool Enter (YDTOOL_SOCKET explicit!) + wait. Gotchas fixed: swaylock `ignore-empty-password` dropped (empty Enter never reached PAM), YDOTOOL_SOCKET unset in sway env.
- Perf: cold ~1.2s + scan; 25/39 dark frames without emitter. /etc/pam.d/swaylock backed to .bak. Face pages in tuictl still hint-only.
- Open: archive control-center{,-qt} changes after tuictl accepted.
- Night test 2026-11-02: PASSED — locks opens by face in dark with emitter on. Brightness restored to 38%, /tmp captures cleaned.

- Symptom: tuictl painted solid black. Bisected via kitty+grim screenshots: Text ok, Select-in-constructor ok, in-place updates dead. Root cause: `Select()/Text()/Box()` constructs return VNodes (`h2(...)`), not live renderables — post-mount `sel.options=`/`title.content=` silently do nothing; remove/add re-render cycle also broke paint.
- Fix: `src/index.ts` rewritten on real instances (`new SelectRenderable/TextRenderable/BoxRenderable(renderer, ...)`), one persistent tree, in-place setter updates + requestRender. Verified by screenshots: hub live statuses, wifi scan list with * marker, Esc-back works, `bun test` 5/5, rebuilt binary renders too. dbg*.ts deleted.
- Change: `~/openspec/changes/tui-settings/` (9/9 done). Старые changes `control-center`, `control-center-qt` — в архив после приёмки TUI. Не закоммичено; бинарь проверен скриншотом, навигация Enter/Esc работает.

## 2026-11-01 — face-unlock + control-center plan (advised, not yet built)

- Box: sway 1.12 + swaylock 1.8.6 (PAM via /etc/pam.d/swaylock -> login), cam Chicony 04f2:b7b4 RGB-only 1080p (/dev/video0, no IR), no fprintd, no swayidle running, lock via `dotfiles/sway/.config/sway/scripts/lock.sh`.
- Face path advised: AUR `howdy 2.6.1-3` (pam_howdy.so, `sufficient` first in /etc/pam.d/swaylock, fallback to password). Warned: RGB-only = fails in dark, photo-spoofable, unlike real Hello IR.
- Polish path advised: tier0 swayidle auto-lock, tier1 rofi control-hub (omarchy-menu style, fastest), tier2 GTK4/libadwaita settings app (nmcli/bt/pactl/brightnessctl backend). Offered openspec change scaffold; user decision pending.

## 2026-11-01 — ncalayer needs JavaFX (java8-openjfx-bin, pending user install)

- Follow-up to wrapper fix: JVM starts now, but app dialog "Activator start error in bundle NCALayerServices [1]". Log `~/.config/NCALayer/ncalayer.log`: `NoClassDefFoundError: javafx/application/Platform` — Arch `jre8-openjdk` ships WITHOUT JavaFX (it's an optional dep `java8-openjfx`, not installed; no jfxrt.jar anywhere; official repos have zero javafx packages).
- Fix: `yay -S java8-openjfx-bin` (prebuilt, fast — do NOT use source `java8-openjfx`, hours-long build). Alternatives considered: zulu8-fx-bin/liberica full JREs (would need wrapper path change, more invasive). Wrapper `~/.local/bin/ncalayer` unchanged (picks up jfxrt automatically once installed).
- Open loop: user must run the yay command (needs sudo, agent has none) then `ncalayer` again.

## 2026-11-01 — ncalayer Java 27 startup failure (fixed via user-local wrapper)

- Symptom: `ncalayer` aborted instantly: `Warning: Java 8 recommended (found 27.0)` + `Error during initialization of VM ... Security Manager ... not supported` (Java 27 removed SM; even `-Djava.security.manager=allow` is fatal).
- Root cause (2 bugs in `/usr/bin/ncalayer`): (1) checks Java 8 at `.../java-8-openjdk/bin/java`, but Arch `jre8-openjdk` installs to `.../java-8-openjdk/jre/bin/java` -> missed, fell through to Java 27; (2) unconditionally passes `-Djava.security.manager=allow`.
- Fix (no sudo): new `~/.local/bin/ncalayer` wrapper (shadows /usr/bin via PATH) forces Java 8 (`jre/bin/java` first) and drops the dead flag, keeps PCSC smartcard autodetect. Verified: old launcher reproduces exact error (exit 1); new one starts JVM clean (no output, alive till SIGKILL). Java 8 present: 1.8.0_504.
- Open loops: optional permanent system fix needs sudo (`/usr/bin/ncalayer` patch: add jre path + only pass SM flag on JVMs that accept it); wrapper survives package updates so not urgent.

## 2026-10-31 — swappy fork: drag-hijack + native RU fixes (done, verified)

- Symptom: any stroke in swappy dragged its floating window. Proven client-side: `WAYLAND_DEBUG=1` showed `xdg_toplevel.move(seat, <press-serial>)` on first motion; sway innocent (wev clean, no bindings). Cause: canvas has no GtkGesture, so GtkWindow's built-in drag gesture claims every drag as a window move. Fix: bare `GtkGestureDrag` on painting-area (7 lines) — window backs off, painting via legacy handlers intact.
- RU: shortcuts were keyval-based (dead in JCUKEN). Added `keyval_to_latin()` positional normalizer (incl. Ctrl combos + uppercase); text entry still raw. Verified: RU layout + physical-Q keycode quits, EN unaffected.
- Fork: created `amir1330/swappy` via gh, cloned to `~/projects/swappy`, commit `de8d946` pushed. Binary installed to `~/.local/bin/swappy` (sway PATH lacks it, so `screenshot.sh` uses absolute path + fallback). `screenshot.sh` calls swappy directly; `swappy-run.sh` wrapper deleted (dotfiles commits `1c1047d`, `92f4401`, NOT pushed — user's other worktree changes left alone).
- Open loops: press Print to confirm live path; `setup-health` PASS (0 FAIL).
- Follow-up: brush smoothing — Catmull-Rom spline + round joins/caps in `render_brush` (commit `02d028b`, pushed, installed). Verified: fast 8-point arc stroke paints continuous 800px curve, 0 moves.

## 2026-10-30 — ozimizedu MA-196 enum migration done via file-redirect shell

- Shell stdout broken in session (all commands return empty); workaround: redirect to /tmp/opencode/*.txt and read. Builds/tests all executed this way.
- Did neighbor session's 4 blocked steps in math-api MA-196: fixed BugReportStatus.TODO->Todo (compile error), db rollback + migrations remove/add (single 20261030023720, varchar30), dotnet build 0 errors, backend restart + Migrate OK, ng build EXIT:0, smoke POST/GET/PUT green (strings in JSON, PascalCase in DB).
- Findings for neighbor: invalid enum in body -> English framework 400 (RU IsDefined message unreachable); POST/GET leak user.passwordHash+securityStamp (needs DTO); remote math.ozimiz.kz DB still on old int migration (deploy will fail without manual fix); 8 local test BugReports rows dropped by rollback. No commits/pushes (rule).

## 2026-10-30 — freed 122G poison scrape data (done)

- Disk was 100% full (996M free). Deleted all of `~/projects/poisonkz/stas-poison/data/` per user ("All parsed data"): images/ (123G, 235k files, 22k dirs) + products/ (316M JSON) + catalog.csv (13M) + scraper_state.db (11M) + test db + lock. Code, venv, logs kept; no crawler process running.
- Verified: `data/` empty, `df` now 67% (124G free).
- Note: re-crawl needed if data wanted back.

## 2026-10-29 — biliard2026 team mode (rewritten, done)

- User: 12 players, teams of 3, teams queue for table + rotation inside team. Rewrote app around teams: bulk paste + shuffled `auto teams` (size input, default 3), per-team roster order (top = next up, arrows reorder), table shows each team's rep, winners-stay/losers-to-back, played reps rotate to back of roster, `rot` button, team W/L + player W/L + history. localStorage key bumped to v2.
- Verified: node --check clean, 12-player auto-split (4x3), 20-round soak balanced 5/5 per team with no dupes, end/rotate ok, serving 200 on :8931. Server left running in background.

## 2026-10-29 — biliard2026 shot-by-shot match flow (done)

- User corrected the flow: not 1 rep per game — shots go one by one inside a team-vs-team match, potted ball = same team shoots again. Reworked table: scoreboard, "shoots:" bar, per-team shooter lists with highlight, `scored! +1` (same shooter continues), `miss` (turn passes, other team's next player steps up), `undo` for mis-taps, `wins match` ends it (winner stays, loser to queue back). Player W/L replaced by per-player pots count. localStorage key v3.
- Verified: node --check + scripted match (pots/misses/double-undo/win) all counts correct, rotation advances, screenshot checked for alignment.

## 2026-10-29 — biliard2026 free-for-all, crew preloaded (done)

- User: all teams play at the same time (T1vT2vT3vT4), plus pasted 13 names to preload. Reworked again: one game with all teams, shooting rotates T1->T2->T3->T4->T1, potted = same shooter again, miss = next team + missed team advances its shooter. Per-team `wins` ends the game (W to winner, L to rest). Removed team-queue UI. Auto-split now deals round-robin (13 -> 4,3,3,3). 13 names seeded as free agents on fresh state (KEY v4, old browser state resets).
- Verified: scripted 4-team rotation (no repeats per round), pot/undo/full-rewind/win counts, screenshot with real crew aligned.

## 2026-10-29 — biliard2026 game panel enlarged (done)

- User: scored/miss/undo is the live core, make it bigger. Game panel now full-width (grid-column 1/-1), turn bar 22/28px, shot buttons 22px flex-equal, ball counts 40px, start button bigger. Screenshot-verified aligned.

## 2026-10-29 — biliard2026 UI қазақшаға аударылды (done)

- Барлық UI қазақша: ойыншылар/командалар/ойын/есеп/тарих, батырмалар (түсті/тигізбеді/болдырмау/жеңді/ойынды баста/аяқтау), Ж/Ұ, доп, ескертулер мен растаулар, README. Команда аттары "Команда N". <html lang="kk">. node --check + скриншот тексерілді.

- New `~/projects/biliard2026/`: plain HTML+CSS+JS, no build/deps/server. Queue + table + W/L scores + history, 1v1/2v2 toggle, winners-stay/losers-rotate rule, gruvbox dark, square corners, localStorage only.
- Verified: `node --check` clean, headless logic test (1v1/2v2/12-player soak, no dupes), `python3 -m http.server` serves all 3 files 200. Fixed 2 real bugs found by tests: stray quote (syntax), queue not updated after round + dupes on skip.
- Run: open index.html or `python3 -m http.server 8931` in that dir.

Read this at session start. Append an entry at session end when something
worth remembering happened. Keep entries short and factual.

## 2026-10-22 — do NOT implement from a bare ticket screenshot

- User posted CDT-47 ticket ("add global exception handler") right after asking only to pull + create branches. I implemented the handler unasked; user told me to revert everything. Reverted: Program.cs restored, Infrastructure/ deleted, both cdt-47 branches left pristine at main. Rule: a ticket name/screenshot is NOT an implementation order — branches + pull only, wait for explicit task wording before writing code.

## 2026-10-22 — NEVER touch prod DB directly (user rule)

- User forbade direct prod DB writes after I renamed GOOGLE_ADS display name via SQL on medicaldb_prod. Reverted immediately (name back to 'Google Реклама'). Rule: no manual UPDATE/DELETE/DDL on medicaldb_prod ever — data changes only via reviewed code (migrations/seeds) or explicit per-case permission. Throwaway verify DBs are fine.

## 2026-10-21 — CDT-45 review fixes + duplicate rule (uncommitted, MRs open)

- ASP: controller actions Export->DownloadExport, Template->DownloadTemplate (routes unchanged); ClientExcelDtos kept single-file (ClientWriteDtos.cs has 4 types/file = convention, no split); counters renamed Created->CreatedCount, Duplicates->DuplicateCount, Errors->ErrorRows, OmittedErrors->OmittedErrorCount (DTO + internal result + mapping). Duplicate = phone(trim) AND first AND last (trim, collapse spaces, lowercase); one SELECT of 3 cols + in-memory HashSet, no loop queries.
- Front: exportClients via pipe(tap, finalize).subscribe() (error toast dropped per review); service interface + dialog template renamed to createdCount/duplicateCount/errorCount/errorRows/omittedErrorCount. Dialog #6 STOPPED per task condition: no global backend-message display (authInterceptor handles only 401/session; {message} consumed locally per-caller, dialog is 1 of 4 places surfacing it) — local error field kept, `failed` key kept, nothing invented.
- Verified on throwaway medicaldb_verify35 (prod clone, dropped after): import 10 rows -> created 3 (mother+son same phone, loner), dupes 4 (case/space variant of existing client, pair repeat x2, in-file twin), errors 3; export ok + 500 recovery; bad-ext/oversize messages shown, modal not stuck; imported no-referral client opens in list+card clean. Import SQL = auth lookup + 1 SELECT keys + 1 batched INSERT (unchanged count). Builds clean, console/pageerrors clean except 3 injected faults (500 + 2x400 resource + 1 uncaught HttpErrorResponse from bare subscribe on 500). Screens in _out/verify35-*. Not committed/pushed.

## 2026-10-22 — CDT-45 front: dialog upload via catchError/tap/finalize (uncommitted)

- `client-import-dialog.component.ts` upload(): pipe(catchError(set error, return EMPTY), tap(set uploaded+result), finalize(reset uploading)).subscribe() — no next/error callbacks; local error field + template output kept. Verified on throwaway medicaldb_verify36 (prod clone, dropped after): valid import result+list updated, bad-ext/oversize/500 messages shown, modal never stuck, PAGE_ERRORS 0, only 3 injected-fault resource lines in console. `npm run build` clean (1 pre-existing warning). Screens _out/verify36-*.
- 2026-10-21 19:33 pushed review batch: asp adfaebc (endpoint renames + duplicate rule), front c41a39b (tap-finalize + field renames). Branches in sync, trees clean.
- 2026-10-22 pushed omit->hidden: asp 6ba2ad2, front 23ff9d9. Trees clean, branches in sync.

## 2026-10-22 — cdt-46 schedule date buttons restyled (uncommitted)

- Branch cdt-46 (front only) from CDT-45-clients-excel @23ff9d9. Schedule date buttons switched mat-raisedButton->mat-strokedButton with .date-button look copied from calendar .fc-button (surface, 1px border, radius 8, 14px, primary hover border, .date-selected primary fill + shadow); selected via class binding instead of [color]; mobile overrides rescoped to button.date-button for specificity. Verified on throwaway verify38 (prod clone, dropped): screenshots _out/cdt46-calendar-buttons.png vs cdt46-schedule-buttons.png match. `npm run build` clean. Not committed/pushed.
- DONE lock removed per user (isAppointmentDone gate, banner, doneHint keys gone); per-row materials editing kept. Build clean. Not committed/pushed.
- cdt-46 procedures table fit: table-layout fixed + fixed column widths (120/auto/110/100/160/48) + shrinkable Material fields (min-width 0 + deep infix rule); tooth/cost/total/tech minimums lowered, tech header/label wrap allowed. Verified on throwaway verify39 (dropped): table 875px in 877px wrap, all columns + delete buttons visible, screen _out/cdt46-table-fit.png. Build clean. Not committed/pushed.
- 2026-10-22 pushed cdt-46 (front only): de47892 (allow edits after done), 6ed1078 (schedule buttons), ea235b8 (table fit). Tree clean, tracking origin/cdt-46.

## 2026-10-23 — CDT-47 front: global error handling (uncommitted)

- Front only, branch cdt-47. New: core/services/error-toast.service.ts (ErrorToastService: message resolve incl. Blob bodies + ValidationProblemDetails first error, 3s dedup, toast.error), core/interceptors/error.interceptor.ts (SKIP_ERROR_TOAST token, catchError->toast+rethrow, 401 silent), core/services/global-error-handler.ts (ignores HttpErrorResponse, else console.error + generic toast). app.config: errorInterceptor after authInterceptor + ErrorHandler provider. client.service importClients: SKIP_ERROR_TOAST. i18n errors.* x5 in ru+kz.
- Gotcha: export uses responseType blob so error.error is a Blob — parser reads text()+JSON.parse async. setTimeout-throw from page.evaluate runs in root zone and never reaches Angular ErrorHandler; runtime test used a temporary boom button in login (removed after, git status clean).
- 2026-10-23 double-toast cleanup: removed local toasts where global takes over (billing create, new-calendar loadUsers+loadAppointments, pricelist x7, mh-dialog toothReferences+pdf-export, file download x2, all-files getAllFiles); appointments-calendar getSummary got optional skipErrorToast=true (template error kept, caller passes true). Untouched partials: deleteTreatment + getTreatmentsByAppointment (mixed callers, out of listed scope — still double-toast, flagged for follow-up). Verified on verify45 (dropped): 15/15 — calendar/users-delete/users-pw/confirm/notifications/cashbox/pricelist exactly 1 toast/message; no-local x2 exactly 1 global; PAGE_ERRORS 0, console/network only injected faults. npm run build clean (1 pre-existing warning). Screens _out/cdt47-b*. Not committed/pushed.
- 2026-10-23 audit: SKIP added where ALL callers show local messages (appointment CRUD+confirm, cashbox 3 writes, billing update/delete/getByAppt, treatment debts/create/update, notification all, template+config CRUD, org CRUD, file getFiles/upload, activity getAll, client CRUD, user CRUD+get/changePw). Partial mixed-usage left untouched: billing create, appointment loadAppointments, user load/getDoctors, all pricelist service methods, toothReferences, getMedicalHistoryLogs, file downloadFile/getAllFilesByContainerClass, appointments-calendar summary. Verified on verify44 (dropped; cashbox never hit real backend): 16/16 — calendar/users-delete/users-pw/confirm/notifications/cashbox exactly 1 local toast, pricelist 2 toasts (documented partial), no-local x2 exactly 1 global. PAGE_ERRORS 0. Screens _out/cdt47-b*. Not committed/pushed.
- Verified on throwaway medicaldb_verify42 (prod clone, dropped): 25/25 scenarios — 400/404/409 messages, 403/500 bodies hidden, 422 first error, dedup 3->1, abort toast, SKIP import (local only), export 500 toast+button recovery, 401 -> /login with only auth toast, runtime toast + single console.error; PAGE_ERRORS 0, console/network only injected faults. npm run build clean (1 pre-existing warning). Screens _out/cdt47-0*. Not committed/pushed.

## 2026-10-22 — CDT-47 ASP: global exception handler (uncommitted, backend done)

- ASP only, branch cdt-47 (fresh main). New: MedCRM.Core/Exceptions/{BusinessException(base, message ctor), BadRequestException, ForbiddenException} (NotFound/Conflict/Validation reused from MedCRM.Application.Exceptions, no duplicates); MedCRM.API/Infrastructure/GlobalExceptionHandler.cs (IExceptionHandler; BadRequest/Forbidden/new + legacy-trio mapping, UnauthorizedAccess->403 RU fallback, HttpRequest->502, DbUpdateConcurrency + Postgres 23505/23503 incl. wrapped in DbUpdateException -> 409 RU generic, OCE+aborted -> 499 empty silent, rest -> 500 RU generic; 5xx LogError with ex, 4xx LogWarning message+path+traceId; ErrorResponseDto{message,traceId} camelCase via DI JsonOptions); Program.cs: AddExceptionHandler + AddProblemDetails + UseExceptionHandler first. AGENTS.md ASP.NET Core section extended (types, no try/catch, {message,traceId}, no details, gradual migration).
- Startup gotcha: bare UseExceptionHandler() throws without AddProblemDetails; also solution-level incremental build served a stale dll once — explicit project rebuild fixed it.
- Verified on throwaway medicaldb_verify41 (prod clone, dropped): new BadRequest 400 / Forbidden 403 / legacy NotFound+Conflict+Validation 404/409/400 with {message,traceId} camelCase; real INSERT violating unique -> 409 generic RU; curl --max-time abort -> no Error in log; unknown throw -> 500 generic, full ex + same traceId in log, no leak in body; existing login/list/complete-twice bodies byte-identical vs main stand (worktree /tmp/opencode/main-asp, removed after). dotnet build 0 errors. No test projects in repo. Live stand untouched. Temp controller deleted before report; git status shows only intended files. Not committed/pushed.

## 2026-10-22 — CDT-45 review: omit -> hidden + naming rules (uncommitted)

- ASP: OmittedErrorCount -> HiddenErrorCount (DTO, service, controller). FRONT: omittedErrorCount -> hiddenErrorCount (service, dialog html) + i18n key clients.import.omitted -> .hidden (ru/kz, texts kept). Greps for omit in our code empty (only TS built-in Omit<> in client-images left untouched).
- AGENTS.md Naming: plain-words rule with pairs (omit->hidden/skipped, utilize->use, ...), Count suffix, plural lists, Download/Upload-Import actions, shortest-word fallback; checklist item added.
- Verified on throwaway medicaldb_verify37 (prod clone, dropped after): 150 nameless rows -> created 0, dupes 0, errors 150, hidden 50, table 100 rows, PAGE_ERRORS 0, screen _out/verify37-errors150.png. Builds clean. Not committed/pushed.

- Cause of "can't edit materials in non-completed procedure": bulk mode, not status. Appointment-card dialog passes ALL treatments; 2+ rows forced `isBulkMaterials` -> bulkHint locked the tab. Treatment CONFIRMED gate is dead in practice (backend sets CONFIRMED only via unused POST treatments/confirm; CompleteAsync doesn't touch treatment status). No DONE gate existed at all.
- Front-only fix in treatment-form-dialog (.ts/.html, ru+kz doneHint): `isAppointmentDone` blocks save (button + onSubmit guard), row delete, add-procedure; materials readonly + banner. When not DONE materials edit per active row: `materialLinesByRow` cache (id or FormGroup key), lazy load on row switch, per-treatment save on submit; CONFIRMED-treatment skip kept as write-off safety. Caption shows active procedure in bulk mode. No backend change (PUT/DELETE still unenforced server-side).
- Build: `ng build --configuration production` clean, 1 pre-existing warning (AuthImageComponent unused). Stand 8094/4207 restarted from fresh build earlier same day.
- 2026-10-21 01:17 pushed: asp 16571b3 (excel, 1 commit), front 51b90d2 (excel) + c937651 (dialog fix). Branch CDT-45-clients-excel in both repos, trees clean. MR creation left to user (no GitLab token here; prefilled links given). Post-push check: dotnet build 0 errors, ng serve rebuilt current code clean, front 200.
- Note: user split client-import-dialog into 3 files (.ts/.html/.scss) themselves 2026-10-20 20:38; not my change.

## 2026-10-20 — CDT-45 template single sheet (uncommitted)

- `ClientExcelService.BuildTemplate` now emits ONE sheet `Пациенты`: header (yellow FFF2CC on Имя/Телефон, no asterisks) + 2 example rows, no `Пример` sheet, no instruction row. `ClientExcelColumns.ExampleSheetName` removed. Verified by generation+parse (1 sheet, 3 rows, template imports as 2 rows, 0 errors) and `dotnet build` 0 errors. Not committed/pushed.

## 2026-10-17 — purged gruvmedia / gruvmedia-rs (user request)

- Removed `~/.local/bin/gruvmedia` (python GTK viewer), `gruvmedia-rs`
  (32MB Rust ELF), `__pycache__/gruvmediacpython-314.pyc`. No source
  project found on disk (not in ~/projects or dotfiles); binaries only.
- Removed 3 desktop files: `gruvmedia.desktop`,
  `userapp-gruvmedia .-GA2FU3.desktop`, `userapp-gruvmedia-PGOEU3.desktop`;
  stripped gruvmedia lines from `mimeinfo.cache` + `mimeapps.list`,
  ran `update-desktop-database`.
- Side effect: local `mimeinfo.cache` lost its brave entry for image/*,
  default fell to firefox; set image/png+jpeg+gif+webp default to
  `org.gnome.Loupe.desktop` via xdg-mime. Video (mpv) / audio untouched.
- Follow-up: also purged `~/.local/bin/gruvview` + its pycache per user
  (no desktop/MIME refs existed for it). No gruv* media tools left.

## 2026-10-16 — waybar prayer tooltip alignment (stowed, applied)

- Tooltip content/colors unchanged; rows now `printf "%-7s %02d:%02d %s"`
  (name padded to Maghrib width, zero-padded 12h time) wrapped in
  `<tt>` inside the existing color spans, so times start in one column
  under Pango monospace. Old bug: `h12=$h` kept "05" but computed "3",
  plus unpadded names, so times were ragged.
- File: `waybar/.config/waybar/scripts/prayer.sh` (same inode live).
  Verified: `bash -n`, live JSON parses, stripped rows align,
  `setup-health` PASS (0 FAIL, 3 WARN).
- Follow-up 2026-10-16: removed the two-space indent (`"  %-7s"` →
  `"%-7s"`), rows now start flush left, columns still aligned.
- Follow-up 2026-10-16: dropped the `✓` suffix on passed prayers.

## 2026-10-15 — waybar bt + power tooltips (stowed, applied)

- Same treatment as network: built-in `bluetooth` and `power-profiles-daemon`
  replaced with custom JSON modules (single-line `jq -c`, 5s interval).
- `btinfo.sh`: bar text `bt` / `bt N` (as before); tooltip = controller state,
  connected devices with battery % (`bluetoothctl info`), paired-but-idle
  list. class "off" (gray) when controller down. on-click still bluetui.
- `powerinfo.sh`: bar text eco/bln/prf (profile via busctl
  net.hadess.PowerProfiles ActiveProfile, no powerprofilesctl on box);
  tooltip = profile, live draw/charge watts from BAT1/power_now (battery is
  BAT1, not BAT0), bat % + status. No click action (as before).
- Cycling fix 2026-10-15: old built-in module cycled profiles on click/scroll,
  custom one didn't. Added `powerinfo.sh next/prev` (order power-saver/
  balanced/performance via busctl set-property); on-click + scroll up = next,
  scroll down = prev. Verified live: balanced->performance->balanced.
- Reverted 2026-10-15 per user ("was faster before, drop the tooltip"): power
  module back to built-in `power-profiles-daemon` (D-Bus event-driven, instant;
  verified prf within 0.7s), `powerinfo.sh` deleted, CSS selector restored.
- CSS: `#bluetooth`->`#custom-bluetooth`, `#power-profiles-daemon`->
  `#custom-power-profile`, colors unchanged. Verified via screenshots + JSON
  parse checks, `setup-health` PASS.

## 2026-10-14 — waybar network tooltip (stowed, applied)

- Built-in `network` module (tooltip was off) replaced with `custom/network`
  (`waybar/.config/waybar/scripts/netinfo.sh`, interval 5s): bar text still
  primary IPv4; hover tooltip shows SSID+signal (wifi) or conn name,
  IP/CIDR, gateway, DNS, plus VPN section (active wireguard/vpn conns with
  endpoint + allowed-ips, else "VPN: off"). JSON via jq, Pango-escaped SSID.
- Module class "vpn" when VPN active -> green in style.css
  (`#custom-network.vpn`); offline -> gray. on-click still opens nmtui.
- Gotcha: `nmcli dev wifi` needs `list ifname <dev>` (bare `ifname` returns
  nothing, signal showed ?%). Verified live (Amir_5G + laptop_wg endpoint
  89.167.79.221:51830), config JSON valid, `setup-health` PASS.
- Debug 2026-10-14: module showed nothing, waybar log said
  "custom/network: Error parsing JSON: Line 1, Column 2". Cause: this waybar
  build parses only the FIRST line of exec output — pretty-printed multi-line
  JSON always fails. Fix: `jq -c` single-line output. Same fix needed real
  newlines in tooltip via $'\n' (literal backslash-n showed as text).
  Verified via test bar + grim screenshots; main bar picked it up on next
  5s poll, no restart needed.
- Color fix: green VPN tint blended with neighbours (yellow bl, green bt/bat),
  reverted `#custom-network.vpn` to @blue (unique in that bar region); VPN
  state stays visible in the tooltip only.

## 2026-10-14 — jitsi mobile block fixed (VPS, applied)

- Symptom: mobile browsers got "Video chat isn't available on mobile. Please
  use meet1330 on desktop" (NoMobileApp deep-link screen); desktop UA fine.
  Same phone + "desktop site" toggle worked => pure UA sniffing, not network.
- Cause: stable-11248 (pulled 2026-09-28, compose customized 09-27: 127.0.0.1
  binds + overlay title/lang) shows NoMobileApp when no native-app promo is
  configured. Reproduced locally via Playwright mobile-UA emulation.
- Fix: `DISABLE_DEEP_LINKING=1` in /opt/jitsi-meet/.env (.bak-20261014),
  `docker compose up -d web` (only web recreated, JVB kept running).
  Verified: mobile UA now sees the same prejoin screen as desktop.
- Open loop: no coturn/TURN on server (never configured). If some phones join
  but have no audio/video on cellular data, that's the next suspect.
- User confirmed 2026-10-14: works from a real phone.

## 2026-10-14 — batched write-off, no queries in loops (uncommitted)

- Rewrote `AutoWriteOffForTreatmentsAsync`: snapshot load (8 queries) →
  in-memory plans → ONE transaction: single unnest advisory-lock command
  (same hashtext keys, deterministic order), written-ids (1), receipts (1),
  balances (1), in-memory FIFO with shared mutable balances, one AddRange +
  SaveChanges. Helpers: Load/Build/Acquire/LoadWritten/LoadLots/TakeNorm.
  Zero DB calls in loop bodies (verified by inspection).
- Verified on verify13 (Playwright + API): 2-proc DONE once each, repeat
  DONE adds nothing, fallback works, 3-proc/6-item fine, parallel DONEs on
  one item → 200/200, stock exactly 0, shortages logged, no deadlock.
  Query budget per call constant 13 (each shape exactly 4× over 4 calls).
  verify13 dropped. NOTE: medicaldb_verify12 + voice stand left running
  for user manual testing.

## 2026-10-14 — voice input for medical card (front, uncommitted, stand left running)

- New `app-voice-input` (`shared/components/voice-input/`: ts/html/scss): matSuffix
  mic button, Web Speech API only, lang from ngx-translate, continuous+interim,
  appends via baseValue+space, single-active via static ref, NgZone.run,
  snackbar only on mic denial, renders nothing without API. No try/catch,
  no comments. Wired to all 11 textareas of medical-history-dialog (add+edit
  share one component); template search untouched. i18n `voiceInput` ×5.
- Verified with Playwright + fake SR (headless Chrome 154 HAS native SR, so
  fake stubs both ctors): 11 mics, interim→final, append, cross-stop, toggle,
  snackbar, no-API renders nothing, PUT payload == field, console clean,
  1366px + 390px screenshots ok.
- Stand LEFT RUNNING for manual test: front :4207, api :8094, DB
  medicaldb_verify12, admin/Vi12pass!. Not committed/pushed per instructions.

## 2026-10-14 — med-crm review: no try/catch, ILogger only (uncommitted)

- `OwnerAppointmentService.WriteOffAppointmentStockAsync` (renamed from Try…):
  try/catch removed; errors propagate to GlobalExceptionHandler. Same for
  `TreatmentController.ConfirmTreatments`: plain await + shortage warnings via
  new `ILogger<TreatmentController>`. No try/catch or Console.WriteLine left
  in touched files; added-lines grep over branch diff empty.
- Verified on verify11 (Playwright): 2-proc DONE → A−2/B−3/Short−1 once each,
  shortages in backend log, repeat DONE → no double, fallback appointment
  (no own rows) → per-procedure norms once. Gotcha: suite dates must be in
  the past — appointment-form blocks DONE for future records (frontend
  validation, not a backend bug). verify11 dropped, stand stopped.

## 2026-10-13 — med-crm double-writeoff fix (branches, uncommitted)

- `StockService.AutoWriteOffForTreatmentsAsync` now groups treatments by
  appointment: appointment/branch/warehouse resolved once per group; if any
  treatment of the appointment has own `treatment_materials` rows, procedure
  fallback is suppressed for the whole group (per-treatment own rows still
  win individually). Idempotency (`alreadyWritten`) and doctor-as-author kept.
- Verified on verify10 (Playwright clicks): 2-proc appointment with opened
  Materials → A−2+B−3 once; without opening → own rows auto-saved anyway;
  pure-fallback appointment (API-created, no rows) → A−2+B−3 once each;
  repeat DONE → no new logs. `dotnet build -c Release` 0 errors, warnings
  only pre-existing files. verify10 dropped, stand stopped.

## 2026-10-13 — med-crm auto-writeoff on DONE (branches, uncommitted)

- Branches `CDT-42-auto-writeoff-fix` from origin/main in both repos (no commit/push per user).
- A: `procedureId` plumbed front dialog → `TreatmentCreateEdit` → `TreatmentCreateUpdateDto` → create/update; also added to `TreatmentDto`/front `Treatment` so edit preserves the link (no AutoMapper for treatments — manual `ToDto`). No migration (column exists).
- B: hook in `OwnerAppointmentService` (`CompleteAsync` + `UpdateAsync` DONE branch) — one choke point for Owner/Admin/SuperAdmin controllers; `ILogger` (not Console), shortages logged as warnings, failure never blocks completion. `POST treatments/confirm` untouched.
- Verified on verify9 (dump+MigrateAsync, Playwright clicks): 8 scenarios incl. doctor completion, partial shortage, no double write; `dotnet build -c Release` 0 errors (21 pre-existing warnings, none in touched files), `ng build` 0 errors (1 pre-existing warning). verify9 dropped, stand stopped.

## 2026-10-13 — med-crm write-off investigation (no code change)

- `CompleteAppointment`/`UpdateAsync(DONE)` never call stock; only
  `TreatmentController.ConfirmTreatments` (POST `medical/api/treatments/confirm`,
  OWNER/ADMIN) calls `AutoWriteOffForTreatmentsAsync`. Frontend
  `confirmTreatments` is dead code (defined, never called) — no UI button.
- Two stacked causes for "completed, nothing written off": (1) UI-created
  treatments always have `procedure_id=NULL` (form `procedureId` never sent:
  `TreatmentCreateEdit`/DTO/create have no such field); (2) origin/main
  `AutoWriteOff` skips treatments with neither `procedure_id` nor
  `treatment_materials` rows — and the old `/set` 404 means materials rows are
  never saved either. Proven on verify8 (origin/main stand, Playwright):
  3×DONE→0 logs; confirm→only manually-linked treatment wrote off (-2);
  short stock wrote partial (-1 of 5, shortage ignored); manual rows wrote
  full (-5). Doctor POST confirm → 403. verify8 dropped, stand stopped.

## 2026-10-13 — med-crm CDT-42 treatment-materials fix (front only)

- Front `setTreatmentMaterials` PUT `treatment-materials/set` → renamed to
  `replaceTreatmentMaterials`, PUT `treatment-materials` (body unchanged).
  Files: `med-crm-front/src/app/warehouse/services/warehouse.service.ts`,
  `.../clients/components/treatment-form-dialog/treatment-form-dialog.component.ts`.
- Backend origin/main `TreatmentMaterialController`: GET/PUT shapes match front;
  only the `/set` suffix diverged. Old PUT `/set` → 404, new PUT → reaches service.
- Fresh DB from EF migrations alone is impossible (early migrations are empty;
  schema comes from Flyway/shared DB). Verify stand used dump `med_crm_db.sql` +
  `MigrateAsync` for the tail (treatment_materials). Playwright passed (2× PUT 200,
  dialog closed). medicaldb_prod untouched; чужой стенд verify6 (8088/4201) не трогал.
- Pushed `CDT-42-treatment-materials-fix` (front). Stand/DB/worktree cleaned up.

## 2026-10-10 — perf/power/RAM audit (commands given, not yet applied)

- Box: Lenovo IdeaPad Slim 5 14IAH8, i5-12450H, 15Gi RAM, NVMe, Intel iGPU.
  Baseline sane: TLP active, EPP=power on battery, wifi ps on, scheduler
  `none`, 13G RAM free. Biggest hog is opencode itself (~930M RSS, 916M db).
- Offered (user: no sudo for agent, do what's best): zram 4G prio 100 +
  swappiness 10; disable NM-wait-online (~4s boot); thermald; GRUB
  `mem_sleep_default=deep` (s2idle now); TLP BAT EPP power→balance_power.
- Status 2026-10-10 17:45: user ran everything. Verified: zram0 active
  (3.8G prio 100), thermald+tlp active, EPP=balance_power, grub.cfg
  regenerated. Pending: `sudo sysctl --system` (swappiness still 60 until
  reboot) + reboot for deep sleep.
- Left alone deliberately: AC perf settings, bluetooth (paired earbuds),
  wayvnc 24/7 (cheap, may be used), scheduler, opencode.db vacuum (optional).

## 2026-10-10 — commit batch + README ascii (commit: see log)

- Committed+pushed today's batch. Commit 1 (mine): gtk4 switchable
  themes, windowless nautilus preload, push-based backlight, 2% steps +
  no-repeat, agents/memory system, README rewrite. Commit 2 (user's own
  tweaks found in tree): wallpaper line + --release on screenshot/ocr.
- README: all emoji/non-ASCII removed (strict ASCII); stale Thunar refs
  replaced with Nautilus (Thunar not installed, dropped from stow list);
  added backlight.sh row, agent-memory note, 2% step notes.

## 2026-10-10 — backlight display lag → push-based custom module

- Polling (even 1s) still lagged a full press behind. Replaced built-in
  `backlight` module with `custom/backlight` (signal 8, interval 1 fallback).
- New `waybar/scripts/backlight.sh [up|down]`: steps 2% via brightnessctl,
  prints `bl NN%`, then `pkill -RTMIN+8 waybar` for instant refresh.
  Keys (XF86 + $mod+Ctrl+minus/equal) and scroll both call it.
- Gotcha: `brightnessctl -m` field order is dev,class,raw,percent,max
  (percent is $4, not $3/$4) — first version printed `bl 400%`.
- Style selector renamed `#backlight` → `#custom-backlight`.
- Verified: 58→60→58 exact steps, waybar survives RTMIN+8, sway reload ok.
  User confirmed: "PERFECT NOW".

## 2026-10-10 — waybar scroll steps + brightness jitter (uncommitted)

- Scroll steps 5%→2%: waybar `pulseaudio` + `backlight` on-scroll, and sway
  keybinds (vol ±, brightness ± incl. $mod+Ctrl+minus/equal).
- Jitter causes: key repeat fired extra steps (50→70 on 3 presses);
  waybar backlight polled every 2s (default) showing stale mid values.
- Fix: `--no-repeat` on mute/vol/mic/brightness bindsyms (verified flag
  live first; sway 1.12), backlight `interval: 1`. pulseaudio module is
  event-driven, needed no change.
- Note: intel_backlight max=400 so % math is exact; if one press still
  jumps ~2 steps, the Lenovo EC handles Fn keys in hardware too — then
  drop the sway brightness bindings and let EC do it (waybar still shows it).
- Verified: waybar JSON ok, sway reload ok, waybar restarted, 2% step
  tested (down+up, net zero).

## 2026-10-10 — nautilus backdrop color shift (uncommitted fix)

- Symptom: Nautilus visibly shifted colors when losing focus.
- Cause: `themes/dark.css` defined no `*_backdrop_color` variants, so
  libadwaita fell back to stock Adwaita-dark for unfocused state.
  (light.css already had them.)
- Fix (uncommitted): pinned all backdrop colors in `themes/dark.css` to
  their focused values (headerbar/sidebar #1d2021, view/2nd-sidebar
  #282828, popover #3c3836, dialog #32302f, shades rgba black) — no
  unfocus dimming at all. Re-warmed Nautilus windowless; live gtk.css
  updated.
- Also fixed stale "dark variant preserved in git history" comment in
  light.css (dark now lives in `themes/dark.css`).

## 2026-10-10 — nautilus stuck light + preload flash (uncommitted fix)

- Symptom: Nautilus stayed light on dark theme; user hated the preload
  open-then-close flash.
- Causes: `gtk-4.0/gtk.css` (libadwaita named-color override — the actual
  Nautilus "Gruvbox overwrite") existed only as Gruvbox-Light; the
  wallpaper-picker never swapped it, and dark variant lived only in git
  history (`ea24ef7`). Preload opened a real window then moved it to
  scratchpad = visible flash.
- Fix (uncommitted): split into `gtk4/.config/gtk-4.0/themes/{dark,light}.css`
  (dark restored from `ea24ef7`, light = current file), `gtk.css` is now the
  live copy; picker copies `themes/$target.css` on switch like waybar/swaync.
  Preload rewritten to `nautilus --gapplication-service` (D-Bus service mode:
  warms app/tracker/caches, zero windows, no flash ever).
- Verified live: dark css live (`window_bg_color #282828`), Nautilus running
  windowless (PID, 0 windows in sway tree). Next Win+E opens dark + fast.
- Correction to earlier entry: Nautilus DOES wear Gruvbox via gtk.css
  named colors (not just Adwaita); adw-gtk3 not needed. Earlier fix's
  restart logic kept, now with windowless re-warm.

## 2026-10-10 — agent memory system created

- No persistent memory existed: every session started blank (user asked
  "do you remember what we did to file manager" — had to reconstruct from
  git log).
- Created `~/AGENTS.md` (stowed from `dotfiles/agents/`) instructing agents
  to read/update this file. Added `agents` to the stow package list in
  `dotfiles/README.md`.
- Convention: openspec `changes/` for plans, this file for outcomes/decisions.

## 2026-10-06 — Nautilus preload, portal env fix (`2a3adec`)

- `sway/config`: import `GTK_USE_PORTAL` (+ `XDG_SESSION_TYPE`, `GTK_THEME`)
  into systemd/dbus env, start `xdg-desktop-portal-gnome`, added
  `nautilus-preload.sh` (open Nautilus at login, hide to scratchpad —
  warm Win+E ~0.2s vs ~2.2s cold). Dropped login-popup float rules.
- `portals.conf` / `sway-portals.conf` tweaked. README keybinds/stack
  corrected (still lists `$mod+e = Thunar` — stale, live config is Nautilus).

## 2026-09-21 — pickfm custom file manager (`ea24ef7`)

- New `scripts/.scripts/pickfm` (Python/GTK3, `Gtk.FileChooserWidget` in a
  1100x700 window): folder nav, double-click open via `Gio.AppInfo`,
  `Hidden` toggle, `New folder`, `Terminal` (`kitty --directory`), title =
  current folder, optional start-dir arg. On PATH via `~/.scripts`.
- New `pickfm/.local/share/applications/pickfm.desktop`
  (`Exec=pickfm %U`, `StartupWMClass=pickfm`).
- `GTK_USE_PORTAL=1` exported in bash/fish; xdg-portal gtk/wlr backends +
  Gruvbox GTK theming added so picker and pickfm match.
- `$mod+e` was Thunar at the time; later switched to Nautilus (see 2026-10-06).
  pickfm is the alt manager, not the default binding.

## 2026-10-13 — stasshop шаг 11 (стенд-подготовка, без деплоя)

- Фазз-тест 200 операций делался в шаге 10 (`apps/api/test/order/fuzz.test.ts`, mulberry32 seed 20261013, checkout/mark-paid/cancel/ship): прошёл, consistency чист.
- Шаг 11: очередь claim только своих типов (`type IN (...)`, ветка no-handler-failed убрана); `/ready` + `oldestPendingJobAgeSec` и warn-раз-в-минуту при >600с.
- Compose: caddy в profile local; `infra/docker-compose.staging.yml` (name stasshop-staging, app 127.0.0.1:3101→3000, media bind-mount); `.env.staging.example`; `infra/caddy/stasshop.caddy.snippet`; `docs/deploy-staging.md` + раздел IP-проверки в deploy.md.
- Локально проверены оба режима (health+ready), seed-гарды staging/production, логи JSON.
- VPS-разведка только чтением (SSH root по ключу; IP — только в переписке сессии, в репозиторий не писать). Сервер: Ubuntu 24.04, Caddy 2.11.4 systemd (/etc/caddy/Caddyfile, 3 сайта, без trusted_proxies), ufw 22/80/443, порт 3101 свободен, домен за Cloudflare (curl 525 — сайта ещё нет), /srv пуст.
- Коммиты: a3497de, 4279e1f, d2482e5, 4d807cd. Проверки 3× зелёные (207 тестов).

## 2026-10-13 — stasshop ворота 1 + подготовка ворот 2 (стенд жив)

- Ворота 1: /srv/stasshop/{app,media,backups,secrets,caddy}, media 1000:1000, код через git archive (remote нет), .env.staging 600, симлинк app/.env→.env.staging (base compose читает ../.env от infra/).
- Стенд stasshop-staging запущен: migrate exit 0, seeds + superadmin + юзеры <роль>@stasshop.abuyunus.cc (пароли только в /srv/stasshop/secrets/), health/ready/products/login 200, stock:check чисто. Сиды через one-shot migrate (в runner нет tsx).
- Лимиты: 512m/512m, shared_buffers 128M, max_conn 40, old-space 384, DB_POOL_MAX=10. Бэкап STAGING-режим + cron 03:30, пробный дамп читается (216 TOC).
- Коммиты: 8a1ef5e, 737d3ef, 8201dfb, 89b273c, ea3d557. Чужие сайты не дрогнули.
- Ворота 2 подготовлены, НЕ применены: /srv/stasshop/caddy/{stasshop.caddy,Caddyfile.new,Caddyfile.diff}, validate в /tmp/caddy-test — Valid. CF-диапазоны: 14 v4 + 6 v6 (файлы /tmp/cf-v*.txt).
- Swap 2G включён (fstab бэкап /etc/fstab.bak-20261013, swappiness=10 persist).
- Факты сервера: Caddy 2.11.4 systemd, 1 файл 29 строк, meshcentral+quiz за CF, meet напрямую (nginx, без cf-ray), wildcard/catch-all нет, /srv был пуст.

## 2026-10-13 — stasshop Caddy применён, стенд в домене (шаг 12)

- Предпроверки: Caddy читает media (права не меняли). .bak Caddyfile, /etc/caddy/sites/stasshop.caddy, Caddyfile.new применён, validate ок, reload (не restart), чужие сайты совпали со снимком.
- Сертификат LE выпущен за секунды (http-01). Домен отвечает: health/ready/products 200; загрузка фото через админский API → 6 renditions, webp+immutable через Caddy, файл читается с диска.
- Spoof-тест: в логе реальный egress-IP, 1.2.3.4/5.6.7.8 отсутствуют; подделка CF-Connecting-IP режется самим CF (error 1000). Уязвимости нет.
- Лимит логина: 10×401, 429 на 11-м и 12-м. Вторая машина не проверялась (нет).
- Коммит 665487c (сниппет/деплой-доки/PROGRESS/AGENTS). Незавершённое: внешняя копия бэкапов, смена пароля суперадмина, сверка CF-диапазонов раз в полгода.
- Замечание: /etc/caddy/sites/stasshop.caddy отличается от нового сниппета только комментарием; egress локальной машины совпадает с IP VPS (один NAT) — IP-проверка от этого слабее, но CF-адреса в логе не было.

## 2026-10-13 — quiz0r удалён с VPS (по команде пользователя)

- Этап 1: инвентаризация (1 контейнер, проект /opt/quiz0r, тома quiz-data/quiz-uploads ~пустые, сеть quiz0r_default, образ quiz0r:latest, Caddy-блок строки 33–36, cron/юнитов нет).
- Этап 2: бэкап /srv/stasshop/backups/quiz0r-<дата>.tar.gz 600 (363 записи); Caddy-блок удалён (.bak снят, validate, reload — чужие сайты не дрогнули); down -v; rmi quiz0r:latest; /opt/quiz0r удалён.
- Оставлено сознательно: образ germannewsmaker/quizzle:latest (не quiz0r, относится к старому /opt/quizzle.removed-20260925); DNS quiz→CF даёт 525 (чистить DNS — владельцу); /opt/quizzle.removed-20260925 не трогал.
- Память: used 1660→1511M. mesh 200/301, meet 200/308, стенд 200 — всё как было.

## 2026-10-13 — зачистка всех квизов с VPS (по команде пользователя)

- Удалены остатки quizzle: образ germannewsmaker/quizzle (0 контейнеров на нём), /opt/quizzle.removed-20260925, /tmp/quizbuild*.log. Бэкап /srv/stasshop/backups/quizzle-leftovers-<дата>.tar.gz 600.
- Финальное сканирование: контейнеров/томов/сетей/образов/путей/крона/юнитов с quiz — ноль. В Caddy quiz остался только в исторических .bak (точки отката, не трогал).
- Память: used 1511→1498M. mesh/meet/стенд — коды прежние.

## 2026-10-14 — stasshop шаг 13 (пароли, защита, OpenAPI, стенд)

- Шаг 13 целиком: `docs/spec/step-13.md` первым коммитом; конфиг
  (PUBLIC_ORIGIN/ALLOWED_ORIGINS/MAIL_DRIVER, bodyLimit 256K, timeout 30s);
  origin-guard (`origin_not_allowed`) + security headers, без CORS (ADR 0008);
  смена/сброс пароля (таблица `password_reset_tokens`, CAS claim, Log/NoneMailer,
  лимиты); OpenAPI (`@fastify/swagger 9.9.2`, `docs/api/openapi.json`
  коммитится); CONVENTIONS.md (80 строк) + design/brief.md.
- Проверки 3× зелёные (typecheck/lint/test/format). Падение 1-го прогона —
  рестарт stasshop-postgres локальным `up` посреди сюиты (57P03/ECONNRESET
  в order/concurrency), не регрессия; повторные 3 прогона чистые (233 теста).
- Стенд обновлён (`git archive`, migrate exit 0, 0007 применена):
  health/ready/products 200, evil-Origin 403, forgot→reset→вход работают,
  пароли customer и суперадмина сменены (только `secrets/*.txt`, 600),
  stock:check чисто, чужие сайты 200/200. Caddy не трогали.
- Грабли в AGENTS.md: Dockerfile `NODE_ENV=production` (локально нужен
  development); swagger видит роуты только после себя; onRoute ловит
  implicit HEAD; secrets — чередующиеся строки email/пароль; `compose run`
  только с `--env-file`; свежие drizzle-meta прогонять через prettier.

## 2026-10-14 — stasshop шаг 14 (витрина ч.1, ворота Caddy)

- `docs/spec/step-14.md` первым коммитом. Astro 7.3.5 + @astrojs/node 11.1.6
  (даты публикации проверены: 19 и 27 дней), openapi-typescript 7.13.0 (dev),
  vitest/typescript per-package; запреткам (React/Tailwind/…) — нет.
- apps/web: SSR, hover-prefetch, env-конфиг, fetch-клиент + ApiError,
  schema.d.ts коммитится; токены/base CSS по брифу (только светлая);
  /, /catalog+slug (GET-форма, cursor-ссылка, 502 с повтором), /search,
  /account+/cart «скоро», 404/500; ProductCard (hover-фото CSS, AVIF/WebP
  srcset 400/800/1600, НОВОЕ, strike-цена, точки/размеры, eager-4).
- Кэш страниц в middleware (LRU 200, TTL 30с, X-Cache), статике immutable.
  Бюджеты локально: JS 1.5/15, CSS 1.4/15, HTML 13.7/80 КБ, TTFB ~5мс.
- Тесты: 42 в web (юнит + render через build и стаб-API) и вся api-сюита —
  typecheck/lint/test/format 3× зелёные.
- Стенд E1: код через git archive, WEB_HOST_PORT=3102 + SITE_NOINDEX=true,
  up -d --build; изнутри healthz/catalog/категория/поиск(noindex) 200,
  web 22.8/256м, чужие 200/200, stock API не тронут.
- E2 подготовлено, НЕ применено: /srv/stasshop/caddy/stasshop.caddy.new
  (/api→3101, остальное→3102), validate в /tmp — Valid; ворота ждут слов.
- Наблюдение (не регрессия): сырая кириллица в URL — API 400 до обработчиков;
  браузеры/fetch кодируют, smoke/perf кодируют. Грабли — в AGENTS.md.

## 2026-10-14 — stasshop шаг 14: Caddy применён (ворота пройдены)

- По команде: снимок до (mesh/meet 200, api 200, md5 обоих Caddy-файлов);
  бэкап /srv/stasshop/caddy/stasshop.caddy.bak-20261014-0943 (вне import-маски),
  замена на .new, validate Valid, reload без ошибок, чужие 200/200.
- Домен: /,/catalog,/catalog/futbolki,/search 200 + noindex; /nope HTML-404,
  /api/nope JSON-404; фото 200 webp immutable (CF MISS→HIT); корзина без cookie;
  evil-Origin 403, без Origin 401; лимит логина 429 (сработал на 10-й: 2 ранние
  пробы с того же IP); в логе не-CF адрес (egress совпадает с IP VPS — один NAT).
- perf через домен: размеры в бюджете, TTFB ~170мс (CF DYNAMIC, сеть);
  на ориджине MISS 38мс/HIT 3мс. Коммит 6916e16 (deploy-staging + PROGRESS).
- Сервер сверх плана не трогался; /etc/caddy/sites — только stasshop.caddy.

## 2026-10-14 — stasshop шаг 15a (товар и корзина)

- Spec первым коммитом. Товар SSR (/product/[slug]: крошки/бренд/галерея-якоря,
  цвета-ссылки, размеры-кнопки, selectVariant одна на SSR+браузер, JSON-LD
  с \u003c, preload); скрипт product.ts (lock от double-submit, состояния,
  cart:changed). Корзина: SSR-оболочка, клиент через textContent, debounce
  300мс, view-model, общий api-client + messages + cart-badge.
- CSP enforce + WEB_CSP-выключатель; инлайн-скриптов нет (assetsInlineLimit 0);
  витрина ничего не логирует. Новых библиотек нет.
- Тесты: 78 в web (selectVariant, cart-model, api-client/messages/debounce,
  render incl. XSS-векторы/no-inline/CSP/WEB_CSP=off). 3× зелёные.
- Локально: товар/корзина/CSP/smoke/perf зелёные; API cart-цепочка с jar.
- Стенд: git archive + up -d --build, Caddy не тронут; домен: товар/корзина
  200, CSP есть, perf размеры в бюджете, TTFB ~150мс (CF DYNAMIC; ориджин
  товар ~10мс). Чужие 200/200. Коммиты feb7171..aa85346.
- Грабли: Astro оставляет <> в атрибутах (инертно); сырой <script> в .md
  ломает prettier; web tsconfig нужен DOM.Iterable.

## 2026-10-14 — stasshop шаг 14b (визуальная переработка, ждёт скриншотов)

- Руководство найдено в корне (ux-guidelines.md), перемещено в docs/design/
  (его шапка этого требует). Spec step-14b.md первым коммитом.
- Сид-фото sharp-SVG (пере/зад, 6 renditions, файлы только opt-in);
  RU-enum'ы; локально нужен docker cp в том, на стенде mount для migrate.
- Редизайн по руководству: токены/CSS дословно, спрайт 8 иконок, шапка
  с back-ссылками, каталог (details-панели, чипы, счёт), товар (порядок
  блоков, snap-галерея, dialog+Back, details, sticky-bar), корзина
  по референсу, /favorites-заглушка. «Показать (N)»→«Показать» (total
  при keyset неизвестен); доставка/уход/замеры — константы shop-info.ts.
- Проверки 3× зелёные; smoke/perf локально зелёные; стенд без смены Caddy,
  seed:demo заново (150 файлов), домен 200, CSP есть, чужие 200/200.
- Отчёт с чек-листом §7 приложен; визуальную сверку делает владелец
  по скриншотам — жду их, правки после.

## 2026-10-14 — stasshop шаг 14c (вёртска, навигация, корзина, скорость)

- Spec первым коммитом, части строго по порядку. Playwright 1.63.0 dev
  в web, браузер в ~/.cache (не в Docker).
- layout:check (7 проверок × 7 стр. × 3 размера): базовые 15 групп
  нарушений → чистые 21/21 локально и на домене. Починено: маркеры li,
  двойные отступы, details в headless-shell, сжатие иконок, десктоп-стопка
  галереи, компакт шапки 360, мусорные товары dev-БД.
- B: сброс, один контейнер, сердечко-сиблинг, сиды 1200x1600 с принтами,
  товар без крошек на мобиле/без Замеров, поиск- underline, итоги
  label/value, главная рядами 56px. C: бургер+dialog+/menu, лента+топнав,
  серверные диалоги фильтров; руководство §8 дописано.
- D API: variantOptions + PUT swap в транзакции (openapi/CONVENTIONS/8 тестов);
  витрина: select+кружки, PUT, русские ошибки.
- E: template-БД + w1-w4 (до 4 воркеров), грабли setup-экспорта и раннего
  импорта константы; test:unit 3с / db 1м03с / concurrency 19с; полный
  2м30с → 1м09с (цель 40с не взята — argon2). Правило прогонов в AGENTS.
- Стенд без смены Caddy: seed:demo (294 файла), layout/perf против домена
  (размеры в бюджете, TTFB сеть CF). Коммиты spec..docs (см. PROGRESS 14c).

## 2026-10-16 — med-crm CDT-42 review: autogenerated-fields verdict + renames (uncommitted)

- Part 1 verdict: reviewer's "auto-generated" claim is wrong for this codebase. BaseEntity has no defaults except IsDeleted=false, ApplicationDbContext has no SaveChanges override and no ValueGenerated/HasDefaultValue, BaseService.AddAsync fills nothing. Project convention everywhere is manual Id/CreatedAt/UpdatedAt (StockService 513/527/673/725, ImportService 77-85, MedicalHistoryTemplateService 42-46). Per task condition: stopped, deleted nothing.
- Part 2: renamed batch write-off helpers in StockService.cs only (65+/65-): WriteOffSnapshot->WriteOffInputs, WriteOffLot->ReceiptBalance(.Balance->Quantity), LoadReceiptLotsAsync->LoadReceiptBalancesAsync, TakeNormFromLots->WriteOffNormFromReceipts, AcquireWriteOffLocksAsync->LockWarehouseStockItemsAsync, LoadWrittenTreatmentIdsAsync->LoadWrittenOffTreatmentIdsAsync, ResolveDefaultWarehouse->FindDefaultWarehouseId, WriteOffNorm->MaterialRequirement(.Norms->Materials, norm->requirement), WriteOffOwnRow->TreatmentMaterialRow, WriteOffProcedureRow->ProcedureMaterialRow. IStockService untouched.
- AGENTS.md (outside repos): added Database access in loops, Entity creation, Naming sections, sealed ban in principles, 3 checklist items.
- Verified on verify16 (dump+MigrateAsync, confirm API): (a) 2 procs -> A98/B47/Short0, +4 WriteOff, shortage logged; (b) repeat -> no change; (c) second appointment -> A96/B44, +3 rows. Added-lines grep for sealed/Console/try/catch/comments empty. verify16 dropped, stand stopped. medicaldb_prod and CashBox untouched. Not committed/pushed.

## 2026-10-16 — med-crm CDT-42 review p.2: Id autofill proven, manual fields removed (uncommitted)

- origin/main has no autofill mechanism either: base files diff vs HEAD empty, no SaveChangesInterceptor/override/ChangeTracker in origin/main. Snapshot shows StockActivityLog.Id ValueGeneratedOnAdd (EF convention).
- Removed Id/IsDeleted/Comment from WriteOffNormFromReceipts logs.Add; kept CreatedAt=now, UpdatedAt=now plus business fields. AGENTS.md Entity creation rewritten to the precise wording (Guid auto, CreatedAt/UpdatedAt manual).
- Verified on verify17 with Id-less inserts: (a) A98/B47/Short0 +4 WriteOff, (b) repeat unchanged, (c) A96/B44 total 7 rows. New ids EF-generated unique, dates real, is_deleted false. Added-lines grep sealed/Console/try/catch/comments empty. verify17 dropped, stand stopped. Prod and CashBox untouched. Not committed/pushed.

## 2026-10-16 — med-crm CDT-42: committed + pushed a16a303 (renames, no AI trailers)

- Status was clean (only M StockService.cs). Committed "refactor(stock): rename write-off helpers and drop redundant entity initializers", pushed origin CDT-42-auto-writeoff-fix (MR !34), no force. Log origin/main..HEAD (4 commits) has no claude/co-authored/session/generated mentions. Tree clean after push.

## 2026-10-17 — med-crm CDT-44 form 058 + tooth statuses (uncommitted, cdt-44 both repos)

- PDF rewritten to form 058/u: Liberation Serif TTFs in assets/fonts (glyph-checked, lazy fetch), pdfmake moved from CDN to npm 0.2.7 with lazy import, static kz/ru constants, teeth table with letters, diary with repeated header, no branding. Org name via existing users/current, no new endpoint. No migration (conditions are text[]).
- Tooth statuses: 34 new codes in ToothStateValues whitelist + front, 3-column popup menu (CDK overlay, Esc/outside close, mutual exclusions), SVG teeth with letters/colors, i18n ×5.
- Verified on verify18 (Playwright, dropped after): menu/persistence/exports, pdftotext 48/48 strings, no branding, Liberation embedded, letters audit all match, mobile ok. Builds: dotnet 0 errors, ng production 1 pre-existing warning. Not committed/pushed per instructions.

## 2026-10-17 — med-crm CDT-44 correction: ru+kz only, single бланк (uncommitted)

- Languages limited to ru+kz via new core/constants/languages.constant.ts (single place). Switcher (header layout + landing hero) and app.component use it; saved en/ky/uz silently falls back to ru; defaultLang stays ru. en/ky/uz JSON reverted untouched. No parity script/test exists in project.
- New i18n keys only in ru+kz. PDF бланк fully language-independent: fixed RU note names in medical-card-form058.ts, no translate in PDF path.
- Verified in browser: switcher lists only ru+kz, kz dialog+menu render, en/ky stored fall back to ru without console errors, PDF under kz UI identical bilingual бланк. verify19 dropped. Not committed/pushed.

## 2026-10-18 — med-crm CDT-44 PDF layout per sample bbox (uncommitted)

- Reworked form to sample geometry via pdftotext -bbox-layout: single centered date row (genitive month, segments 50/62/87/71), equal-thirds header, verbatim legend in one outer frame with divider, left-aligned block title, teeth grid 56+16x27.8 with fat lines, single-cell fields (label never orphaned), margins 35/40, Liberation only.
- Measured diffs within 3pt except date label xMin (+3.6, italic metrics). Legend text 12/12 verbatim. verify20 dropped, stands stopped. Not committed/pushed.

## 2026-10-18 — med-crm CDT-44 status rollback to 9 (uncommitted)

- Reverted ToothStateValues.cs to HEAD (backend clean). Front: TOOTH_CONDITIONS back to 9, en/ky/uz JSON fully reverted, ru/kz keep only menuExit + healthy label. Catalog/menu/form058/PDF use only 9 statuses; notes line removed; menu flips upward when no space below + sticky exit. Verified on verify21 (dropped): 9 items, letters/colors work, in viewport incl. small screen. Builds: ng 1 pre-existing warning, dotnet 0 errors 12 pre-existing warnings. Not committed/pushed.

## 2026-10-18 — med-crm CDT-44 full tooth-UI rollback (uncommitted)

- Backend clean (ToothStateValues at HEAD). Front tooth UI fully at HEAD: menu/catalog deleted, chips back, no letters/colors on teeth. Kept: PDF 058 (service + form058 with UI+legacy letter map, no notes line), ru/kz switcher, fonts, pdfmake. Verified on verify22 (dropped): old look screenshot, PDF letters P/C,0,П correct, no notes line. Builds: ng 1 pre-existing warning, dotnet 0 errors 12 pre-existing warnings. Not committed/pushed.

## 2026-10-18 — med-crm CDT-44 PDF vs macdent sample (uncommitted)

- Reworked per sample bbox: IIN segment line, bold №, 8pt headers/footers with datetime/patient/N-M, 10.5pt cells, field pitch ~35 with unbreakable label+first line, Тістем last on p1 when empty, teeth grid without middle fat line (fat top/bottom + after-left + split), rows 32 left col 100, legend 10pt in one frame pad 12, doctor underline under names only, diary headers normal + no empty row, QR skipped with tail spacer. Measured diffs mostly within 3pt; teeth x differs by design (100pt left col). verify23 dropped. Not committed/pushed.

## 2026-10-18 — minor fixes: writeoff types public, dialog scrollbar, template search (uncommitted)

- ASP (branch CDT-44-fix-writeoff-types from 96717c1): WriteOffModels.cs internal->public (10 decls), build clean. Not committed/pushed.
- Front (cdt-44): dialog scrollbar unhidden (12px webkit + firefox colors + gutter stable) on dialog-scroll/template-list/category-manager/editor-view; template search now filters categories with ancestor branches, auto-expands, restores state on clear, shows noSearchResults (ru/kz only). Verified on verify24 (dropped): search one/multi/empty/clear all pass, scrollbar CSS present (headless overlay env can't drag even plain divs — env limit, reported). Builds: ng 1 pre-existing warning, dotnet 12 pre-existing. Not committed/pushed.

## 2026-10-18 — template search rework: instant, copies, highlight (uncommitted)

- Filter rebuilt: no debounce (direct call), ё-folding, search renders COPIES (originals never mutated, restore on clear is free), auto-expanded, uncategorized filtered, noSearchResults ru/kz, <mark> highlight via length-preserving fold. Verified on verify25 (dropped): кариес 2 cats+uncat/3 tpl all match, ё works, empty query 0/0+label, stepwise counts change, clear restores. Builds: ng 1 pre-existing warning. Not committed/pushed.

## 2026-10-18 — common templates read-only in panel (uncommitted)

- organizationId (null = common) plumbed: API DTOs + AutoMapper (convention) + front interfaces + service mappers + panel's own toMedicalTemplate. Buttons hidden via @if (not CSS): template edit/delete x2 rows, category menu edit/delete. Backend already scoped update/delete to own org. Insert-on-click works for both. Verified on verify26 (dropped): common 0 buttons, org 1+1, common category menu 2 items vs org 4. Gotcha fixed: inverted @if condition + panel's duplicate toMedicalTemplate. Builds: ng 1 pre-existing warning, dotnet 0 errors. Not committed/pushed.

## 2026-10-18 — CDT-44 pushed both repos (4 front + 2 asp commits)

- Front cdt-44: 60e4a2f PDF 058, 049d498 scrollbar, 39bae5c search+common, 8e0807a ru/kz. ASP CDT-44-fix-writeoff-types: dd1bc08 public types, 1776096 org DTO. Both pushed, no force, no MR. Trees clean.

## 2026-10-19 — template sorting moved to backend (uncommitted)

- GetTreeAsync categories+templates now OrderBy Name (plain LINQ, project convention); DB collation en_US.utf8 libc, not C. Front removed all localeCompare sorts in panel; order flows from backend through filter/map. Verified on verify27 (dropped): open 2 requests (one per field activation), typing 0; order identical incl. kz letters and ё. Builds: ng 1 pre-existing warning, dotnet 0 errors. Not committed/pushed.

## 2026-10-19 — CDT-44 sorting pushed (asp 55e1f62, front 5044431)

- Backend sorts template tree (OrderBy Name), front drops localeCompare sorts. Both pushed, no force, no MR. Trees clean.

## 2026-10-19 — med-crm IIN in PDF 058 (uncommitted, CDT-44-fix-iin-pdf)

- Cause: DB has clients.iin but EF entity/DTOs lacked it, so front-sent IIN was dropped on save and never returned. Fix (backend only): Iin on Client entity (maps to existing column, no migration), ClientResult/ClientBriefDto/Create/Update DTOs + inputs + service assignments. Front already sent/received iin. Verified on verify28 (dropped): create returns IIN, appointment includes it, dialog+log exports show 900101300456, empty segment otherwise. Builds: ng 1 pre-existing warning, dotnet 0 errors. Not committed/pushed.

## 2026-10-19 — IIN null-vs-absent + snapshot proof (uncommitted, CDT-44-fix-iin-pdf)

- Update without iin field wiped it; fixed: null input keeps existing, "" clears. Temp EF migration proved mapping varchar(12) nullable (Designer), Up had only pre-existing timestamptz noise, no AddColumn; snapshot pollution reverted, temp files deleted. has-pending-model-changes is yes even on clean tree (pre-existing drift). verify29: 34/10725 have 12-digit IINs. Not committed/pushed.

## 2026-10-19 — AddClientIin migration verified both ways (uncommitted, CDT-44-fix-iin-pdf)

- Migration 20261019101627_AddClientIin: Up = single ALTER TABLE clients ADD COLUMN IF NOT EXISTS iin varchar(12) NULL, Down empty. Snapshot +5 lines (Iin only). Idempotent script section contains only that ALTER. Empty-DB full MigrateAsync impossible pre-existing (empty ClientEntity migration + excluded entities). Clone: applied clean, 34 IINs intact, full API suite green. verify30/31 dropped. Not committed/pushed.

## 2026-10-19 — IIN without MaxLength/migration (uncommitted, CDT-44-fix-iin-pdf)

- Removed [MaxLength(12)] + deleted AddClientIin files + reverted snapshot (7 code files left, no Migrations). Verified on verify32 (dropped): API starts clean, IIN round-trips, dialog export shows it. Not committed/pushed.

## 2026-10-19 — IIN fix pushed (asp CDT-44-fix-iin-pdf)

- Committed 7 files (entity, DTOs, mapper, service, controller): IIN round-trips, absent update keeps, empty clears. No migration. Pushed, no force, no MR. Tree clean.

## 2026-10-20 — CDT-45 Excel import/export clients (uncommitted)

- Backend: ClientExcelService (ClosedXML 0.104) + ClientExcelController (clients/excel export/template/import) + result DTOs. 7 fixed columns, header-driven, 5MB/5000 rows, OADate+text dates, gender variants, Trim-phone dupes (no check on manual create — deviation), one SaveChanges, length guards prevent batch-kill 500s.
- Front: 3 buttons on Пациенты, import dialog with template link/drag-drop/result table, ru+kz only. Verified on verify33 (dropped): export/template/import/dupes/errors/ext/size/sheets/repeat/5000 rows in 2.6s with 7 SQL, formula stored as text. Builds: ng 1 pre-existing warning, dotnet 0 errors. Not committed/pushed.

## 2026-10-20 — CDT-45 template colors, asterisk-tolerant import (uncommitted)

- Template headers: no asterisks, required columns yellow #FFF2CC fill, bold, frozen. Example sheet same fills, instruction without asterisks. Import normalizes trailing asterisks so old templates work. Verified on verify34 (dropped): fills checked via openpyxl, example import created 2, old-stars import read as dupes. Not committed/pushed.

## 2026-10-25 — stasshop step 18 (fixes + preorder backend)

- Done A–G, 9 commits. Backend: migration 0012 (sale_mode, deposit_*, contact_channel, payments.kind, payment_claims), ceil deposit split in shared/money.ts, checkout snapshots + hold_hours expiry, mark-deposit/balance/arrived, idempotent paid-mark (insert OUTSIDE tx — in-tx unique conflict aborts COMMIT with 500), Telegram notify_telegram job (no handler until token set), photos 25MB/multi/sizes/HEIC.
- Storefront: checkout preorder form + order paybox pages; admin: preorder toggle, order buttons, new badges. Full tests 88+112+292 green, concurrency 3/3, layout 84/84 + admin 80/80 local, stand domain 84/84 + admin 86/86.
- Stand gotchas hit: (1) `git archive`+tar doesn't delete removed files (stale mark-paid.ts broke build — rm on stand); (2) NEVER reseed demo on live DB (resets reserved→0, breaks stock:check — repaired via movements/reservations sums); (3) pnpm-lock must be committed or frozen-lockfile build fails; (4) stasshop.cc dead, live domain stasshop.abuyunus.cc; new-domain role passwords aligned to shared via API; (5) checkout/order pages need staff-created statuses — checker drives deposit/awaiting/paid/shipped.
- Open: format:check repo-wide fixed by pinning prettier 3.9.9 + project-wide write (one commit); Telegram unverified end-to-end (no bot token, jobs done=skipped).

## 2026-10-28 — ozimizedu QA-сюита (qa_flows, uncommitted — там нет git)

- Создан `~/projects/ozimizedu/qa_flows/`: pytest.ini, requirements.txt,
  .env.example, README.md, tests/{helpers + 11 файлов}, 58 тестов, collect-only зелёный.
- Правила соблюдены: math-web/math-api только читались, git в них не тронут,
  .env не создан (только .env.example). venv — qa_flows/.venv (системный pip
  отказывает по PEP 668); браузер докачан под playwright 1.64.1 (chromium-1248).
- Видимый прогон (`--headed --slowmo 800 -s`, локальный dev-стенд 4200/5177):
  15/15 зелёных (гостевые редиректы, валидация логина, неверный пароль,
  занятый email, cooldown OTP, выплаты 400/401). Остальное ждёт staging-данных.
- Найденный баг в моём же тесте: cooldown OTP ставится только для существующих
  юзеров (контроллер молча OK для несуществующих, :cd не пишется) — тест
  исправлен под факт (STUDENT_EMAIL вместо фейка).
- Ключевые факты кода: data-testid нет вообще; i18n/KK-RU нет; refresh нет;
  UI выплат нет (API); /admin нет (/user+/user-activity); PWA нет;
  UserActivityController без Roles=ADMIN (фронт думает иначе).
- На dev-стенде заведён qa_verify1 (тестовый студент, STUDENT_* для перепроверки).

## 2026-11-07 — gender.abuyunus.cc deployed from scratch (VPS 89.167.79.221)

- Prior UPDATE tasks STOPPED: site didn't exist on this VPS (no /var/www/gender, no gender-reveal timer, no Caddy block, DNS gave 525). User then ordered fresh deploy; did that instead.
- Stack: Docker `gender:latest` (python:3.12-slim + stdlib server.py, user 65534), port ONLY 127.0.0.1:8787, mounts /opt/gender/data (scores.json, uid 65534) + /opt/gender/secret:ro. Host Caddy site file /etc/caddy/sites/gender.abuyunus.cc.caddy (plain reverse_proxy, style matches meet/meshcentral, no tls directive). DNS untouched.
- Content: timer page (TARGET 16:00 UTC = 21:00 Astana) + wayou/t-rex-runner @5455bfa (sha-verified: game.js 90241B) + shared top-10 leaderboard (rate-limit 3s, name filter, scores.json). /reveal.json served only after REVEAL_AT=1794067200 (verified 404 pre-reveal); secret lives ONLY in /opt/gender/secret (never in public/logs/reports). reveal-test.json (TEST OK) public for mechanism check.
- Verified: index/game.js/sprites 200, scores [] 200, bad POST 400, secret 404, test 200, banned-words grep 0 in page and /opt/gender/public, mesh+meet still 200. One deviation: `--path-as-is /../server.py` returns 400 (edge rejects dot-segments) not 404; direct /server.py is 404 — no disclosure either way. No scores submitted.
- Backup of purged stasshop staging: /root/stasshop-removed-20261107-141623/ (dump 5.9M + tarball 56M, 600). Reclaimable later: postgres:16-alpine image + ~13.7G docker build cache.

## 2026-11-08 — gender reveal app purged from VPS (per user order)

- Removed: container `gender` (stop+rm), image `gender:latest` (+ its layers), Caddy file /etc/caddy/sites/gender.abuyunus.cc.caddy (validate OK, reloaded), /opt/gender tree, port 8787 free. mesh/meet/bot untouched (200/200).
- Backup (600) at /root/gender-removed-20261108-1808/: opt-gender.tar.gz (32K, incl. scores.json 286B + secret) + Caddy block copy.
- gender.abuyunus.cc now 525 (no origin) — DNS record still points here; remove in Cloudflare when ready. python:3.12-slim base layers may linger as dangling (harmless).

## 2026-11-09 — VPS docker cleanup (per user "clean it up")

- `docker image prune -af` → 405M (rest shared layers with live apps, kept). `docker builder prune -af` → 19.25G. `docker volume prune -f` → 0B.
- Disk 81% (29G used) → 21% (7.5G used, 29G free). Only 6 in-use images left (2.2G). All 6 containers still Up (jitsi x4, queue-bot, meshcentral).

