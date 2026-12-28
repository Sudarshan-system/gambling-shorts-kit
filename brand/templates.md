# `@Betrocity` Video Editing Templates

Date: 2026-12-22
**Both `16:9` horizontal and `9:16` vertical supported** (updated 2026-12-24) — built around [roobet_campaign.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/roobet_campaign.md), [growth_playbook.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/growth_playbook.md), and [design.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/design.md).

---

## Tier 1 — Highest Performing Templates for Daily Posts (`Use 80% of the time`)

### 1. `9:16` Full-Bleed Card-Table Action Zoom *(Best for Blackjack / Baccarat / Live Dealer)*
- **Structure (`7–25s`, edge-to-edge `@GambleGlimpseX` style):**
  1. **Full-Bleed Facecam (`y=0..768`, top `40–42%`):** Edge-to-edge facecam + **centered white ALL-CAPS hook pill on solid black rounded rectangle** placed up or down according to the clip (clear of face & logo, see `brand/assets/hook-box-reference.png` — never tucked in the far top-left corner) + big, clearly visible centered yellow `ROOBET` logo (`~420–500px` wide, `~40–45%` of frame width, w/ soft shadow, centered at the seam) + 1-line `#FFFFFF`/`#F7C830`/`#EF4444` bounce captions right beneath (`y≈815..895`).
  2. **Full-Bleed Table Viewport (`y=768..1920`, bottom `60%`):** Meets the facecam directly at the seam (zero black divider bar), tightly cropped around the card table with **automatic ease-in → hold → ease-out zoom (`1.35x–1.50x`)** via `Get-CardTableZoomFilter` in [video_effects.ps1](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/.agents/scripts/video_effects.ps1) whenever the dealer picks, flips, or arranges cards — then smoothly zooms out for the full-table cashout reaction, with an optional compact floating green payout badge (`+CA$X WON`) on the hit.

### 2. `9:16` Full-Frame IRL / Comedy Cut *(Best for Mandatory 50/50 IRL Balance)*
- **Structure (`7–18s`):**
  - Full-frame `1080×1920` IRL/studio/Roobet House clip (e.g. `Rydurz and Roo House`, `Xposed Studios`, IG IRL clips).
  - Centered white ALL-CAPS hook pill on solid black rounded rectangle (placed up or down per clip, clear of face & logo, see `brand/assets/hook-box-reference.png`) + fast `Montserrat ExtraBold` punchline captions in safe zone (`~65%` height or clear of bottom 30% bar) + big, clearly visible yellow Roobet logo, centered.
  - Tight cuts every `1.5–2.5s` cutting all pauses; light comedy bed only if raw audio is quiet.

### 3. `9:16` Full-Bleed Max-Win Showcase *(Best for High-Multiplier Slots & Crash)*
- **Structure (`12–25s`, edge-to-edge `@GambleGlimpseX` / `@RoobetUpdates` style):**
  - Top `~40–42%` (`y=0..806`) full-bleed facecam (with **centered white ALL-CAPS hook pill on solid black rounded rectangle** placed up or down according to the clip, big centered yellow `ROOBET` logo `~420–500px` wide at the seam, and 1-line bounce captions right below it) meeting bottom `~58–60%` (`y=806..1920`) tightly-cropped full-bleed slot/crash grid directly at the seam (showing reels/multipliers/payout clearly with zero giant black bars) + subtle `1.06x` hit punch & compact green payout pop on the win.

---

## Tier 2 — Algorithm & Engagement Boosters (`2–4x/week`)

### 4. `9:16` "What's The Play?" Debate Loop *(X Reply Driver)*
- **Structure (`7–18s`):**
  - Opens mid-hand right on a crazy decision (`"WOULD YOU DOUBLE $120K HERE?!"` / `"WHY DID HE STAND?!"`), holds `0.8s` with card zoom on the hand, cuts rapidly to the bust or cashout, and trims cleanly back toward the opening line for loop/replay.
  - Pair with an X question caption (`@Roobet`) to pull replies into the thread.

### 5. `9:16` Rapid Trio / Mini-Compilation *(Follow-Builder)*
- **Structure (`15–25s`):**
  - 3 back-to-back `5–7s` escalating `9:16` moments (`#1` → `#2` → `#3` gold counter pill + `STREAMER:` update per cut) — great for rapid fails, near-misses, or quick blackjack steals with zero dead frames.

### 6. Reaction Hero Takeover (`70%+ Pure Reaction` — Human Clipper Upgrade)
- Modeled after top viral Adin / Kai / Xposed / `@GambleGlimpseX` short-form clippers (`2026-12-23` spec):
  1. **Tight Setup + Card/Slot Reveal (`0–40%`):** Open cleanly with full-bleed `40/60` facecam-over-game stack, cut dead breaths out (`silencedetect`), push smoothly into the winning card/spin using `Get-CardTableZoomFilter` so the payout banner lands clearly, with a big, clearly visible centered Roobet logo (`~420–500px` wide) & 1-line bounce caption near the seam.
  2. **Hero Takeover Switch:** Right after the win banner pops, expand the facecam (`~48–52%` height, `y=0..960`) with **3 escalating step punch-ins (`+12% → +18% → +25%`)**, meeting a tight close-up of the payout/co-host reaction (`y=960..1920`, zero dead black bars!) plus a crisp floating green payout pill (`+ CA$ ... WON`).
  3. **Human Polish Layer:**
     - **Impact SFX (`-16 dB` under voice):** Airy whooshes on transitions + sub-bass impact drops (`82Hz → 32Hz`) locked to the win pop and final peak scream.
     - **2-Frame Impact Flash & Shake:** Micro white brightness pulse (`0.06s`) + damped `±10px` shake (`sin/exp`) on the loudest exclamation (`BANG!!`).
     - **Bounce Captions:** Short `1–4` word Hormozi-style pop lines with `\fscx118\fscy118 → 100` micro-bounce and yellow/green highlight words.

---

## 16:9 Horizontal Templates (Supported — Updated 2026-12-24)
- **When to use:** the original `16:9` source already shows the facecam, the game, and the Roobet logo cleanly — keep it horizontal, no need to chop the facecam and the game.
- **Structure (`11–25s`, `1920×1080`):** full-frame horizontal clip, bold 1-line subtitles in a safe spot that never covers the face, the game result, or the Roobet logo; visible streamer name; crop/cover unreadable bottom promo or legal text; hook in the first `1.5–2s`; cut dead air; end right on the peak reaction or win.
- **Testing:** alternate 16:9 and 9:16 posts, compare **video views**, and double down on the format that wins.
- **9:16 logo reminder:** on every `9:16` template above, the original yellow Roobet logo must be **big, clearly visible, and centered in the middle** (`~420–500px` wide), replacing the old compact `~260–300px` size.
