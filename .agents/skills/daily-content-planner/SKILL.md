---
name: daily-content-planner
description: >-
  Builds a spaced daily X posting plan for @Betrocity in IST that keeps the ~50/50 mix of IRL/funny Roobet clips vs classic game/win clips, tracks 16:9 vs 9:16 testing, respects the gradual volume ramp and the 2+ hour spacing rule, and schedules reply blocks. Use when Destroyer asks to plan today or tomorrow, asks for a posting schedule, asks what to post next, or asks about the content mix.
---

# Daily Content Planner & Mix Tracker (@Betrocity)

Always-on rules: `GEMINI.md`. Existing schedule: `brand/daily_schedule.md`. History: `brand/posted_log.md`.

## Inputs to check first
1. `brand/posted_log.md` - what was already posted (never repeat) and the last post time.
2. `renders/` and `Raw Video/` - clips ready or waiting, with file times.
3. Today's posts so far: count, type (IRL vs classic), format (9:16 vs 16:9), post times.

## Active 7-Day Sprint (Dec 24-31, 2026) - takes priority on these dates
- If the plan date is between **Thu Dec 24 and Thu Dec 31, 2026**, follow the **"ACTIVE 7-Day Sprint Schedule (Dec 24-31, 2026)"** table in `brand/daily_schedule.md` first. Use that day's clip count, mix & format, upload slots (IST), and key focus instead of the general planning rules below.
- Sprint slots can be closer than the general 2-3 h spacing (e.g., Day 5-6 say every 2-2.5 hrs). On sprint dates, follow the sprint slots.
- Day 3 (Sun Dec 27, 6:00 PM IST): compare 16:9 vs 9:16 video views and pick the winning format. Day 4 onward: 70%+ of posts in the winning format.
- Day 5-7: only go to 7-8 clips if views are rising; otherwise hold at 6 and tighten the opening 2 seconds.
- Day 7 (Thu Dec 31): run the full 7-day audit and record the winning format, best IST slots, and top hooks.
- After Dec 31, 2026, go back to the general planning rules below.

## Planning rules
- **Volume:** start at **4-6 clips/day** (50/50 IRL/funny vs classic wins), then scale gradually to **8-10/day** and up to **15/day**, only while video views hold. Campaign max is 15-20/day.
- **Spacing:** at least 2-3 hours between posts.
- **Windows (IST):** primary 9:30 PM-2:00 AM (US peak evening); secondary 6:30 PM-9:00 PM and 2:00 AM-4:30 AM.
- **Mix:** aim for ~50/50 IRL/funny vs classic wins across the day (and across the week if a day is short).
- **Format:** both 16:9 and 9:16 are supported. Mix them for testing and note which format earns more video views.
- **Replies:** add 2-3 reply blocks (early replies under @Roobet and big casino accounts), text replies only.
- Never schedule the same clip twice.

## Output format
```
Plan for <day, date> (IST)
Ready clips: <file | created IST | type | format | posted/unposted>

| # | Time (IST) | Clip | Type (IRL/classic) | Format | Why this slot |
|---|---|---|---|---|---|

Mix so far / planned: IRL <n> | Classic <n>
Format: 9:16 <n> | 16:9 <n>
Reply blocks: <times IST> on <accounts>
Warnings: <spacing, repeats, missing @Roobet, unverified facts>
```
Do not edit `brand/daily_schedule.md` or post anything unless Destroyer asks.
