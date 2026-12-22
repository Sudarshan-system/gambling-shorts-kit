# `@Betrocity` Video Editing Templates

Date: 2026-12-22
Strict **`9:16` vertical Shorts (`1080×1920`) ONLY** — built around [roobet_campaign.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/roobet_campaign.md), [growth_playbook.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/growth_playbook.md), and [design.md](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/brand/design.md).

---

## Tier 1 — Highest Performing Templates for Daily Posts (`Use 80% of the time`)

### 1. `9:16` Card-Table Action Zoom *(Best for Blackjack / Baccarat / Live Dealer)*
- **Structure (`7–25s`):**
  1. `0–3s` **Hook (`Impact` `#FFFFFF` + `#F7C830`):** Stake or mistake (`"DEALER EXPOSED CARD $120K!!"`, `"HIT ON HARD 17?!"`).
  2. **Facecam Band (`y=124..822`):** `STREAMER: <Name>` pill top-left + 1-line `#F7C830` karaoke captions above hairline.
  3. **Roobet Divider (`y=822..980`):** Large centered yellow `ROOBET` logo (`roobet-logo-clean.png`).
  4. **Table Viewport (`y=980..1834`):** Centered card table with **automatic ease-in → hold → ease-out zoom (`1.35x–1.50x`)** via `Get-CardTableZoomFilter` in [video_effects.ps1](file:///C:/Users/SUDARSHAN/OneDrive/box/Editing%20Project/.agents/scripts/video_effects.ps1) whenever the dealer picks, flips, or arranges cards on the table — then zooms back out for the full-table cashout reaction.
  5. **Bottom Safe Bar:** `FINAL WIN: $X | PLAY ON @ROOBET`.

### 2. `9:16` Full-Frame IRL / Comedy Cut *(Best for Mandatory 50/50 IRL Balance)*
- **Structure (`7–18s`):**
  - Full-frame `1080×1920` IRL/studio/Roobet House clip (e.g. `Rydurz and Roo House`, `Xposed Studios`, IG IRL clips).
  - Top bold hook + `STREAMER: <Name>` badge + fast `Arial Black` punchline captions in safe zone (`~65%` height or clear of bottom 30% bar) + clearly visible yellow Roobet logo pill.
  - Tight cuts every `1.5–2.5s` cutting all pauses; light comedy bed only if raw audio is quiet.

### 3. `9:16` Stacked Max-Win Showcase *(Best for High-Multiplier Slots & Crash)*
- **Structure (`12–25s`):**
  - Same crisp `#0B0B0E` stacked layout: Top `$BET TO $WIN` hook → Facecam + `STREAMER: <Name>` + karaoke reactions → Big yellow `ROOBET` divider → Tightly cropped slot/crash grid showing spin/bet/payout UI clearly → Subtle `1.05x–1.10x` hit punch or clean win bar.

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
- Modeled after top viral Adin / Kai / Xposed short-form clippers (`2026-12-22` benchmark):
  1. **Tight Setup + Card/Slot Reveal (`0–40%`):** Open cleanly with celebrity/big-bet hook (`2–4s`), cut dead breaths out (`silencedetect`), push smoothly into the winning card/spin using `Get-CardTableZoomFilter` so the payout banner (`CA$ 1,208,000.00`) lands clearly.
  2. **Hero Takeover Switch:** Right after the win banner fades, switch to a reaction-first `9:16` stacked close-up — top `~684 px` expanded facecam with **3 escalating step punch-ins (`+12% → +18% → +25%`)**, bottom `~700 px` close-up on co-host/celebrity reaction (removing dead countdown/bet chips), plus a crisp green payout pill (`+ CA$ ... WON`).
  3. **Human Polish Layer:**
     - **Impact SFX (`-16 dB` under voice):** Airy whooshes on transitions + sub-bass impact drops (`82Hz → 32Hz`) locked to the win pop and final peak scream.
     - **2-Frame Impact Flash & Shake:** Micro white brightness pulse (`0.06s`) + damped `±10px` shake (`sin/exp`) on the loudest exclamation (`BANG!!`).
     - **Bounce Captions:** Short `1–4` word Hormozi-style pop lines with `\fscx118\fscy118 → 100` micro-bounce and yellow/green highlight words.
