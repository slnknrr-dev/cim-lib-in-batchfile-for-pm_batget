# cim

WMI queries for banix: wmic where present, PowerShell otherwise.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `cim` |
| license | MIT |

`:.cim.get class props where` fills `.cim.n` and `.cim[k].<prop>` for every instance. It uses `wmic.exe` while Windows still ships it and falls back to `Get-WmiObject`.

A package of [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin), a Unix-like userland for Windows written in batch.

## Install

```bat
batget install cim
```

## Status

Works. The code follows the second banix calling convention; output and exit codes match the first version.

## License

MIT, see [LICENSE.md](LICENSE.md). По-русски: [README_RU.md](README_RU.md).
