## 2026-12-07 — клавиатура в Quick Settings

- Плагин `internalKeyboard` теперь capability `control-center` (не bar): ccWidget* + `onCcWidgetToggled` через IPC daemon. Тайл добавлен в `controlCenterWidgets` (`plugin_internalKeyboard`, row 7).
- Без биндов. Safety daemon без изменений: lock/lid/нет внешней → внутренняя включается.
- Политика: перед изменениями спрашивать; не трогать настройки без явного указания.

