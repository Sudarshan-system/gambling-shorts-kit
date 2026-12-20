# Design System — Betrocity (`@Betrocity`)

Date: 2026-12-18

## Personality
- **High-stakes, punchy, chaotic** — fast late-night Kick gambling energy mixed with X-native meme comedy.

## Colours
- **Background:** `#0B0B0E` (Obsidian Black) — matches `@Betrocity`'s dark banner and gives maximum pop for bright slots and the yellow Roobet logo.
- **Text:** `#FFFFFF` (Pure White, **19.65:1** contrast on `#0B0B0E`) — sharpest legibility on fast-scrolling mobile X feeds.
- **Primary Accent:** `#F7C830` (Roobet Yellow, **12.41:1** contrast on `#0B0B0E`) — matches `brand/assets/roobet-logo.jpg` directly for hooks, active caption words, and badges.
- **Secondary Accent (`accent_2`):** `#22C55E` (Cash Green, **8.63:1**) and conditional `#EF4444` (Alert Red, **5.22:1**) — allowed **only** for win/loss dollar swings, multipliers, or crashes; never random decoration.

## Typography & Text Style
- **Title Font:** `Anton` (Google Fonts) — tall condensed punch that fits big 9:16 hooks without overflowing narrow screens.
- **Caption / Body Font:** `Montserrat` (Bold/ExtraBold, Google Fonts) — clean geometric legibility for fast 1-line captions.
- **Mono Font:** `JetBrains Mono` (Google Fonts) — tabular precision for dollar swings, multipliers (`2,500x`), and `roobet.com/?ref=glimpsex`.
- **Big Text Style:** **Thick black outline** with subtle hard drop shadow so titles stay 100% readable over flashy slot gameplay and IRL footage.

## Cover Frames (Thumbnails) & Captions
- **Cover / Frame 1:** Streamer facecam visible with a **3–4 word max** `Anton` hook (`#FFFFFF` + `#F7C830`) to stop silent X autoplay.
- **Captions:** **ON** · **1-line (2–4 words per beat)** · **word-by-word `#F7C830` highlight** · placed around **~65% height** (above the bottom 30% player bar safe zone so X controls and the middle Roobet logo stay clear).

## Sound & Pace
- **Music:** `false` by default on gameplay clips (keep streamer + slot audio clean; optional low-volume hype/comedy bed only on silent IRL/meme cuts).
- **Planned SFX:** `whoosh`, `pop`, `ding`, `hit`, `error` — voice/reaction always on top, one SFX at a time (0.35 s+ gap). *Currently empty (`sfx: []` in `design.json`) until royalty-free/owned files are placed in `sfx/`.*
- **Pace:** Visual change, cut, punch-zoom, or meme beat every **1.5–2.5 s** (`max_hold: 3.0` s).

## Formats (~50/50 Balance on X)
- **9:16 Stacked Gameplay (Primary):** Facecam top, large yellow Roobet logo (`brand/assets/roobet-logo.jpg`) centered in the middle, game bottom.
- **9:16 IRL / Comedy (Primary):** Full-frame IRL/meme clip with top `Anton` hook, safe-zone captions, and visible Roobet logo/badge (~50% of daily posts).
- **16:9 Horizontal (Fallback):** Keep 16:9 only when source footage already shows facecam, game, and Roobet logo cleanly together.

## Never List
- Never use flashy preset transitions (spins, glitches, star wipes), flashing strobes, or shaky cam.
- Never cover the middle yellow Roobet logo, facecam, or bottom 30% player bar with captions or overlays.
- Never use slow drifting zooms or generic stock-photo filler people.
- Never steal other clippers' edits, cycle identical clips, or show competing casino/crypto brands.

## Creator Notes (Updated Rules)
- **2026-12-19:** Fill the 9:16 vertical height (~90% of `1080×1920`, keeping top header ~110px and bottom trim ~60px) instead of large black bars; crop game slots tightly to strip half-cut balance/spin UI; fix overexposed monitor glare on facecams with highlight roll-off curves, subtle denoise, and CAS sharpening; encode crisp masters (`-crf 15`).
