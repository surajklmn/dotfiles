# 🌌 Dotfiles — Rosé Pine for Hyprland and Noctalia


<p align="center">
  <img src="wallpapers/Moonrise.png" alt="Moonrise over a mountain ridge in Rosé Pine colors" width="100%" />
  <br /><em>Moonrise · one of the three included wallpapers</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/OS-CachyOS%20%2F%20Arch%20Linux-04a5e5?style=for-the-badge&logo=archlinux&logoColor=white" alt="OS" />
  <img src="https://img.shields.io/badge/WM-Hyprland-00c8b3?style=for-the-badge&logo=hyprland&logoColor=white" alt="Hyprland" />
  <img src="https://img.shields.io/badge/Bar-Noctalia-7aa2f7?style=for-the-badge" alt="Noctalia" />
  <img src="https://img.shields.io/badge/Theme-Ros%C3%A9%20Pine-191724?style=for-the-badge" alt="Rosé Pine" />
  <img src="https://img.shields.io/badge/Terminal-Kitty%20%2F%20Alacritty-bb9af7?style=for-the-badge" alt="Terminal" />
</p>

A clean, minimalist **Rosé Pine** desktop setup on **CachyOS / Arch Linux**, powered by **Hyprland** (configured in native Lua), **Noctalia** shell, and **UWSM** session manager.

---

## 🎨 Overview & Components

| Component | Software | Details |
| :--- | :--- | :--- |
| **OS** | [CachyOS](https://cachyos.org) / Arch Linux | Linux kernel with x86-64-v3/v4 optimizations |
| **Compositor** | [Hyprland](https://hyprland.org) | Modern Wayland compositor configured with native Lua |
| **Session Manager** | [UWSM](https://github.com/Vladimir-csp/uwsm) | Clean systemd-managed Wayland session |
| **Status Bar & Shell** | [Noctalia](https://github.com/noctalia-dev/noctalia) | Widgets, application launcher, notifications & volume/battery capsules |
| **Terminal** | [Kitty](https://sw.kovidgoyal.net/kitty/) / [Alacritty](https://alacritty.org) | Noctalia palette with CaskaydiaMono Nerd Font |
| **Editor** | [Neovim](https://neovim.io/) | Local Rosé Pine theme with an optional Tokyo Night fallback |
| **Screenshot Tool** | [Satty](https://github.com/gabm/satty) | On-screen annotation and screenshot utility |
| **Fonts** | Adwaita Sans and CaskaydiaMono Nerd Font | Shell text and terminal glyphs |
| **Wallpaper** | Noctalia wallpaper picker | Choose a local image with `Super + Ctrl + Space` |

---

## ⌨️ Common Keybindings

`SUPER` is mapped to the **Windows** key.

### Applications & Menus
| Shortcut | Action |
| :--- | :--- |
| `Super + Return` | Open Terminal (`kitty` / `alacritty`) |
| `Super + Space` | Open Application Launcher (Noctalia) |
| `Super + E` | Open File Manager (`dolphin`) |
| `Super + Shift + Return` | Open Web Browser (`brave-origin-nightly`) |
| `Super + Shift + N` | Open GNOME Text Editor |
| `Super + Escape` | Open Power & Session Menu |
| `Super + K` | Show Keybindings Cheat Sheet |
| `Super + Shift + K` | Search shortcuts |
| `Super + A` | Browse window previews in Noctalia |
| `Alt + Tab` / `Alt + Shift + Tab` | Cycle windows immediately |
| `Super + Ctrl + L` | Lock the desktop |

### Window Management
| Shortcut | Action |
| :--- | :--- |
| `Super + W` or `Super + Q` | Close Active Window |
| `Super + T` | Toggle Floating / Tiling |
| `Super + F` | Toggle Fullscreen |
| `Super + J` | Toggle Window Split Direction |
| `Super + O` | Pop Window Out (Float & Pin) |
| `Ctrl + Alt + Delete` | Confirm closing all windows |

### Utilities & Toggles
| Shortcut | Action |
| :--- | :--- |
| `Super + C` / `Super + V` | Universal Copy / Paste |
| `Super + Ctrl + V` | Open Clipboard Manager |
| `Super + Shift + Space` | Toggle Top Bar |
| `Super + Ctrl + Space` | Open Wallpaper Switcher |
| `Super + Shift + Backspace` | Toggle Window Gaps |
| `Super + Backspace` | Toggle Window Opacity |
| `Print` | Focused monitor in Satty |
| `Shift + Print` | All monitors in Satty |
| `Ctrl + Print` | Active window in Satty |
| `Ctrl + Shift + Print` | All monitors after three seconds |
| `Alt + Shift + Print` | Copy a region directly |
| `Super + Shift + Print` | Open the screenshots folder |
| `Alt + Print` | Region Screenshot |
| `Super + Print` | Color Picker (`hyprpicker`) |
| `Super + Ctrl + Print` | Select a region and copy English text with Tesseract |
| `Super + R` | Choose audio and record the focused display, or stop and save |
| `Super + Shift + R` | Convert the last 12 seconds of the newest recording to GIF |
| `Super + Ctrl + R` | Open the recordings folder |

In Satty, press `Enter` to copy and close, `Ctrl + S` to save and close, or `Escape` to cancel. Screenshots go to `~/Pictures/Screenshots`. Choose video only, desktop audio, microphone or both at each start. Press `Escape` to cancel the menu. H.264 recordings go to `~/Videos/Recordings`. The OCR shortcut keeps images in memory and leaves the clipboard alone when no text is found.

The separate GPU Screen Recorder overlay opens with `Left Alt + Z`. Fresh installations include its recording and replay shortcuts, with all three GPU screenshot keys cleared so Satty handles them. See [the overlay notes](INSTALL.md#gpu-screen-recorder-overlay) for device and shortcut checks.

---

## Appearance

The [wallpaper collection](wallpapers/README.md) includes Moonrise, Night Train and Tidal. Press `Super + Ctrl + Space` to choose one. The matching [local Brave theme](brave/rose-pine) uses Tidal on compatible new tab pages. See [installation and removal](INSTALL.md#brave-and-wallpapers) for browser-specific steps.

Noctalia supplies the colors for Hyprland, Kitty, Alacritty, GTK, Qt and btop. Select a built-in palette in Noctalia Settings or run `noctalia msg color-scheme-set builtin "Rosé Pine"`. The wallpaper stays independent of the palette.

Noctalia Greeter can sync the wallpaper, font and colors when installed. The lock screen uses a short fade. Clock placement and login widget geometry are saved per display in Noctalia’s local settings. Use `noctalia msg lockscreen-widgets-edit` to adjust them while unlocked.

## 📂 Repository Structure

```text
dotfiles/
├── alacritty/       # Alacritty and the generated Noctalia palette
├── boot/            # Optional Plymouth and Limine theme for CachyOS
├── brave/           # Local Rosé Pine browser theme
├── defaults/        # Initial recorder, Dolphin, GTK, Qt, btop and Fish settings
├── fastfetch/       # Terminal system information
├── hypr/            # Hyprland native Lua configs, window rules, keybinds & scripts
├── kitty/           # Kitty terminal emulator configuration
├── noctalia/        # Noctalia status bar, launcher widgets & appearance
├── nvim/            # Neovim configuration (Lazy.nvim setup)
├── satty/           # Satty screenshot annotation tool config
├── uwsm/            # UWSM environment variables & startup flags
├── wallpapers/      # Original landscape illustrations
├── build-portable   # Package the committed desktop for another computer
├── install          # User-level installer with preview and rollback
├── INSTALL.md       # Comprehensive installation & package restoration guide
└── README.md        # Rice showcase & reference guide
```

---

## 🚀 Quick Setup

On a fresh CachyOS desktop with Git and Python installed, run

```bash
git clone https://github.com/surajklmn/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles
./install --dry-run --packages
./install --packages
```

Existing configurations are preserved by default. See [the setup guide](INSTALL.md) for replacing older profiles, installing English OCR on an existing desktop, testing the shortcuts and applying the optional boot theme.

To transfer a committed snapshot without cloning on the other computer, follow [the portable installer instructions](INSTALL.md#portable-snapshot).
