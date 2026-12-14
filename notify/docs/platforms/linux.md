# Linux

Import `tigr_notify.notify_linux`. It needs the `tigr-posix` module, and `notify-send` at
`/usr/bin/notify-send` (from libnotify) with a running notification daemon. On Debian and Ubuntu the
package is `libnotify-bin`.

```sh
daomai install tigr-posix
daomai build --target linux-x64 -o main main.tg
```

## How it works

Each call starts `/usr/bin/notify-send` directly, without a shell and without a `PATH` search, in a new
session:

```text
notify-send <title> <body> --urgency=<normal|critical> --expire-time=<timeout_ms>
```

If `notify-send` is missing or cannot be started, the call returns without an error.

## Display time

A negative `timeout_ms` is sent as 0, and a value above 2147483647 as 2147483647. The notification daemon
decides how to apply the value and may ignore it. In the desktop notification specification, 0 means that
the notification does not expire.

## Limits

- No `--` separator is passed, so `notify-send` may read a title or body that starts with `-` as an option.
- The module does not wait for the `notify-send` process. A long-running program keeps one finished
  (zombie) process entry per call until it exits.
