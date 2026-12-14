# Windows

Import `tigr_notify.notify_win`. It needs the `tigr-win32` module.

```sh
daomai install tigr-win32
daomai build -o main.exe main.tg
```

## How it works

Each call uses `ShellExecuteW` to start `powershell.exe` with a hidden window. The PowerShell script fills
the `ToastText02` toast template (title and body) and shows it through the WinRT
`Windows.UI.Notifications` API. The toast is shown under PowerShell's application ID, so Windows displays it
as coming from PowerShell.

`icon` and `timeout_ms` are accepted so that the code matches Linux, and are ignored.

The call returns before the notification appears. Failures are ignored.

## Text escaping

The title and body are placed inside single-quoted PowerShell strings, on a double-quoted command line.
Only the ASCII apostrophe `'` is escaped.

- **Typographic quotes are not escaped.** PowerShell also treats U+2018, U+2019, U+201A and U+201B as
  single quotes. Such a character ends the string: the notification is then usually lost because the
  script no longer parses, and crafted text can run PowerShell commands with the rights of your program.
  Do not pass text from users, files or the network unless you remove or replace these characters first.
- Double quotes `"` are removed by command-line parsing and do not show in the notification.
