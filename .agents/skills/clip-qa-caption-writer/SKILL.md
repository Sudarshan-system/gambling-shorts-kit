---
name: clip-qa-caption-writer
description: >-
  Reviews a @Betrocity clip before posting on X and writes 3 varied, typo-free captions that include @Roobet. Use when Destroyer asks to review, check, QA, or approve a clip, asks for captions or a hook, or asks whether a clip is ready to post. Checks that the caption's streamer, game, payout, and currency match the video, plus the hook, logo, format, and Roobet campaign rules.
---

# Clip QA & Caption Writer (@Betrocity)

Always-on rules: `GEMINI.md`. Campaign source of truth: `brand/roobet_campaign.md`. Voice: `brand/about_me/voice.md`.

## Step 1 - Collect the facts (from the video, not from memory)
Gather, and inspect the file in `renders/` or `Raw Video/` when it exists (e.g., extract frames with ffmpeg at 0 s, 1 s, 2 s, and the win moment):
- File name, and created time (IST)
- Streamer (exact spelling, e.g., **Xposed**)
- Exact game name
- Bet and **exact payout + currency** ($, C$, CA$) as shown on screen
- Format: 16:9 or 9:16 | Type: IRL/funny or classic win
- Duration in seconds

If any fact can't be verified from the video, say **"unverified"** and ask. Never guess a payout or game.

## Step 2 - Pre-post QA checklist
Mark each PASS / FAIL / UNVERIFIED:
- [ ] Caption facts (streamer, game, payout, currency) match the video exactly
- [ ] **First `0-3 s` maximizes engagement:** opens immediately on live stakes/motion/reaction (`t = 0.00 s` shows stakes + first subtitle beat immediately for muted scrollers, zero `> 0.08 s` dead air or pre-win warmup) without spoiling the ending
- [ ] The win/payoff is clearly shown; clip is cohesive
- [ ] Duration > 10 s (11-25 s ideal)
- [ ] Subtitles/on-screen text readable; streamer name visible in the video
- [ ] Yellow Roobet logo visible (9:16: big, clearly visible, centered in the middle, ~420-500px wide)
- [ ] No unreadable bottom promo clutter, no competing brand logos
- [ ] Format is valid: 16:9 horizontal (source already shows facecam, game, and Roobet logo cleanly) or 9:16 vertical (facecam top, game bottom, big centered logo)
- [ ] Comedy/memes balanced with game + reaction + win
- [ ] Clip/win not already in `brand/posted_log.md`
- [ ] Planned post time is in a window (primary 9:30 PM-2:00 AM IST) and 2-3 h after the last post

## Presentation, editing & flags check
Use `GEMINI.md` section 5 (presentation, editing, green flags, red flags). In the QA output add:
- **Presentation:** framing correct for the format, hook in first 1.5-2 s, pacing change every 1.5-2.5 s, audio/reaction clear, subtitles legible, yellow Roobet logo big, centered, and clearly visible on 9:16.
- **Editing:** dead air cut, slow parts sped up, comedy balanced, cutoff right on peak reaction/win, bottom promo/legal clutter cropped.
- **Green flags seen:** <list>
- **Red flags found:** <list, each with the exact fix>

## Step 3 - Write 3 captions
Each caption must:
- Include **@Roobet**
- Use the verified streamer, game, and stakes/currency accurately — **never spoil the final outcome/bomb/punchline** (create an open psychological curiosity loop around the unresolved decision or turning point so viewers must watch the clip to see what happens; avoid robotic `"Wait till the end"` phrasing)
- Use a **different** psychological hook angle each time: (1) unfinished stakes tension, (2) saying-vs-doing / warning ignored, (3) impulse / reaction suspense
- Be 1 short, instant-read mobile line (~75-135 characters, <1.5s skim, no em dashes), casual X-native English, ending with a snap 2-4 word choice question
- Have no links, 0-1 hashtag, no "bro..." + skull emoji, no "guaranteed/easy money", no repeated wording from recent posts

## Step 4 - Output format
```
Clip: <file> | Created: <date, time IST> | Location: <renders/ | Raw Video/ | live on X> | Status: <posted | unposted>
Facts: <streamer> | <game> | <bet> -> <payout + currency> | <format> | <IRL|classic> | <duration>s

QA: PASS / FIX NEEDED
- <failed or unverified items, each with the exact fix>

Captions:
1. ...
2. ...
3. ...

Suggested slot: <time IST> (only if it fits the spacing rule)
```
Do not post anything. Destroyer posts.
