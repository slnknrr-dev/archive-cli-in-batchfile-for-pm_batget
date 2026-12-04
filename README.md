# archive

tar, zip and unzip for Windows, through the tar of Windows (bsdtar), with the options and messages people know.

| field | value |
|---|---|
| kind | cli |
| version | 0.1.0 |
| category | system |
| bin | `tar` `unzip` `zip` |
| license | MIT |

```bat
tar -czf backup.tgz C:\work\site
tar -tvf backup.tgz
zip -r site.zip site -x "*.log"
unzip -l site.zip
unzip -d C:\deploy -o site.zip
```

A package of [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin), a Unix-like userland for Windows written in batch.

## Commands

| command | options | how |
|---|---|---|
| `tar` | those of bsdtar: `-c -x -t -v -f -z -j -J -C --exclude` and more | `%SystemRoot%\System32\tar.exe`, which every Windows has since 10 1803; a `tar` of Git or MSYS earlier on `PATH` does not get in the way |
| `zip` | `-r -q -0..-9 -x` | makes the archive, or adds to an existing one; prints `adding:` lines |
| `unzip` | `-l -o -n -q -d -x`, files to extract | prints `Archive:`, `creating:` and `inflating:` lines, or the list with lengths, dates and names |

## Limitations

- `zip` adds folders whole (`-r` or not), and a file added again is stored a second time; `-u`, `-d`, `-m` and `-j` are not there.
- `unzip` does not ask before overwriting: it overwrites, or keeps with `-n`.
- Dates in `unzip -l` are those of bsdtar, with the month in the language of Windows.

## Install

```bat
batget install archive
```

## Status

Works. The test in `test/` runs in CI against the modular and the built commands.

## License

MIT, see [LICENSE.md](LICENSE.md). По-русски: [README_RU.md](README_RU.md).
