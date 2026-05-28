# hyprland-dual-screen

Use a spare laptop, tablet, or browser-capable device as a wireless second monitor for a Hyprland/Omarchy desktop.

This setup creates a native Hyprland headless output, positions it beside your main monitor, then starts [Weylus](https://github.com/H-M-H/Weylus) so the second device can view and interact with that virtual screen from a browser.

## What This Does

- Creates a Hyprland virtual monitor with `hyprctl output create headless`.
- Detects the new monitor name, usually something like `HEADLESS-1`.
- Configures it as `1920x1080@60`, placed to the right of your main display.
- Starts the Weylus server.
- Lets another device on your local network connect to Weylus in a browser.
- Cleans up Weylus and any active `HEADLESS-*` outputs when stopped.

## Requirements

On the main computer:

- Linux running Hyprland.
- `hyprctl` available in your shell.
- Weylus installed.
- Bash.
- A local network connection shared with the second device.

On the second device:

- A modern web browser.
- Access to the same local network as the main computer.

Optional but useful:

- A firewall rule allowing Weylus traffic on your local network.
- A stylus or touchscreen device if you want tablet-style input.

## Install

Clone this repository:

```bash
git clone <repo-url>
cd hyprland-dual-screen
```

Install Weylus using your distro package manager or from the official Weylus releases.

On Arch/Omarchy-style systems, Weylus is commonly installed from the AUR:

```bash
yay -S weylus
```

Make the scripts executable:

```bash
chmod +x start_dual_monitor.sh stop_dual_monitor.sh
```

Optional: copy or symlink them somewhere in your `PATH`, for example:

```bash
ln -s "$PWD/start_dual_monitor.sh" ~/.local/bin/start-dual-monitor
ln -s "$PWD/stop_dual_monitor.sh" ~/.local/bin/stop-dual-monitor
```

## Start

Run:

```bash
./start_dual_monitor.sh
```

The script will:

1. Create a new headless Hyprland output.
2. Detect the generated `HEADLESS-*` monitor name.
3. Configure it as:

```text
1920x1080@60, position 1920x0, scale 1.20
```

4. Start Weylus.

Leave the terminal open while using the wireless monitor. Weylus runs in the foreground.

## Connect From the Second Device

After Weylus starts, open the Weylus web page from the second device.

Usually the address looks like:

```text
http://<main-computer-ip>:1701
```

Find your main computer IP address with:

```bash
ip addr
```

In the Weylus page, choose the virtual monitor as the capture/display target. The script prints the detected name, for example:

```text
Detected virtual monitor as: HEADLESS-1
```

Select that same `HEADLESS-*` output in Weylus.

## Stop

Run this from another terminal:

```bash
./stop_dual_monitor.sh
```

The stop script will:

- Stop Weylus with `killall weylus`.
- Find all active `HEADLESS-*` monitors.
- Remove each virtual monitor with `hyprctl output remove`.

If you installed the optional symlinks, you can use:

```bash
start-dual-monitor
stop-dual-monitor
```

## Customize the Layout

Edit this line in `start_dual_monitor.sh`:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, 1920x0, 1.20"
```

Format:

```text
<monitor-name>, <resolution>@<refresh>, <x-position>x<y-position>, <scale>
```

Common examples:

Place the virtual monitor to the right of a 1920x1080 main display:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, 1920x0, 1.20"
```

Place it to the left:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, -1920x0, 1.20"
```

Place it above:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, 0x-1080, 1.20"
```

Use a 1366x768 virtual display:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1366x768@60, 1920x0, 1"
```

Use no scaling:

```bash
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, 1920x0, 1"
```

## Useful Commands

List active monitors:

```bash
hyprctl monitors
```

Create a headless output manually:

```bash
hyprctl output create headless
```

Remove a headless output manually:

```bash
hyprctl output remove HEADLESS-1
```

Reload Hyprland config:

```bash
hyprctl reload
```

Check Hyprland config errors:

```bash
hyprctl configerrors
```

## Troubleshooting

### Weylus page does not open

- Make sure Weylus is running.
- Make sure both devices are on the same network.
- Try opening `http://localhost:1701` on the main computer first.
- Check your firewall and allow Weylus on the local network.

### No `HEADLESS-*` monitor appears

Run:

```bash
hyprctl monitors
```

If no headless monitor appears, make sure you are running Hyprland and that `hyprctl output create headless` works on your system.

### The virtual screen appears in the wrong place

Adjust the position value in `start_dual_monitor.sh`.

The default `1920x0` assumes your main monitor starts at `0x0` and is 1920 pixels wide. If your main monitor has a different resolution, update the x/y position.

### Everything looks too large or too small

Change the scale value at the end of the monitor line:

```bash
1
1.20
1.50
2
```

Lower values show more content. Higher values make UI elements larger.

### Weylus starts, but captures the wrong screen

In the Weylus browser interface, change the capture target to the detected `HEADLESS-*` output printed by the start script.

### A virtual monitor is stuck

Run:

```bash
./stop_dual_monitor.sh
```

Or remove it manually:

```bash
hyprctl output remove HEADLESS-1
```

## Current Defaults

The current `start_dual_monitor.sh` defaults are:

| Setting | Value |
| --- | --- |
| Virtual display type | Hyprland headless output |
| Resolution | `1920x1080` |
| Refresh rate | `60Hz` |
| Position | `1920x0` |
| Scale | `1.20` |
| Server | `weylus` |

The current `stop_dual_monitor.sh` removes every active monitor matching `HEADLESS-*`.

## Notes

- The stop script uses `killall weylus`, so it will stop all running Weylus processes for your user session.
- The script is designed for a temporary wireless second monitor session, not a permanent Hyprland monitor config.
- For a permanent setup, move the final monitor layout into your Hyprland monitor configuration instead of creating it only from this script.
