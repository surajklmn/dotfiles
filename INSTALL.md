# Reproducing the Rosé Pine desktop

This profile targets CachyOS with Hyprland's Lua configuration, UWSM, Noctalia and Satty. It was checked with Hyprland 0.57.2, Noctalia 5.8.0, Satty 0.23.1, GPU Screen Recorder 6.2.4 and Neovim 0.13. Keep the checkout in a permanent location because the profiles link to it.

## Fresh CachyOS installation

Use a normal user account with Git, Python and the CachyOS repositories available. From the repository root, preview the changes and install with

```bash
./install --dry-run --packages
./install --packages
```

- `./install` by itself sets up user files and reports missing packages. Only `--packages` invokes `sudo pacman -S --needed` for missing dependencies. Review pacman's proposed changes. The installer uses the enabled repositories.
- The installer links `alacritty`, `fastfetch`, `hypr`, `kitty`, `noctalia`, `nvim`, `satty` and `uwsm` under `~/.config`. Existing links to this checkout stay in place. Existing conflicting profiles stay in use.
- To replace conflicting profiles, preview `./install --dry-run --replace` first. Run `./install --replace` from outside a running Hyprland session to move each conflict into a private backup before linking. You can combine `--replace` and `--packages`.
- The installer only creates absent files for Dolphin, GTK, Qt, KDE icons, Fish and btop. Noctalia generates their palettes. Fish stays optional as a login shell. The browser bindings prefer Brave Origin Nightly when installed and use Brave on a clean installation.
- Select **Hyprland (uwsm-managed)** at login. Choose a wallpaper with `Super + Ctrl + Space`. Noctalia keeps wallpaper, per-display positions and location in local state. If Noctalia Greeter is configured, the shell can sync its appearance. The installer leaves the login manager, graphics drivers, bootloader and local accounts alone.
- Neovim loads `nvim/colors/rose-pine.lua` locally. The existing lazy.nvim and Mason setup needs network access on a fresh machine for plugins and language servers. Use `:colorscheme tokyonight-night` for the previous look.

To undo a run, use the exact `./install --restore <backup>` command printed by the installer. Each manifest lives under `~/.local/state/dotfiles/install-*`. Add `--dry-run` for a preview. Restore keeps changed files, packages and captured media. If a profile has changed since installation, its earlier copy stays in the backup for manual review.

## Brave and wallpapers

The installer links three local illustrations into `~/Pictures/Wallpapers`, preserving existing files. Open the Noctalia picker with `Super + Ctrl + Space`. Your current selection stays in local settings.

To use [Rosé Pine • Tidal](brave/rose-pine) in Brave, open `brave://extensions`, enable **Developer mode**, click **Load unpacked** and choose the `brave/rose-pine` folder in this checkout. Repeat in each desired profile. The [Chromium theme](https://developer.chrome.com/docs/extensions/develop/ui/themes) contains only a manifest and a PNG. Brave's own new tab page can override the background. In that case, use **Customize** on a new tab to choose `Rose-Pine-Tidal.png` from the wallpaper folder. To undo, reset the theme in `brave://settings/appearance` and restore any previous custom profile color.

Dolphin uses the generated Noctalia scheme and Breeze Dark icons. Places bookmarks stay private to the machine. Drag `Projects`, `Pictures/Screenshots` and `Videos/Recordings` into Places to reproduce the favorites on another machine.

## Laptop power

[Noctalia hooks](https://docs.noctalia.dev/noctalia/v5.8.0/automation/hooks/) call `hypr-power` at shell startup and on charge transitions. It chooses Balanced on mains and Power Saver while discharging. Devices without a system battery are skipped. Manual profile changes last until the next event. The low battery warning is set at 15%. The helper leaves charge limits, CPU limits and suspend settings alone.

Check `powerprofilesctl get` after plugging and unplugging. Run `~/.config/hypr/scripts/hypr-power` to apply the choice immediately. Remove the four `hypr-power` entries from `[hooks]` to keep profile selection manual.

## Capture shortcuts

On an existing machine with GPU Screen Recorder, FFmpeg, wl-clipboard and Noctalia, the only additional packages for English OCR are

```bash
sudo pacman -S --needed tesseract tesseract-data-eng
```

| Shortcut | What to check |
| --- | --- |
| `Super + Ctrl + Print` | Select some English text and paste it in an editor. Cancel a second selection and verify that the previous clipboard survives. |
| `Super + R` | Choose audio, wait for the start notification, then press again to stop. Escape cancels the menu. Check the timestamped MP4 in `~/Videos/Recordings`. The selected monitor is fixed when recording starts. |
| `Alt + Print` | Select a region in Noctalia, annotate in Satty and press `Enter` to copy or `Ctrl + S` to save. |
| `Super + Shift + R` | Convert the end of the latest capture to a looping GIF, up to 12 seconds at 15 fps with a maximum width of 960 px. |
| `Super + Ctrl + R` | Open the recordings folder in Dolphin. |
| `Super + Shift + K` | Search all configured shortcuts. |

A rose recording icon appears in Noctalia’s tray via Ayatana AppIndicator while the recorder runs. Use its **Stop and save** menu item or press `Super + R` again. If the tray is unavailable, the shortcut still works. For a different clip or length, run `~/.config/hypr/scripts/hypr-gif --seconds 6 /path/to/clip.mp4`. Conversion uses FFmpeg locally and keeps the original video.

OCR passes a PNG to Tesseract through standard input. Text follows the normal clipboard history settings. The helper never puts recognized text in notifications. GPU Screen Recorder uses a dedicated control socket in `$XDG_RUNTIME_DIR/hypr-record`. It records at up to 60 fps. Each start offers **Video only** first, then desktop audio, microphone or both. Audio uses the default output and input. Choosing both mixes them into one AAC track. The helper leaves mute settings alone. Stop before logging out. For diagnostics, run `~/.config/hypr/scripts/hypr-record` from a terminal and use `Super + R` to stop.

## Optional CachyOS boot colors

The helper targets an existing Limine 12 installation with its EFI partition at `/boot`, the CachyOS Limine mkinitcpio hook, Plymouth's two-step plugin and an existing `splash` option. It checks for conflicting configuration files, Secure Boot and configuration enrollment before writing. Leave those protections as configured if the check stops.

On AC power, with no package update running, review `boot/theme.py` and run

```bash
sudo ./boot/theme.py --check
sudo ./boot/theme.py --apply
```

The first command is read-only. The second checks again, backs up both configuration files under `/var/backups/rose-pine-boot/active`, sets the [Limine terminal palette](https://github.com/Limine-Bootloader/Limine/blob/v12.x/CONFIG.md) and reuses Plymouth's installed spinner and password dialogs. The [CachyOS Limine hook](https://packages.cachyos.org/package/cachyos/x86_64/limine-mkinitcpio-hook) rebuilds the installed kernels' initramfs images and updates their entries. The helper leaves boot order, timeout, verification settings and kernel options alone.

Check the command output before rebooting. A hidden boot menu or a fast boot can make these changes hard to see. If a rebuild fails, resolve any reported error before rebooting. If an active backup remains, undo the theme from the repository with

```bash
sudo ./boot/theme.py --restore
```

Restore merges the previous colors into the current menu, selects the previous splash and rebuilds the images. This preserves newer kernel entries. A successful restore archives the backup beside `active`.
