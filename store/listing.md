# Microsoft Store listing: Dynamic Notch Island

Copy each field into Partner Center as written. Limits are Partner Center's.

## Product

| Field | Value |
|---|---|
| Product type | EXE or MSI app |
| Name to reserve | Dynamic Notch Island |
| Category | Productivity |
| Pricing | Free |
| Markets | All markets |
| Discoverability | Make this product available and discoverable in the Microsoft Store |
| Website | https://shafat21.github.io/DynamicNotch/ |
| Support contact | https://github.com/Shafat21/DynamicNotch/issues |
| Privacy policy URL | https://shafat21.github.io/DynamicNotch/privacy.html |

## Package

| Field | Value |
|---|---|
| Package URL | `https://github.com/Shafat21/DynamicNotch/releases/download/v<VERSION>/Dynamic.Notch.Island_<VERSION>_x64-store-setup.exe` |
| Architecture | x64 |
| App type | EXE |
| Installer parameters (silent) | `/S` |
| Language | English (United States) |

A new release needs a new URL (new version in the path); never replace the file behind a submitted URL.

## System requirements (Properties)

Partner Center has only a hardware grid here (no OS or Internet fields):

- Minimum: **Mouse** (the island opens on hover; a touchpad counts)
- Recommended: **Microphone** (voice dictation only)
- Everything else blank (Memory, DirectX, GPU memory, Processor, Graphics)

Store listing page → **Additional system requirements**:
- Minimum: `Windows 10 or Windows 11 (64-bit)`
- Recommended: `Microphone for voice dictation. Internet connection for weather, lyrics, cloud dictation and updates.`

Availability: tick "Distribute to new regions as they become available".

Notes for certification (below) go on the Properties page for EXE apps. Contact details: blank (support URL covers it).

## Store listing: English (United States)

### Description (max 10,000)

```
Dynamic Notch Island puts a small pill at the top of your screen. It shows the time, what's playing and how your coding agents are doing. Hover it and it opens into a dashboard; move away and it shrinks back out of your way.

DASHBOARD
• Home: clock, weather, now playing, calendar, notes, reminders and more, as cards you can rearrange
• Music: album art, seek bar, playback controls and synced lyrics
• Calendar: today's agenda from the Windows Calendar app and iCal links, with Join buttons for online meetings
• Timer, tasks, notes, reminders with snooze, clipboard history, system stats, sound and brightness, Bluetooth devices
• Shelf: drop files on the island to keep them handy, then drag them back out where you need them
• Launcher: pin apps and start them in one click

PAL, YOUR CODING AGENT COMPANION
• Works with Claude Code, Codex, Gemini CLI, Cursor and Copilot CLI
• See every session at a glance: working, waiting for you, done or error
• Answer permission prompts and questions right from the island, without switching to the terminal
• Claude plan usage ring with reset times

VOICE DICTATION
• Hold Ctrl+Win, speak, release: the text is typed into the app you're using
• Offline transcription on your computer, in 1600+ languages, or cloud transcription with your own OpenAI or Groq key
• Dictionary, replacements, snippets and history

SCREENSHOTS
• Capture a region, a window or the whole screen with a hotkey or from the tray

MADE TO FIT YOUR DESKTOP
• 7 themes, accent colours, pill or notch shape, compact layout and adjustable size
• Hides itself in fullscreen games and videos
• Click-through: only the island takes the mouse, the desktop under it stays usable
• Drag it to any screen edge

PRIVATE BY DESIGN
No accounts and no telemetry. Your notes, tasks and settings stay on your computer.

Dynamic Notch Island is open source (Apache-2.0): https://github.com/Shafat21/DynamicNotch
```

### Short description (max 1,000)

```
A Dynamic Island for Windows: a pill at the top of your screen that opens into a dashboard with music and lyrics, calendar, weather, notes, reminders, offline voice dictation and Pal, a companion for Claude Code, Codex, Gemini CLI, Cursor and Copilot CLI.
```

### What's new in this version (max 1,500)

```
• Tray menu: Take Screenshot, Start / Stop Dictation and Custom Drop (opens the Shelf)
• Lower memory use while the island is idle
```

### Product features (max 20, 200 characters each)

1. Hover the pill at the top of your screen to open a dashboard; it shrinks back when you move away
2. Music player with album art, seek bar and synced lyrics
3. Today's agenda from Windows Calendar and iCal links, with Join buttons
4. Companion for Claude Code, Codex, Gemini CLI, Cursor and Copilot CLI sessions
5. Answer coding agent permission prompts and questions from the island
6. Offline voice dictation in 1600+ languages: hold Ctrl+Win, speak, release
7. Screenshots of a region, window or screen with a hotkey
8. Notes, tasks, reminders with snooze, and a focus timer
9. Clipboard history and a Shelf for files you drag in and out
10. 7 themes, accent colours, pill or notch shape and a compact layout
11. Hides in fullscreen games and videos; click-through everywhere else
12. No accounts, no telemetry; your data stays on your computer

### Search terms (max 7, 40 characters each)

1. dynamic island
2. notch
3. music widget
4. dictation
5. claude code
6. productivity
7. desktop widget

### Copyright and trademark info (max 200)

```
© 2026 Shafat. Licensed under Apache-2.0.
```

### Additional license terms (max 10,000)

```
Licensed under the Apache License, Version 2.0: https://github.com/Shafat21/DynamicNotch/blob/main/LICENSE
Third-party notices are installed with the app (THIRD_PARTY_NOTICES.md).
```

### Developed by

```
Shafat
```

### Images (in `store/images/`)

| Slot | File |
|---|---|
| Screenshots (desktop), in this order | `screenshot-01-home.png` … `screenshot-08-appearance.png` (1920×1080) |
| 1:1 box art | `boxart-1080x1080.png` |
| 2:3 poster art | `poster-720x1080.png` |

Screenshot captions (optional, one per image):
1. Your desktop, one hover away
2. A companion for your coding agents
3. Answer agent prompts from the island
4. Music with synced lyrics
5. Today's agenda, one click to join
6. Offline voice dictation
7. Reminders and live toasts
8. Make it yours

## Age ratings (IARC questionnaire)

- Category: **Productivity / utility (not a game, not a social or communication app)**
- Violence, fear, sexuality, nudity, gambling, drugs, alcohol, tobacco, crude humour, profanity: **No** to all
- Users can interact or exchange content with other users: **No**
- Shares the user's current physical location with other users: **No**
- Digital purchases / in-app purchases: **No**
- Unrestricted internet access (an in-app web browser): **No** (links open in the user's own browser)
- Collects personal information shared with third parties: **No**

Expected result: everyone / 3+.

## Notes for certification (max 2,000)

```
Dynamic Notch Island is a desktop utility with no sign-in. After installing (silent: /S), it starts and shows a small pill at the top centre of the primary screen; there is no main window.

How to test:
1. Hover the pill at the top of the screen: it opens into a dashboard (Home, Music, Calendar, Timer, Notes, Reminders, Clipboard and more). Move the pointer away and it closes.
2. Right-click the pill, or right-click the tray icon (notification area), and choose Settings… to open the settings window.
3. Tray menu also has Take Screenshot, Start / Stop Dictation and Custom Drop (opens the Shelf, where files can be dropped).
4. Dictation: the first use asks to download an offline speech model (Settings → Dictation) or enter a cloud API key; the microphone is used only while dictating.

The coding agent features need a coding agent CLI (Claude Code, Codex, Gemini CLI, Cursor or Copilot CLI) installed; the rest of the app works without them.

The app checks GitHub for updates and offers them in a toast; it installs only when the user clicks.
Privacy policy: https://shafat21.github.io/DynamicNotch/privacy.html
```
