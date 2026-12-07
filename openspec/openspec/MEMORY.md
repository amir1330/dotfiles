## 2026-12-07 — Firefox: правильный текст в светлой теме

- Pywalfox light-шаблон берёт текст из `color0`, а фон выводит из `color7`. Мы клали в `color0` светлый surface → текст был почти белым на светлом фоне (сайдбар/тулбар).
- В `sync_pywalfox`: в light-режиме `color0 = on_surface` (тёмный), `color7 = surface` (светлый); в dark — наоборот (`color0=background`, `color7=surface_dim`). Плюс синк теперь вызывает `pywalfox light|dark` перед `pywalfox update`, чтобы тема совпадала с режимом DMS.
- Итог: в light UI серый фон Pywalfox + тёмный читаемый текст; в dark — тёмный фон + светлый текст. Проверено скриншотами.

