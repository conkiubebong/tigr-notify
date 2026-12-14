# tigr-notify

Desktop notifications for Tigr programs: Windows toast notifications through PowerShell, and Linux
notifications through `notify-send`. A call starts the helper program and returns without waiting for it.

## Install

```sh
daomai install tigr-notify
```

The Windows adapter also needs `tigr-win32`, the Linux adapter `tigr-posix`.

## Example

Windows (on Linux, import `tigr_notify.notify_linux` instead):

```tigr
import tigr_notify.notify_win as notify

notify.notify("Build finished", "All tests passed.")
```

```sh
daomai build -o main.exe main.tg
```

**Windows: do not pass untrusted text.** A typographic quote such as U+2019 in the title or body is not
escaped and lets the text run PowerShell commands. See [Windows](notify/docs/platforms/windows.md#text-escaping).

## Imports

| Import | Contents | Documentation |
|---|---|---|
| `tigr_notify.notify_win` | `notify`, `notify_ex` for Windows x64 | [Windows](notify/docs/platforms/windows.md) |
| `tigr_notify.notify_linux` | The same functions for Linux x64 | [Linux](notify/docs/platforms/linux.md) |
| `tigr_notify` | `VERSION` | [Sending notifications](notify/docs/sending.md) |
| `notify` | Re-exports `VERSION`; not installable until a release lists it | [Sending notifications](notify/docs/sending.md) |

Start with the [documentation index](notify/docs/README.md).

## License

MIT or Apache-2.0: [MIT](notify/LICENSE-MIT), [Apache-2.0](notify/LICENSE-APACHE).
