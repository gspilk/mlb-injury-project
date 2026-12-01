# MLB Player Injury Recovery Analysis

**Question:** How do MLB players' Statcast metrics change before and after an injury, and does getting velocity back mean a player is fully back?

**Status:** In progress. Pitcher case studies for Gerrit Cole, Tarik Skubal, and Bryce Miller are complete. Next: Matt Brash, Aaron Ashby, and Garrett Crochet, then hitters.

## Data

Pitch-level data from [Baseball Savant](https://baseballsavant.mlb.com/) Statcast Search, downloaded as CSV (about 8,000–14,000 pitches per pitcher). Raw CSVs are not included in this repo.

Data: Baseball Savant / MLB Statcast. This project is non-commercial.

## Method

For each pitcher, I:

1. Filtered to four-seam fastballs (`pitch_type == "FF"`) so seasons compare the same pitch.
2. Grouped by season (and by start) to get average velocity, spin rate, and arm angle.
3. Built pitch mix (share of each pitch type per season).
4. Calculated whiff rate across all pitches: whiffs (swinging strikes) ÷ swings (fouls, balls in play, swinging strikes, foul tips). Bunts are excluded.
5. Where a pitcher was hurt during a season, split that season by date or by month to see changes that a season average hides.

On the bar charts, **crimson marks the season affected by injury.**

## Findings so far

### Gerrit Cole (Tommy John surgery, missed 2025)

| Season | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|
| 2022 | 97.8 | 2428 | 40.4 | 29.9% |
| 2023 | 96.7 | 2412 | 42.5 | 23.7% |
| 2024 | 95.9 | 2362 | 42.6 | 22.8% |
| 2026 | 96.8 | 2322 | 38.5 | 19.7% |

- **Velocity came back; the rest didn't.** His fastball returned to its 2023 level in 2026, but spin, arm angle, and whiff rate were the lowest of any season.
- **His pitch mix changed.** The cutter went from 15.8% of pitches in 2024 to 0.4% in 2026, while the changeup rose to 12.9%.
- **Every pitch got faster after his return except the changeup**, which dropped about 3 mph from 2023 (89.1 → 86.0).

![Cole velocity by season](gerrit-cole-analysis/cole_velo_by_season.png)
![Cole velocity by start](gerrit-cole-analysis/cole_velo_by_start.png)
![Cole whiff rate](gerrit-cole-analysis/cole_whiffrate_by_season.png)

### Tarik Skubal (flexor tendon surgery 2022, elbow surgery 2026)

| Season | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|
| 2021 | 94.3 | 2191 | 49.9 | 23.8% |
| 2022 | 94.1 | 2159 | 49.2 | 23.4% |
| 2023 | 95.8 | 2185 | 48.6 | 28.7% |
| 2024 | 96.9 | 2226 | 49.8 | 28.4% |
| 2025 | 97.6 | 2354 | 52.3 | 30.5% |
| 2026 | 96.8 | 2332 | 51.4 | 29.5% |

- **He came back stronger after 2022.** Velocity, spin, and whiff rate all rose after his return, with the same arm slot.
- **After the 2026 surgery, everything dipped slightly** but stayed well above his pre-2022 level.
- **The changeup became his main pitch**, growing from 12.0% of pitches in 2021 to 31.4% in 2025.

![Skubal velocity by season](tarik-skubal-analysis/skubal_velo_by_season.png)
![Skubal velocity by start](tarik-skubal-analysis/skubal_velo_by_start.png)
![Skubal whiff rate](tarik-skubal-analysis/skubal_whiffrate_by_season.png)

### Bryce Miller (bone spurs in elbow 2025, oblique and lat 2026)

| Season | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|
| 2023 | 95.1 | 2591 | 48.9 | 21.7% |
| 2024 | 95.2 | 2484 | 45.8 | 22.6% |
| 2025 | 94.8 | 2509 | 47.1 | 20.8% |
| 2026 | 95.9 | 2515 | 49.2 | 21.5% |

Miller's season averages look flat, but both injuries show up clearly *within* a season:

**2025, before vs. after his IL stint (returned Aug. 19):**

| | Four-seam velocity (mph) | Pitches |
|---|---|---|
| Before IL (pitching through bone spurs) | 94.5 | 353 |
| After IL | 95.3 | 285 |

**2026, by month** (back from an oblique strain on May 13; later acknowledged a lat issue, per news reports):

| Month | Four-seam velocity (mph) | Whiff rate |
|---|---|---|
| May | 96.7 | 23.7% |
| June | 96.3 | 25.0% |
| July | 95.4 | 20.3% |
| August | 95.9 | 19.7% |
| September | 95.6 | 19.6% |

- **His velocity dropped while he pitched hurt and recovered after rest.** In 2025 he was 0.8 mph faster after the IL stint. In 2026 he came back at his fastest (96.7 in May), then lost about 1.3 mph by July.
- **His whiffs fell with his velocity and didn't come back.** Whiff rate dropped from 25.0% in June to about 20% from July on, even when his velocity partly recovered. Late-season fatigue may also play a role.
- **Nearly every pitch slowed down in 2025 and sped back up in 2026**, including his sinker, slider, and splitter, not just the fastball.
- **Spin and arm angle stayed steady** through both injuries.
- **The splitter became his #2 pitch**, going from 0.3% of pitches in 2023 to 23.4% in 2026 and replacing his changeup.

![Miller velocity by season](bryce-miller-analysis/bmiller_velo_by_season.png)
![Miller velocity by start](bryce-miller-analysis/bmiller_velo_by_start.png)
![Miller whiff rate](bryce-miller-analysis/bmiller_whiffrate_by_season.png)

### Comparing the three

All three had arm or core injuries, with different outcomes:

- **Cole** got his velocity back but kept losing spin, arm angle, and swing-and-misses.
- **Skubal** came back better on nearly every measure.
- **Miller** lost velocity *while pitching hurt*, and his whiffs did not fully recover even when his velocity did.

Two takeaways so far: **velocity alone is not a reliable sign that a pitcher is fully recovered**, and **season averages can hide an injury** that a by-start or by-month view makes obvious.

## Limitations

- **Partial seasons:** Cole's 2024 and 2026, Skubal's 2022, 2023, and 2026, and Miller's 2023 (rookie debut in May), 2025, and 2026 have fewer pitches. Cole has no 2025 data (Tommy John surgery).
- **Missing labels:** 42 of Cole's pitches, 32 of Skubal's, and 11 of Miller's have no pitch type. Cole's and Skubal's come mostly from one-game tracking gaps (Cole: June 16, 2026; Skubal: August 18, 2024); Miller's are all automatic balls/strikes from pitch clock violations. These are under 0.5% of pitches and are left out of pitch mix.
- **Small samples:** pitch types thrown only a handful of times in a season (for example Skubal's cutter, knuckle curve, and splitter, and Miller's curveball) are excluded from pitch mix and not compared. Miller's 3 pitchouts are also excluded.
- **Age is a confounder.** Cole was in his early-to-mid 30s, while Skubal and Miller were in their mid-to-late 20s, so some differences may reflect age, not injury.
- **Injury details come from news reports**, not from the data. Dates of when a player was pitching hurt (for example Miller's lat issue) are approximate.
- **This shows what changed, not why.**

## Repo structure

```
gerrit-cole-analysis/     notebook + charts
tarik-skubal-analysis/    notebook + charts
bryce-miller-analysis/    notebook + charts
```

## Tools

Python (pandas, matplotlib), Jupyter Notebook, Git