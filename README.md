# GTK Desktop Explorer

![C](https://img.shields.io/badge/C-99%2F11-blue?logo=c)
![GTK](https://img.shields.io/badge/GTK-3.0-green)
![SDL2](https://img.shields.io/badge/SDL2-2.x-red)
![License](https://img.shields.io/badge/License-MIT-yellow)

A **full-featured desktop environment** built entirely in C using **GTK3** and **SDL2**. Bundles six mini-applications in one window, navigated via a home-screen grid — no Electron, no Python, pure C.

---

## 📱 Applications

| App | Description |
|-----|-------------|
| 🖼️ **Gallery** | Browse & enlarge Camera Roll images from `~/Pictures/Camera Roll` |
| 🎵 **Music Player** | Scan music folders, play MP3 files with pause/resume and a seek slider |
| 🧮 **Calculator** | Normal + Scientific modes (sin, cos, tan, log, exp …) |
| ⏰ **Alarm Clock** | Three preset alarms + fully custom hour/minute/AM-PM/day selector |
| 📅 **Calendar** | Month view with highlighted today, click-to-annotate dates, month/year navigation |
| 📷 **Camera** | Open PC webcam and capture images directly to Camera Roll |

---

## 🗂️ Project Structure

```
gtk-desktop-explorer/
├── src/
│   └── main.c          # Full application source (~3000 lines)
├── assets/
│   ├── glade.glade     # GTK UI layout (Glade XML)
│   ├── *.jpg           # UI background & icon images
│   ├── *.mp3           # Alarm sound files
│   └── ...
├── Makefile
├── .gitignore
└── README.md
```

---

## ⚙️ Prerequisites

Install via **MSYS2 MinGW64**:

```bash
pacman -S git
pacman -S mingw-w64-x86_64-gtk3
pacman -S mingw-w64-x86_64-sdl2
pacman -S mingw-w64-x86_64-sdl2_mixer
pacman -S mingw-w64-x86_64-ffmpeg
```

---

## 🔨 Build

```bash
make
```

Or manually (MinGW64 shell):

```bash
gcc src/main.c -o explorer \
    $(pkg-config --cflags --libs gtk+-3.0) \
    $(pkg-config --cflags --libs SDL2_mixer) \
    -Wl,--export-all-symbols \
    -lavformat -lavcodec -lavutil -lswresample
```

---

## 🚀 Run

```bash
./explorer.exe
```

> **Note:** Run from the project root so the `assets/` folder is found at the relative path.

---

## 🖥️ Usage

1. Launch — the home screen shows a grid of app icons.
2. Click any icon to open that application.
3. Each app has a **Back** button to return to the previous view and a **Home** button to jump straight back to the grid.

### Gallery
- Reads all files from `%USERPROFILE%\Pictures\Camera Roll` (auto-created if missing).
- Click a thumbnail to open a full-size view in a new window.

### Music Player
- Click **Add Folder** to register a music directory.
- Click any track in the list to start playback; drag the slider to seek.

### Calculator
- Toggle **Scientific** mode via the mode button for transcendental functions.

### Alarm Clock
- Toggle the preset switches (06:00 / 06:45 / 07:15) or click **Custom** to set any time.

### Calendar
- Navigate months with the combo box and spinner.
- Click any date to read or write a note — notes are saved to text files.

---

## 🏗️ Architecture

All six applications share a single **GtkStack** hosted in one `GtkWindow`.
Switching apps = swapping the visible stack page.
SDL2 runs in a dedicated **pthread** for audio so the GTK main loop is never blocked.

---

## 📄 License

MIT © 2025 **Siddh Mehta**
