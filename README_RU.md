# cim

Запросы WMI для banix: через wmic, если он есть, иначе через PowerShell.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `cim` |
| license | MIT |

`:.cim.get class props where` заполняет `.cim.n` и `.cim[k].<prop>` для каждого экземпляра. Использует `wmic.exe`, пока он есть в Windows, иначе `Get-WmiObject`.

Пакет [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin) — Unix-подобного окружения для Windows на batch.

## Установка

```bat
batget install cim
```

## Состояние

Работает. Код следует второму соглашению о вызове banix; вывод и коды выхода совпадают с первой версией.

## Лицензия

MIT, см. [LICENSE.md](LICENSE.md). English: [README.md](README.md).
