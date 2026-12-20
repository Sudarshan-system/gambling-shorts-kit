# Gambling Shorts Editor (Configured Setup)

Pre-configured workspace for editing high-retention **9:16 gambling shorts** for X (Twitter) using the `ytb-edit-kit` skills and FFmpeg pipeline.

## Included
- `.agents/skills/` + `skills-lock.json` — `about-me`, `design-system`, `edit`, `script-and-audio`
- `CLAUDE.md` — instructs the assistant to read `brand/about_me/`, `brand/design.md`, and campaign rules before every edit
- `brand/design.md` & `brand/design.json` — locked 9:16 stacked layout (`#0B0B0E` bg, `#FFFFFF` text, `#F7C830` accent, `#22C55E` win highlight, 1-line captions above middle logo, ~90% height fill, facecam highlight roll-off + CAS sharpening, `max_hold: 3.0`)
- `brand/about_me/` — creator workflow, voice, audience, and tracking notes
- `brand/roobet_campaign.md` — Roobet X campaign rules, Drive link, and bio/caption guidelines
- `brand/sources/kick_streamers.md` — 162 approved Kick streamer links
- `brand/assets/` — `roobet-logo.jpg` and reference profile screenshot

## Setup on Another PC
1. Open this folder in Antigravity IDE (or Claude Code / Cursor).
2. Make sure **FFmpeg** is installed (`ffmpeg -version`).
   - For downloading clips from YouTube/Kick locally, install **Python** + **`yt-dlp`** (`pip install yt-dlp`), and drop clips into `Raw Video/`.
   - For direct Google Drive access inside Antigravity, install the **Google Drive** plugin (`gdrive`) and connect your Google account.
3. **If sharing with a friend for their own X account:** update the X handle, bio screenshot, referral link (`roobet_campaign.md`), and `brand/about_me/` files (or run `"update my context"`).
4. **If adding sound effects:** drop `.wav` or `.mp3` files (`whoosh`, `pop`, `ding`, `hit`, `error`) into `sfx/` and list them in `brand/design.json`.
