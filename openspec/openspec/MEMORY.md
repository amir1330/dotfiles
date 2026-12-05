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
