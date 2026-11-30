# MLB Player Injury Recovery Analysis

**Question:** How do MLB players' Statcast metrics change before and after an injury, and does getting velocity back mean a player is fully back?

**Status:** In progress. Pitcher case studies for Gerrit Cole and Tarik Skubal are complete. Next: Bryce Miller, Matt Brash, Aaron Ashby, and Garrett Crochet, then hitters.

## Data

Pitch-level data from [Baseball Savant](https://baseballsavant.mlb.com/) Statcast Search, downloaded as CSV (about 10,000–14,000 pitches per pitcher). Raw CSVs are not included in this repo.

Data: Baseball Savant / MLB Statcast. This project is non-commercial.

## Method

For each pitcher, I:

1. Filtered to four-seam fastballs (`pitch_type == "FF"`) so seasons compare the same pitch.
2. Grouped by season (and by start) to get average velocity, spin rate, and arm angle.
3. Built pitch mix (share of each pitch type per season).
4. Calculated whiff rate across all pitches: whiffs (swinging strikes) ÷ swings (fouls, balls in play, swinging strikes, foul tips). Bunts are excluded.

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

### Cole vs. Skubal

Both had elbow injuries, with opposite outcomes. Cole got his velocity back but kept losing spin and swing-and-misses; Skubal improved on nearly every measure. **Velocity alone is not a reliable sign that a pitcher is fully recovered.**

## Limitations

- **Partial seasons:** Cole's 2024 and 2026 and Skubal's 2022, 2023, and 2026 have fewer pitches. Cole has no 2025 data (Tommy John surgery).
- **Missing labels:** 42 of Cole's pitches and 32 of Skubal's have no pitch type, mostly from one-game tracking gaps (Cole: June 16, 2026; Skubal: August 18, 2024) plus a few automatic balls/strikes from pitch clock violations. These are under 0.5% of pitches and are left out of pitch mix.
- **Small samples:** pitch types thrown only a handful of times in a season (for example Skubal's cutter, knuckle curve, and splitter) are excluded from pitch mix and not compared.
- **Age is a confounder.** Cole was in his early-to-mid 30s and Skubal in his mid-to-late 20s, so some differences may reflect age, not injury.
- **This shows what changed, not why.**

## Repo structure

```
gerrit-cole-analysis/     notebook + charts
tarik-skubal-analysis/    notebook + charts
```

## Tools

Python (pandas, matplotlib), Jupyter Notebook, Git, Baseball Savant Statcast Search
