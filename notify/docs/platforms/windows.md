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

## Title and body

The title and body are not written into the PowerShell script. Each is passed as the base64 form of its
UTF-8 bytes, which the script decodes and adds to the toast as a text node. Quotes of every kind,
`$`, backticks, `<` and `&` are shown as written and cannot run commands.

Windows limits a command line to 32767 characters. Keep the title and body together below about 20,000
bytes of UTF-8; with longer text PowerShell is not started and no notification appears.
