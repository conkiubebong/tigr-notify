# tigr_notify documentation

| Page | Read it to |
|---|---|
| [Sending notifications](sending.md) | call `notify` and `notify_ex` |
| [Windows](platforms/windows.md) | build on Windows and know the escaping limits |
| [Linux](platforms/linux.md) | install `notify-send` and know what the arguments become |

## Choosing the import

There is one file per operating system. Both define the same functions:

| Build target | Import | Build command |
|---|---|---|
| Windows x64 | `tigr_notify.notify_win` | `daomai build -o main.exe main.tg` |
| Linux x64 | `tigr_notify.notify_linux` | `daomai build --target linux-x64 -o main main.tg` |

The packages `tigr_notify` and `notify` contain no notification function, only `VERSION`. There is no
adapter for other platforms.
