---
name: x-algorithm-growth
description: Grow an X (Twitter) channel using verified rules from xai-org/x-algorithm (Phoenix ranker, Thunder, SimClusters, AuthorColdStart, param.rs weights, and Botmaker spam filters). Use when planning X growth strategy, deciding clip duration/spacing, writing high-reach post captions, diagnosing low views, or building a daily engagement routine.
---

# X Algorithm Growth Playbook (`xai-org/x-algorithm` Verified)

Grounded directly in X's published recommendation engine (`xai-org/x-algorithm`: `home-mixer/params/param.rs`, `author_cold_start.rs`, `xai-value-model/scoring.rs`, `candidates_util.rs`, `filters/`, and `botmaker-rules/`).

---

## 1. How X Actually Scores & Distributes Your Posts

X ranks **For You** candidates per viewer via `PhoenixScorer` + `ValueModel` (`Final Score = sum(weight_i * P(action_i))` + continuous dwell/video terms):

### Verified Production Weights (`home-mixer/params/param.rs`)
| Signal / Action | Weight | What It Means for Growth |
|---|---|---|
| `PostVideoWeight` | **+25.0** | Native uploaded video is the highest-weighted positive signal |
| `ShareViaCopyLinkWeight` | **+20.0** | Clips people copy-link into Discord/Telegram/group chats explode |
| `ReplyWeight` + `BidirectionalFollowReplyWeightBoost` | **+5.0** (+**15.0** mutual) | Replies matter 7x more than likes; mutual-follow replies hit **+20.0** |
| `QuoteWeight` | **+7.0** | Hot takes, wild moments, or "what would you do?" clips earn quotes |
| `ShareViaDmWeight` | **+5.0** | Funny/chaotic clips friends DM to each other |
| `FollowAuthorWeight` | **+4.0** | Clips that make strangers tap Follow get strong ranking lift |
| `ShareWeight` | **+2.118** | General share intent |
| `RetweetWeight` | **+1.0** | Reposts help, though far less than shares/replies/quotes |
| `FavoriteWeight` | **+0.708** | Likes alone are weak — needed mainly for cold-start conversion |
| `ContClickDwellTimeWeight` / `ClickWeight` | **+0.385** / **+0.274** | Tapping in and staying `10s+` rewards payoff over clickbait |
| `DwellWeight` / `ContDwellTimeWeight` | **+0.05** / **+0.0075** | Stopping the scroll and watching continuously |
| `NotDwelledWeight` | **-0.02** | Instant scroll-past hurts — first 2s must stop the thumb |
| `BlockAuthor` / `MuteAuthor` / `NotInterested` / `Report` | **-31.2** / **-58.8** / **-61.8** / **-234.0** | Spam, clickbait, or annoying templates trigger massive suppression |

---

## 2. Cold-Start Mechanics for Accounts Under 50K (`author_cold_start.rs`)

Small accounts get an explicit discovery window — **only if used right**:
1. **Strict Eligibility:** Original posts ONLY (`in_reply_to_tweet_id = None` and `retweeted_tweet_id = None`), author `< 50,000` followers, post age **<= 2 hours** (`7200s`), and **< 200 Home impressions**.
2. **Slot 15–16 Placement:** X tests your fresh post around **Slot 15–16** in non-followers' For You feeds (`ColdStartSlotMin = 15`, `ColdStartSlotMax = 16`).
3. **Thompson Sampling Conversion Gate:** Inside those first `< 200` Home impressions / `2 hours`, `pick_thompson` samples `Beta(0.75 + favs, 49.25 + (views - favs))` (`top_k = 2`).
   - **Rule:** If the first 50–200 strangers scroll right past without watching/liking (`NewUserMinEngagementFilter` also checks `fav / view >= 0.004`), cold-start testing stalls early and views stay flat (`< 100–300`).
4. **In-Network vs Out-of-Network (`scoring.rs`):** Out-of-network candidates take a **`0.75x` discount** (`25%` penalty), which shrinks only as you convert viewers into followers (`Thunder` serves 48h posts from followed accounts with zero OON discount).

---

## 3. Video & Posting Rules Directly From the Code

1. **Always Make Videos Strictly `> 10 Seconds` (`11–25s` Sweet Spot):**
   - `candidates_util.rs` enforces `vqv_eligible` ONLY when `min_video_duration_ms > 10_000` (for accounts `< 10,000` followers). Clips under `10.0s` forfeit VQV eligibility!
   - `Phoenix` retrieval (`2026-10-13`) and `VideoCarousel` (`dwell_time = 0.03`, `video_continuation = 0.018`) reward **completion rate** and continuous watch time — cut dead pauses so viewers finish the video.
2. **Space Posts `>= 2 Hours` Apart (`scoring.rs`):**
   - `AuthorDiversity` applies `(1 - 0.25) * 0.5^k + 0.25`: your **2nd post** in a viewer's batch drops to **`62.5%`**, **3rd** to **`43.75%`**, down to **`25%`**.
   - Spacing posts `2–3+ hours` apart clears the 2h cold-start test window (`7200s`) and prevents self-cannibalization.
3. **Only Original Posts & Quotes Reach Strangers (`OONRetweetReplyFilter`):**
   - `EnablePhoenixOonReplies` is `false`. Replies to big accounts do **NOT** show up directly in strangers' For You feeds — they exist to drive **profile clicks** and build **mutual follows** (`+15.0` `BidirectionalFollowReplyWeightBoost` + `user-cred-v2` PageRank!).
4. **Never Trip `botmaker` Spam Labels (`botmaker-rules/`):**
   - **`BBQDuplicateTextProd` / `BBQDuplicateTextRepliesProd`:** Repeated identical words/templates across tweets or replies auto-apply **`COPYPASTA_SPAM`** on low-PageRank accounts. **Never reuse the same tweet caption or `"nice win"` reply text.**
   - **`PinnedLowQualityOrBadUrl` / `bot/6754`:** Putting referral/affiliate URLs in tweets or pinned tweets can trigger **`SPAM_HIGH_RECALL`** (`7-day` penalty). Keep affiliate links in bio only; **zero links inside clip tweets**.
   - **`SelfReplyChainFilter`:** Self-replies on threads directed at an unfollowed handle get dropped for anyone who doesn't follow that handle.
   - **Never automate replies/likes/follows via browser bots (`bdsm` / `agatha`):** Account-level suspension or `DO_NOT_AMPLIFY` labels destroy cold-start reach.

---

## 4. Pre-Post Checklist (Run Before Every X Upload)

- [ ] **Native video `> 10.0s`** (`11–25s` ideal), full-bleed `9:16`, Frame 1 visual hook visible in first `1–2s` (`NotDwelledWeight` defense), zero boxy/AI template look.
- [ ] **Unique, casual human tweet copy** (never repeated wording from recent posts; **zero URLs**; no `"like & comment"` engagement bait).
- [ ] **Conversation / Share trigger:** End caption with a natural reaction, question, or shareable disbelief to invite replies (`+5.0`) / copy-link shares (`+20.0`).
- [ ] **Timing gap:** At least **`2+ hours`** since your last original post (target peak active windows for your audience).
- [ ] **First-hour human activity:** Leave `5–10` genuinely different, specific comments on niche peers (`user-cred-v2` PageRank + mutual follow growth) — **zero copy-paste templates**.

---

## 5. Diagnosing Low Views (`< 300` Impressions)

| Symptom | Likely Cause in `x-algorithm` | Fix |
|---|---|---|
| `< 100` views, `0–1` likes | Failed `AuthorColdStart` Thompson Sampling in first 2h / `< 200` Home impressions; weak Frame 1 or scroll-past (`NotDwelled`) | Stronger first `2s` hook, full-bleed visual, more relatable/shocking caption, post in peak hours |
| `100–300` views, decent likes, stops | `0` replies/copy-link shares (`+5.0`/`+20.0`) or `<= 10s` video missing `MinVideoDurationMs` (`10_000`) | Make clips `11–25s`, invite natural debate/comments in tweet text, avoid back-to-back posting |
| Suddenly flat across all posts | `botmaker` `COPYPASTA_SPAM` (repetitive captions/replies), `SPAM_HIGH_RECALL` (bad URL in tweet/pin), or `agatha` blocks/reports | Check if any link was tweeted/pinned, vary all copy 100%, engage naturally to rebuild `user-cred-v2` trust |

---

## 6. X Premium Strategy & Video Output Overrides (`Active 1-Week Sprint: Dec 24–31, 2026`)

Verified against X Premium specs and `xai-org/x-algorithm` (`BLUE_BADGE_SUBSCRIPTION_LEVELS` -> `has_blue_badge`):

1. **Weaponize the Reply Boost to Permanently Raise `user-cred-v2` PageRank:**
   - Paid tier prioritizes replies in comment threads under big accounts (`@Roobet`, `@Xposed`, `@Cabrzy`, `@Drake`).
   - Spend the 7 days dropping **`15–20` original, witty replies/day** right as big casino/Roobet posts go live so viewers actually see them, follow `@Betrocity`, and turn on mutual follow weighting (`+15.0` boost) + raise your `user-cred-v2` mass **permanently** (survives after week ends).
2. **Use the 1-Hour Edit Window (`Up to 5 Edits`):**
   - Immediately fix any caption/game mismatch or typo within 1 hour of posting rather than leaving dead cold-start friction up (`NotDwelled` defense).
3. **1080p Native Video Output & Media Studio Covers:**
   - Upload **`1080×1920` (`9:16`)**, `H.264 High@4.1`, `bt709`, closed GOP, **`8–12 Mbps` VBR** (`-crf 14 -maxrate 12M -bufsize 24M`, `< 16 GB`), **`AAC-LC 320 kbps 48kHz`**, strictly `> 10s` (`11–25s` ideal, auto-loops `< 60s`).
   - Optionally use **X Media Studio** (`pro.x.com`) to attach a crisp `1080×1920` (`< 5 MB`) custom cover frame and **schedule** spaced posts (`>= 2h` apart) into peak IST/US windows.
4. **Long-Post (`25,000` Char) Restraint & Original Content Rewards Safety:**
   - Never bloat clip tweets into essays — keep **`1–2` mobile-first lines (`~80–200` chars)** above `"Show more"`, expanding slightly (`~280–400` chars) only if a multi-hand blackjack twist needs quick setup.
   - Premium does **NOT** exempt you from `botmaker`: keep **zero URLs** in clip tweets (`SPAM_HIGH_RECALL`), **zero copypasta** (`COPYPASTA_SPAM`), and **zero engagement asks** (`"like & repost"` hurts Original Content Rewards eligibility).
5. **Creator Analytics Audit Loop:**
   - Check X Premium Analytics after every `2h` cold-start window (`7200s`) for impressions, profile visits, likes, and video engagement to double down on top performers immediately.
