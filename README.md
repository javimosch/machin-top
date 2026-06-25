# machin-top 📊

A live **system dashboard** written in [machin (MFL)](https://github.com/javimosch/machin). Single native binary, no dependencies — 26 KB.

Shows real-time system metrics with ANSI-colored progress bars.

```bash
machin-top
# machin-top — rbm21
# ──────────────────────────────────────────────
#   Uptime: 4d 5h 18m  |  Load: 1.32 1.18 1.37
#
#   CPU   0%  [████████░░░░░░░░░░░░]
#   MEM   7%  [██░░░░░░░░░░░░░░░░░░]  816 MB / 10 GB
```

## Usage

```bash
machin-top                    # live dashboard (refreshes every 2s)
machin-top --once             # single snapshot
machin-top -h                 # help
```

## Build

```bash
./build.sh
```

Requires [machin](https://github.com/javimosch/machin) and a C compiler (`cc`).

## Install

```bash
curl -fsSL https://github.com/javimosch/machin-top/releases/latest/download/top -o top && chmod +x top
```

## How it works

Reads `/proc/stat`, `/proc/meminfo`, `/proc/uptime`, `/proc/loadavg`, and `/etc/hostname` to gather system metrics. Calculates CPU usage by computing the delta between readings. Renders live updating ANSI dashboard using pomo's terminal patterns.

## Notes

Per-process data (`/proc/[pid]/stat`) is unavailable because those files report `stat()` size 0 — MFL's `read_file` uses `stat()` to determine file size. System-level metrics work correctly.

## License

MIT
