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

## Formats (~50/50 Balance on X — Strict 9:16 Vertical Shorts Only)
- **9:16 Stacked Gameplay (`1080×1920`, Primary):** Facecam top, large yellow Roobet logo (`brand/assets/roobet-logo.jpg`) centered in the middle, game bottom (`Get-CardTableZoomFilter` on card games).
- **9:16 IRL / Comedy (`1080×1920`, Primary):** Full-frame IRL/meme Shorts cut with top `Anton` / `Impact` hook, safe-zone captions, `STREAMER:` tag, and visible Roobet logo/badge (~50% of daily posts).
- **Strict Format Lock:** Always convert horizontal `16:9` source clips into **`9:16` vertical Shorts (`1080×1920`)** — never output `16:9` horizontal videos.

## Never List
- Never use flashy preset transitions (spins, glitches, star wipes), flashing strobes, or shaky cam.
- Never cover the middle yellow Roobet logo, facecam, or bottom 30% player bar with captions or overlays.
- Never use slow drifting zooms or generic stock-photo filler people.
- Never steal other clippers' edits, cycle identical clips, or show competing casino/crypto brands.

## Creator Notes (Updated Rules)
- **2026-12-19:** Fill the 9:16 vertical height (~90% of `1080×1920`, keeping top header ~110px and bottom trim ~60px) instead of large black bars; crop game slots tightly to strip half-cut balance/spin UI; fix overexposed monitor glare on facecams with highlight roll-off curves, subtle denoise, and CAS sharpening; encode crisp masters (`-crf 15`).
- **2026-12-20:** For live-dealer Blackjack IRL event layouts (`KevinHartEvent1.mp4`), keep top facecam inside `1538,52` (`346×224`) to exclude the purple OBS border, keep facecam red highlights slightly tamed (`colorbalance=rh=-0.03`) instead of warming shadows during red studio flashes, and crop table above `y=852` (`890×712` at `308,140`) to keep all bet circles, dealer/guest, and cards crisp without clipped side usernames or the bottom social bar.
- **2026-12-20 (Kick HLS / HutchMF Slots):** Kick `.m3u8` clips can have VFR / dropped audio DTS packets — always normalize via `fps=60` + `aresample=async=1:first_pts=0` before cutting so A/V and captions stay locked. Never use Unicode arrows (`→`) in Windows `Impact` ASS titles (use ASCII `TO`).
- **2026-12-20 (`@Betrocity` Growth Guide Specs):** Aim for **`7–25s`** ideal X runtime (longer only for extraordinary setups) with the `"wow"` hook in the **first `2–3s`**. Display big bold white/yellow `#F7C830` dollar swings (`$12 TO $100,000`) + huge **final win amount at the end**, optional clean subtle punch-zoom on big hits (never jittery shake), and clean exit or short `"Follow for more"` end line.
- **2026-12-21 (Creator Name In Video):** Always show the **creator / streamer name visibly inside every video** (e.g., a crisp `#0B0B0E` badge `STREAMER: <Name>` in the clean corner of the facecam band at ~`MarginV=144` where it never covers the face, captions, or middle Roobet logo) so viewers always know who hit the win without impersonation.
- **2026-12-22 (Centered Table Crop):** On live-dealer Blackjack (`KevinHartEvent*`), center the game crop strictly on the card table & hosts (`890×704` at `296,138` → `1080×854` at `y=980`) instead of widening leftward for edge balance text, so the table sits centered without partial corner UI fragments.
- **2026-12-22 (Card-Table Action Zoom):** Whenever editing card-game videos (Blackjack, Baccarat, Poker, live-dealer tables), apply smooth ease-in → hold → ease-out zoom (`1.35x–1.50x` via `Get-CardTableZoomFilter` in `.agents/scripts/video_effects.ps1`, pre-upscaled `2x` `lanczos` + `cas=0.20`) centered on the cards whenever the dealer picks, flips, or arranges cards on the table, then smoothly zoom back out to `1.0x` for the full-table reaction and payout.
- **2026-12-22 (Strict 9:16 Shorts Only):** Every video rendered for `@Betrocity` must be **`9:16` vertical Shorts (`1080×1920`)** only — never render or suggest `16:9` horizontal cuts.
