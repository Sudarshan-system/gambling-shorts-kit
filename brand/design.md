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
- **First `0–3 Seconds` Engagement Priority (Updated `2026-12-25`):** The opening `0–3s` is the single highest-impact part of every clip (prevents instant scroll-past `NotDwelled` and drives muted-autoplay retention + replies):
  - Cut straight into peak live stakes, conflict, or reaction — **zero** static buildup, slow pre-spins, or dead pauses (`<= 0.08s` breath max).
  - Trigger **live stakes context (`$500 -> $6,794.77` / multiplier) AND the first caption line right at `t = 0.00s`** (zero blank frames at Frame 1) so muted mobile viewers immediately understand the stakes before tapping sound.
  - Pair visual tension (`human reaction + stakes UI`) with fast `1.0–1.5s` beat changes while still **never spoiling the outcome** (open-loop curiosity).
- **Cover / Frame 1:** Full-bleed streamer facecam + full-bleed gameplay from Frame 1 (let the X tweet caption + subtle top stakes eyebrow carry the open loop instead of giant black letterbox bars; optional brief compact floating pop on the hit moment only).
- **Captions:** **ON** · **1-line (1–4 words per beat)** · **word-by-word `#F7C830` / `#22C55E` highlight** · placed cleanly below the big centered Roobet logo near the seam (`y ≈ 760..845` on `1080×1920`, so neither face, logo, gameplay, nor bottom X controls are covered).

## Sound & Pace
- **Music:** `false` by default on gameplay clips (keep streamer + slot audio clean; optional low-volume hype/comedy bed only on silent IRL/meme cuts).
- **Planned SFX:** `whoosh`, `pop`, `ding`, `hit`, `error` — voice/reaction always on top, one SFX at a time (0.35 s+ gap). *Currently empty (`sfx: []` in `design.json`) until royalty-free/owned files are placed in `sfx/`.*
- **Pace:** Visual change, cut, punch-zoom, or meme beat every **1.5–2.5 s** (`max_hold: 3.0` s).

## Formats (~50/50 Balance on X — 16:9 Horizontal + 9:16 Vertical, Both Supported)
- **9:16 Full-Bleed Stacked Gameplay (`1080×1920`, Primary — `@GambleGlimpseX` / `@RoobetUpdates` Style):** Top `~40%` (`y=0..768`) full-bleed facecam meeting bottom `~60%` (`y=768..1920`) full-bleed gameplay directly at the seam (zero giant top/middle/bottom black bars), with a **big, clearly visible original yellow Roobet logo (`~420–500px` wide, `~40–45%` of the `1080px` frame width, subtle drop shadow)** centered in the middle at the seam between facecam and game (like Instagram) and 1-line captions right beneath it (`Get-CardTableZoomFilter` on card games).
- **9:16 IRL / Comedy (`1080×1920`, Primary):** Full-frame IRL/meme Shorts cut with compact `STREAMER:` tag, clean safe-zone captions (`~65%` height, clear of bottom 30% X player bar), and a big, clearly visible yellow Roobet logo badge, centered (~50% of daily posts).
- **16:9 Horizontal (`1920×1080`, Supported — Updated 2026-12-24):** Keep the original horizontal clip as-is when it already shows the facecam, the game, and the Roobet logo cleanly (no need to chop the facecam and the game). No added black bars; add subtitles/text and pacing edits as usual.
- **Format Testing (Updated 2026-12-24, approved by Destroyer):** Both **16:9 horizontal** and **9:16 vertical** are supported. Test both formats on X and double down on whichever earns more **video views**. (This replaces the earlier 9:16-only lock.)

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
- **2026-12-23 (Full-Bleed Big-Channel Stack & Compact Floating Logo — Supersedes Black Divider Bars):** Based on `@GambleGlimpseX` and `@RoobetUpdates` reference posts, never shrink gameplay/facecam inside giant top/middle/bottom black bars or give the Roobet logo a huge empty divider band. Fill `100%` of `1080×1920` edge-to-edge: top `~38–40%` (`y=0..748`) full-bleed facecam meeting bottom `~60–62%` (`y=748..1920`) tightly-cropped full-bleed gameplay directly at the seam (or `~45%/55%` on Reaction Hero Takeover). Float `roobet-logo-clean.png` compactly (`~260–300px` wide with soft shadow) over the lower facecam just above/on the seam (`y ≈ 585..665`), with 1-line bounce captions right underneath above the seam (`y ≈ 675..735`), and keep big multi-word hooks in the X tweet caption instead of black header bars.
- **2026-12-23 (100% Human-Made Feel — Low-View Fix):** Avoid every tell of automated/templated edits: default to **100% raw stream audio** (`-14 LUFS`, no synthetic sine-wave SFX drops), replace boxy `STREAMER:` black-bar badges with a subtle semi-transparent text tag (`@Name` or `Name` with soft outline/shadow) in the top-left corner, keep facecams and slot reels at natural `1.0x` framing so faces never slip behind the floating Roobet logo and win banners never clip (use `Get-CardTableZoomFilter` only on card-table flips), and keep captions 100% matched to exact spoken words.
- **2026-12-24 (X Premium `1080p` Master Spec & Media Studio Cover Option):** Target `1080×1920` H.264 `High@L4.1`, `bt709` (`tv` range), closed GOP, `-crf 14 -maxrate 12M -bufsize 24M` (`8–12 Mbps` sweet spot matching Premium `1080p` native playback), **`AAC-LC 320 kbps 48kHz`**, and optional `< 5 MB` `1080×1920` clean cover image for X Media Studio uploads/scheduling.
- **2026-12-24 (Format & Logo Update — Approved by Destroyer):** Both `16:9` horizontal (when the source already shows facecam, game, and Roobet logo cleanly) and `9:16` vertical are supported for testing. On `9:16`, the Roobet logo is now **big, clearly visible, and centered in the middle** between facecam and game (`~420–500px` wide, `~40–45%` of frame width), matching the Roobet campaign rule. This supersedes the `2026-12-22` "Strict 9:16 Shorts Only" note and the compact `~260–300px` logo size in the `2026-12-23` note.
- **2026-12-26 (`10/10` Blackjack Style Standard — Approved by Destroyer):** Always stack **facecam on top / game on bottom** on `9:16` (with `420–450px` centered transparent `roobet-logo-clean.png` on the seam and visible top-left streamer tag), cut/speed-up mid-hand dead waits into the **`25–30s` sweet spot** (`1.15x` + clean jump cuts), add a **`3 s` stakes banner** at `t = 0.00 s` (`$80K PERFECT PAIR TO $80K SPLIT`), render **bold italic active-word captions** (`1–4` words, thick black outline, `#F7C830`/`#22C55E` accents), optionally layer a subtle **`-18` to `-22 dB` dark tension beat + sub-bass drop** synced to the bust/win reveal, and export **`1080×1920 @ 60fps`** (`~8–12 Mbps`, `bt709`, `AAC 320k`) instead of 4K.
