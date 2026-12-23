# Project Instructions

- Always read `brand/about_me/` before strategy, scripts or thumbnails.
- Brand: read `brand/design.md` before any visual, thumbnail or edit.
- X Growth: follow `.agents/skills/x-algorithm-growth/SKILL.md` (`xai-org/x-algorithm` rules: `>10s` video duration, `>=2h` post spacing, zero links/copypasta in tweets/replies, human-made visuals & captions).
- Also read `brand/roobet_campaign.md`, `brand/growth_playbook.md`, `brand/daily_schedule.md`, `brand/templates.md`, `brand/sources/kick_streamers.md`, and `brand/assets/` before planning, clipping, or writing X captions for `@Betrocity`.
- Always display the creator/streamer name clearly inside every rendered video (per `brand/design.md`), as well as naming them in the X caption. Output **strictly `9:16` (`1080×1920`) vertical Shorts only** (never `16:9` horizontal), and on card-game videos use `.agents/scripts/video_effects.ps1` (`Get-CardTableZoomFilter`) to smoothly zoom in & out on the table whenever cards are picked/dealt/arranged.
- Cleanup after posting: whenever the creator confirms they finished posting a clip (e.g. "posted", "done posting"), record its filename/source ID in `brand/posted_log.md`, delete its raw source in `Raw Video/` and finished renders in `renders/`, and clear temporary `edit*` folders in scratch (`prep/roobet-logo-clean.png` stays reusable). Always check `brand/posted_log.md` before picking new clips so we never repeat footage, and protect any fresh clip newer than 24 hours during scheduled cleanups.
- GitHub progress sync: whenever we finish clip edits, cleanup runs, or brand/schedule/script improvements, commit and push workspace changes to `origin/main` via `.agents/scripts/sync_github.ps1` (keeping video binaries, scratch, `share/`, and `history/` ignored).
