# Gambling Shorts Editor (Configured Setup)

Pre-configured workspace for editing high-retention **9:16 gambling shorts** for X (Twitter) using the `ytb-edit-kit` skills and FFmpeg pipeline.

## Included
- `.agents/skills/` + `skills-lock.json` — `about-me`, `design-system`, `edit`, `script-and-audio`
- `.agents/scripts/cleanup_clips.ps1` — deletes posted / `> 24h` clips and stale temporary scratch while protecting fresh (`< 24h`) edits
- `.agents/scripts/sync_github.ps1` — safely syncs workspace improvements (`brand/`, scripts, skills, schedules, logs) to GitHub without large video binaries
- `CLAUDE.md` — instructs the assistant to read `brand/about_me/`, `brand/design.md`, campaign rules, schedule, and logs before every edit
- `brand/design.md` & `brand/design.json` — locked 9:16 stacked layout (`#0B0B0E` bg, `#FFFFFF` text, `#F7C830` accent, `#22C55E` win highlight, creator/streamer badge, centered yellow Roobet logo, `7–25s` target runtime)
- `brand/about_me/` — creator workflow, voice, audience, and tracking notes
- `brand/roobet_campaign.md` & `brand/growth_playbook.md` — Roobet X campaign compliance rules, growth routine, and caption guidelines
- `brand/daily_schedule.md` & `brand/posted_log.md` — daily posting schedule and posted-clip deduplication log
- `brand/sources/kick_streamers.md` — 162 approved Kick streamer links
- `brand/assets/` — `roobet-logo.jpg` and reference profile screenshot

## Setup on Another PC
1. Open this folder in Antigravity IDE (or Claude Code / Cursor).
2. Make sure **FFmpeg** is installed (`ffmpeg -version`).
   - For downloading clips from YouTube/Kick locally, install **Python** + **`yt-dlp`** (`pip install yt-dlp`), and drop clips into `Raw Video/`.
   - For direct Google Drive access inside Antigravity, install the **Google Drive** plugin (`gdrive`) and connect your Google account.
3. **If sharing with a friend for their own X account:** update the X handle, bio screenshot, referral link (`roobet_campaign.md`), and `brand/about_me/` files (or run `"update my context"`).
4. **If adding sound effects:** drop `.wav` or `.mp3` files (`whoosh`, `pop`, `ding`, `hit`, `error`) into `sfx/` and list them in `brand/design.json`.
