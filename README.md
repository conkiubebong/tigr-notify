# tigr-notify

Desktop notifications for Tigr: Windows toast notifications via PowerShell WinRT and Linux notifications via notify-send (libnotify). Fire-and-forget; returns immediately after dispatching.

## Install

```
daomai install tigr-notify
```

## Quick start

```tigr
# Windows
import tigr_notify.notify_win as notify

notify.notify("Build finished", "All tests passed.")
notify.notify_ex("Warning", "Disk almost full.", icon="warning", timeout_ms=8000)
```

```tigr
# Linux
import tigr_notify.notify_linux as notify

notify.notify("Build finished", "All tests passed.")
notify.notify_ex("Error", "Compilation failed.", icon="error", timeout_ms=0)
```

## API

Both platform adapters expose the same two functions.

### `notify(title: str, body: str) -> None`
Show a desktop notification with default icon and 5-second timeout. Equivalent to `notify_ex(title, body, icon="info", timeout_ms=5000)`. Fire-and-forget; failures are silently ignored.

### `notify_ex(title: str, body: str, icon: str = "info", timeout_ms: int = 5000) -> None`
Show a desktop notification with explicit icon and timeout.

`icon` values:
- `"info"` — normal urgency (default)
- `"warning"` — normal urgency, shown differently on some desktops
- `"error"` — critical urgency

`timeout_ms`: display duration in milliseconds (passed as `--expire-time` on Linux; ignored on Windows, which controls duration independently). Use 0 for the daemon default.

On Windows the `icon` and `timeout_ms` arguments are accepted for API compatibility but are ignored.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ✅ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
