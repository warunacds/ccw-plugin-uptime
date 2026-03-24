# ccw-plugin-uptime

A [ccstatuswidgets](https://github.com/warunacds/ccstatuswidgets) plugin that shows system uptime in your Claude Code status line.

## Example Output

```
⬆ 3d 12h     — days + hours
⬆ 5h 23m     — hours + minutes (less than a day)
⬆ 12m        — minutes only (less than an hour)
```

## Install

```bash
ccw plugin add github.com/warunacds/ccw-plugin-uptime
```

## Enable

```bash
ccw add uptime
```

## How It Works

The plugin reads system uptime (via `sysctl` on macOS or `/proc/uptime` on Linux) and outputs a compact duration string. Results are cached for 5 minutes.

## License

MIT
