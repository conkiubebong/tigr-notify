# tigr-notify

Desktop notifications for Tigr: Windows toast (via PowerShell WinRT) and Linux libnotify (via `notify-send`).

Equivalent to Python's `plyer.notification` / `win10toast`.

## Install

```sh
daomai install tigr-notify
```

For the Windows adapter also install `tigr-win32`:

```sh
daomai install tigr-win32
```

For the Linux adapter also install `tigr-posix`:

```sh
daomai install tigr-posix
```

## Usage

Import the platform adapter that matches your build target:

```python
import tigr_notify.notify_win as notify    # daomai build (Windows x64)
import tigr_notify.notify_linux as notify  # daomai build --target linux-x64
```

### Simple notification

```python
import tigr_notify.notify_win as notify

notify.notify("Build finished", "All tests passed.")
```

### Extended notification

```python
import tigr_notify.notify_win as notify

notify.notify_ex("Warning", "Disk almost full.", icon="warning", timeout_ms=8000)
```

## Public API

Both `tigr_notify.notify_win` and `tigr_notify.notify_linux` expose the same two functions:

```python
def notify(title: str, body: str) -> None
```
Show a desktop notification with default icon and 5-second timeout. Fire-and-forget.

```python
def notify_ex(title: str, body: str, icon: str = "info", timeout_ms: int = 5000) -> None
```
Show a desktop notification.

- `icon`: `"info"`, `"warning"`, or `"error"`. On Windows this is accepted but ignored (the PowerShell icon is used). On Linux it maps to `--urgency=normal` (info/warning) or `--urgency=critical` (error).
- `timeout_ms`: display duration in milliseconds. On Windows the toast duration is set by the system and this value is ignored. On Linux it is passed as `--expire-time` (the daemon may ignore it).

Both calls are fire-and-forget and silently ignore failures.

## Platform notes

### Windows

Uses `ShellExecuteW` from `shell32.dll` to spawn `powershell.exe` with a hidden window. The PowerShell script loads the `Windows.UI.Notifications` WinRT type and shows a `ToastText02` notification. The notification appears in the Windows Action Center. Requires Windows 10 or later.

Native builds only: `daomai build`; `daomai run` cannot call `shell32.dll`.

### Linux

Spawns `notify-send` (from the `libnotify-bin` package on Debian/Ubuntu) through `tigr-posix`. The notification appears on GNOME, KDE, XFCE and any desktop with a libnotify-compatible daemon. `notify-send` must be on the `PATH` or at `/usr/bin/notify-send`.

Build with `daomai build --target linux-x64`.

## Tests

```sh
powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1
```

The test suite checks the pure string-building helpers (escaping, PowerShell command construction) without displaying any real notifications.
