# SpotiPunk FM (Linux Fork)

**Your Spotify playlists as a radio station in Cyberpunk 2077 (patch 2.5, PC/Linux).**

> **This is a Linux/Proton fork** of the original [SpotiPunk FM](https://github.com/not-xtnct/spotipunk-fm) by not-xtnct. Modifications include:
> - Live album art via RedIMGRetriever
> - 5-second now-playing HUD popup under the minimap/quest tracker
> - Linux companion script with Python virtual environment setup
> - `run_with_steam.sh` wrapper for automatic launch with Steam

Tune in to **107.7 SpotiPunk FM** in any car or on the pocket radio, and your own playlist or Liked Songs plays like a vanilla station. Music pauses in cutscenes and menus, gets quieter during dialogue and holocalls, follows the game's car radio / radioport volume sliders, and shows the current track (with album art) in the radio popup. Skip songs with **1 / 3** or **LB / RB** while the radio list is open. It can also turn any folder of mp3 / flac / wav / ogg files into an extra station.

> **Unofficial fan mod.** Not affiliated with, endorsed by or sponsored by Spotify AB or CD PROJEKT RED. "Spotify" is a trademark of Spotify AB, "Cyberpunk 2077" of CD PROJEKT S.A. It uses Spotify's public Web API and Web Playback SDK with **your own** Spotify developer app and **Premium** account. Nothing is streamed anywhere but your own PC.

## What you need

### Required (all platforms)
- Cyberpunk 2077 **2.5** on PC
- [Cyber Engine Tweaks](https://www.nexusmods.com/cyberpunk2077/mods/107), [RED4ext](https://www.nexusmods.com/cyberpunk2077/mods/2380), and [RadioExt](https://www.nexusmods.com/cyberpunk2077/mods/4591), all updated for 2.5
- **Spotify Premium** (Spotify only allows playback control for Premium)
- A free [Spotify Developer App](https://developer.spotify.com/dashboard) (Client ID required, ~3 minutes to set up)

### Linux-specific
- **Python 3.10+** (usually preinstalled on most distros)
- **Google Chrome** or **Chromium** (optional: only for built-in Web Playback SDK player. Not required when controlling native Spotify app)
- **[RedIMGRetriever](https://www.nexusmods.com/cyberpunk2077/mods/31919)** (for live album art)
- **Proton GE** (recommended: GE-Proton11-16 or newer)

## Install (Linux)

### 1. Copy the mod files
Copy the `bin` folder from this repo into your Cyberpunk 2077 installation:

```bash
cp -r package/bin/* "/path/to/Cyberpunk 2077/bin/"
```

Or use your file manager to merge the folders.

### 2. Set up the Python companion
Open a terminal in the companion directory:

```bash
cd "/path/to/Cyberpunk 2077/bin/x64/plugins/cyber_engine_tweaks/mods/spotipunkFM/companion"
```

Create a Python virtual environment and install dependencies:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### 3. Log in to Spotify
Run the companion script to authenticate and pick a playlist:

```bash
.venv/bin/python spotipunk_fm.py
```

This opens your browser to enter your Spotify Developer Client ID and select a playlist. Leave this terminal window running while you play, or use the Steam wrapper below.

### 4. (Optional) Auto-launch with Steam
Use the included `run_with_steam.sh` wrapper to start the companion automatically with the game:

**Steam → Cyberpunk 2077 → Properties → Launch Options:**

```
WINEDLLOVERRIDES="winmm,version=n,b" TZ=UTC "/path/to/Cyberpunk 2077/bin/x64/plugins/cyber_engine_tweaks/mods/spotipunkFM/companion/run_with_steam.sh" %command%
```

Adjust the path to match your installation. The wrapper starts the companion in the background, launches the game, and closes the companion when you quit.

### 5. Test in-game
1. Launch Cyberpunk 2077
2. Hold **Z** (on foot) or **R** (in vehicle) to open the radio list
3. Select **107.7 SpotiPunk FM**
4. Your Spotify playlist should play, with album art visible in the station icon

## Install (Windows)
See the [original repo](https://github.com/not-xtnct/spotipunk-fm) for Windows instructions.

## Features (Linux additions)

### Live Album Art
The station icon in the radio menu dynamically updates to show the current track's album cover. Requires RedIMGRetriever.

### Now-Playing HUD Popup
A 5-second toast notification appears under the quest tracker when a new song starts, showing:
- Album art thumbnail
- Track title
- Artist name

Configurable position in `init.lua` (adjust `top = 720` in `SetMargin()` to move it).

## Troubleshooting (Linux)

### Companion won't start
- Ensure Chrome/Chromium is installed: `sudo pacman -S chromium` (Arch/CachyOS)
- Check that Spotify Premium is active
- Verify your Spotify Developer App has a valid Client ID

### Album art not showing
- Confirm RedIMGRetriever is installed and enabled
- Check `cyber_engine_tweaks.log` for Lua errors
- The cover downloads on the first track change—wait ~2 seconds after tuning in

### HUD popup not appearing
- Open the CET overlay and reload mods
- Check that `stationPlaying()` returns true (radio must be active)
- Adjust `top = 720` in `init.lua` if it's off-screen

### Game crashes or freezes
- Disable the mod and verify RedIMGRetriever works standalone
- Ensure you're using Proton GE (not default Proton)
- Check `companion.log` in the companion folder for Python errors

## How it works

```
Cyberpunk 2077
  RadioExt ............. shows the "SpotiPunk FM" station (no audio files of its own)
  spotipunkFM (CET mod)  watches the station + game state ─► state.json
                                                                                                  │
SpotiPunk FM companion (Python, hidden) ◄──────────────────────────────────────────────────────────┘
  ├─ Spotify Web API: fetches track info + album_art_url
  ├─ RedIMGRetriever: downloads and mounts album art as in-game texture
  └─ now_playing.json ─► the game's radio popup shows the track + cover
```

## Uninstall
Delete:
- `bin/x64/plugins/cyber_engine_tweaks/mods/spotipunkFM`
- `mods/radioExt/radios/SpotiPunk FM`
- Clear the Steam launch option if you set one

## Contributing
Issues and pull requests are welcome. This fork focuses on Linux/Proton compatibility and UI enhancements. See [CONTRIBUTING.md](CONTRIBUTING.md) for architecture details.

## License
[MIT](LICENSE). Original mod by not-xtnct. Credits: RadioExt by keanuWheeze (not included), `GameUI.lua` by psiberx (MIT), `json.lua` by rxi (MIT, tests only).
