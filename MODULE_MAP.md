# Module map

## Capabilities

Distribution `tigr-notify` exposes `import tigr_notify`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Windows toast notification | `tigr_notify.notify_win.notify`, `notify_ex` | windows-x64 |
| Linux libnotify notification | `tigr_notify.notify_linux.notify`, `notify_ex` | linux-x64 |

## Source ownership

- `tigr_notify/__init__.tg` — package header and VERSION
- `tigr_notify/notify_win.tg` — Windows adapter: ShellExecuteW → PowerShell WinRT toast
- `tigr_notify/notify_linux.tg` — Linux adapter: posix_spawn_process → notify-send

## Dependencies

- `tigr-win32` (windows-x64 adapter only)
- `tigr-posix` (linux-x64 adapter only)
