# Module map

## Capabilities

Distribution `tigr-notify` exposes:

| Import name | Platform | Description |
|---|---|---|
| `tigr_notify` | All | `VERSION`; contains the adapters below |
| `tigr_notify.notify_win` | Windows x64 | Toast notification: `notify`, `notify_ex` |
| `tigr_notify.notify_linux` | Linux x64 | libnotify notification: `notify`, `notify_ex` |
| `notify` | All | Re-exports `VERSION`; to be added to `update.json` imports at the next release |

## Source ownership

| Path | Contents |
|---|---|
| `notify/__init__.tg` | Main package: re-export of `VERSION` |
| `notify/docs/` | User documentation |
| `tigr_notify/__init__.tg` | Package description and `VERSION` |
| `tigr_notify/notify_win.tg` | Windows adapter: `ShellExecuteW` to a PowerShell WinRT toast |
| `tigr_notify/notify_linux.tg` | Linux adapter: `posix_spawn_process` to `notify-send` |
| `tigr_notify/_linux_argv.tg` | Internal: the `notify-send` argument list |
| `tests/` | Test of the PowerShell command line and the `notify-send` arguments, run by `tests/run_tests.ps1` |

## Dependencies

- `tigr-win32` (`notify_win` only)
- `tigr-posix` (`notify_linux` only)
