# Sending notifications

Both adapters define the same two functions.

| Function | Effect |
|---|---|
| `notify(title: str, body: str) -> None` | Same as `notify_ex(title, body, "info", 5000)` |
| `notify_ex(title: str, body: str, icon: str = "info", timeout_ms: int = 5000) -> None` | Show a notification with an urgency and a display time |

On Windows:

```tigr
import tigr_notify.notify_win as notify

notify.notify("Build finished", "All tests passed.")
notify.notify_ex("Warning", "Disk almost full.", icon="warning", timeout_ms=8000)
```

On Linux:

```tigr
import tigr_notify.notify_linux as notify

notify.notify("Build finished", "All tests passed.")
notify.notify_ex("Error", "Compilation failed.", icon="error", timeout_ms=0)
```

## `icon` and `timeout_ms`

Windows ignores both arguments. On Linux they become `notify-send` options:

| `icon` | Urgency |
|---|---|
| `"error"` | `critical` |
| `"info"`, `"warning"` and any other value | `normal` |

`timeout_ms` is passed as `--expire-time`; see [Linux](platforms/linux.md#display-time).

## No result, no error

The functions return nothing and do not report whether a notification appeared. They do not wait for the
notification. A program that must know the outcome cannot use this module for that.

## Version

```tigr
from tigr_notify import VERSION

print(VERSION)
```

The `notify` package re-exports the same value. It is not installable until a release lists it.
