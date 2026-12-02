# MLB Player Injury Recovery Analysis

**Question:** How do MLB players' Statcast metrics change before and after an injury, and does getting velocity back mean a player is fully back?

**Status:** In progress. All six pitcher case studies are complete (Gerrit Cole, Tarik Skubal, Bryce Miller, Matt Brash, Aaron Ashby, Garrett Crochet). Next: Shohei Ohtani (pitching and hitting), then hitters.

## Data

Pitch-level data from [Baseball Savant](https://baseballsavant.mlb.com/) Statcast Search, downloaded as CSV (about 3,000–14,000 pitches per pitcher). Raw CSVs are not included in this repo.

Data: Baseball Savant / MLB Statcast. This project is non-commercial.

## Method

For each pitcher, I:

1. Filtered to four-seam fastballs (`pitch_type == "FF"`) so seasons compare the same pitch. For pitchers whose main pitch is not the four-seamer, I used that pitch instead or as well (Brash's slider, Ashby's sinker, Crochet's sinker and cutter).
2. Grouped by season (and by start) to get average velocity, spin rate, and arm angle.
3. Built pitch mix (share of each pitch type per season).
4. Calculated whiff rate across all pitches: whiffs (swinging strikes) ÷ swings (fouls, balls in play, swinging strikes, foul tips). Bunts are excluded.
5. Where a pitcher was hurt during a season, split that season by date or by month to see changes that a season average hides.
6. For pitchers who changed roles, labeled each game as a start (50+ pitches) or relief outing and compared relief to relief, since relievers usually throw harder in short outings. These labels track long vs. short outings, not official starts, and closely match Baseball Reference's start counts.
7. When a season only covers part of the year (Crochet's 2026 was April only), compared the same month across seasons, since many pitchers throw slower early in the year.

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

### Matt Brash (Tommy John surgery 2024, lat injuries 2026)

Brash is a reliever whose main pitch is his slider (about half of all pitches), so his analysis covers the slider as well as the four-seamer.

| Season | Slider velocity (mph) | Slider spin (rpm) | Slider whiff rate | Overall whiff rate | Arm angle (°) |
|---|---|---|---|---|---|
| 2022 | 86.8 | 2883 | 40.1% | 29.6% | 29.9 |
| 2023 | 88.8 | 2825 | 46.0% | 35.3% | 31.4 |
| 2025 | 86.0 | 2951 | 34.1% | 29.5% | 29.9 |
| 2026 | 86.8 | 2922 | 37.1% | 30.1% | 30.4 |

- **He rebuilt his arsenal after surgery.** His four-seamer went from 33.7% of pitches in 2023 to 5.0% in 2025, replaced by a sinker (3.0% → 21.8%) and a new changeup (0.1% → 11.9%), while the slider rose to about 60%.
- **His slider got slower but spun more.** Velocity fell from 88.8 to 86.0 mph while spin rose from 2825 to 2951 rpm, yet its whiff rate dropped from an elite 46.0% to 34.1%. More spin did not make up for the lost velocity.
- **His slider slowed through the second half of 2023**, before the elbow injury that led to Tommy John surgery, similar to Cole's late-2023 velocity slide.
- **His four-seam velocity faded through his 2025 return season**, from about 97 to 94 mph.
- **His arm angle stayed at about 30°** through surgery. It is a much lower, closer-to-sidearm slot than the other pitchers.
- **2026 is a very small sample.** Lat injuries limited him to about six weeks (263 pitches, 62 slider swings). His 0.54 ERA that season (via Baseball Reference) came over too few innings to read much into.
- **Role note:** his first few appearances in April 2022 were starts, and they show up as clearly slower velocity on the by-start charts.

![Brash pitch mix](matt-brash-analysis/mbrash_pitch_mix.png)
![Brash four-seam velocity by start](matt-brash-analysis/mbrash_velo_by_start.png)
![Brash slider whiff rate](matt-brash-analysis/mbrash_sliderswhiffrate_by_season.png)

### Aaron Ashby (forearm and shoulder IL stints 2022, shoulder surgery 2023; starter → reliever)

Ashby is a lefty whose main pitch is his sinker (he rarely throws a four-seamer), so his analysis uses the sinker. He went from mostly starting in 2022 (19 starts) to full-time relief by 2026 (75 games), so I compared his relief outings across seasons.

| Season | Role (outings: relief / 50+ pitches) | Sinker velocity, all (mph) | Sinker velocity, relief only (mph) | Arm angle (°) | Whiff rate, all | Whiff rate, relief only |
|---|---|---|---|---|---|---|
| 2021 | 10 / 3 | 96.5 | 96.7 | 49.2 | 29.5% | 32.2% |
| 2022 | 7 / 20 | 95.7 | 95.6 | 47.0 | 28.1% | 24.8% |
| 2024 | 12 / 2 | 96.2 | 97.2 | 48.1 | 25.5% | 27.9% |
| 2025 | 41 / 2 | 97.5 | 97.4 | 50.1 | 24.8% | 23.7% |
| 2026 | 75 / 0 | 97.7 | 97.7 | 54.4 | 30.1% | 30.1% |

- **He threw about 2 mph harder after surgery, even comparing relief to relief** (95.6 in 2022 vs. 97.7 in 2026), so the gain is not only from moving to the bullpen. Every pitch got faster, including his changeup (+2.8 mph) and curveball (+4.0 mph).
- **2022 looks like a season pitched hurt.** He had IL stints for left forearm (June) and left shoulder (August) inflammation, per news reports. That year he threw no harder in relief than as a starter, his velocity fell through the season in both roles, and his relief whiff rate dropped from 32.2% to 24.8%.
- **His arm slot rose steadily after surgery**, from 47.0° in 2022 to 54.4° in 2026, with a higher, more central release point: the biggest arm angle change of any pitcher here, and the opposite direction from Cole.
- **He rebuilt around the sinker.** It went from about a third of his pitches to about half, his curveball replaced his slider as his main breaking ball, and his changeup was cut roughly in half. Relievers often simplify their arsenal, so some of this reflects the role change, not only the injury.
- **Whiffs did not follow velocity.** He threw harder in 2024–25 but missed fewer bats, likely because sinkers are built for weak contact rather than whiffs. His whiff rate rebounded to 30.1% in 2026, the same year his arm angle peaked.

![Ashby sinker velocity by season](aaron-ashby-analysis/ashby_sinker_velo_by_season.png)
![Ashby sinker velocity by date, start vs. relief](aaron-ashby-analysis/ashby_sinker_velo_by_start.png)
![Ashby relief whiff rate](aaron-ashby-analysis/ashby_whiffrate_relief_by_season.png)

### Garrett Crochet (Tommy John surgery 2022, shoulder inflammation and lat strain 2026; reliever → starter)

Crochet pitched in relief through 2023, then moved to the rotation in 2024 and became an ace (2025 AL Cy Young runner-up). In 2026 he made six starts before going on the IL in late April with left shoulder inflammation, followed by a lat strain, and missed the rest of the season.

| Season | Role (outings: relief / 50+ pitches) | Pitches | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|---|---|
| 2020 | 5 / 0 | 85 | 100.1 | 2481 | 39.2 | 33.3% |
| 2021 | 54 / 0 | 921 | 96.7 | 2332 | 56.8 | 27.5% |
| 2023 | 13 / 0 | 292 | 96.2 | 2364 | 43.2 | 22.0% |
| 2024 | 2 / 30 | 2,395 | 97.2 | 2500 | 35.7 | 30.7% |
| 2025 | 0 / 32 | 3,151 | 96.4 | 2459 | 33.3 | 26.8% |
| 2026 | 0 / 6 | 518 | 95.8 | 2384 | 32.1 | 23.0% |

**April only** (2026 covers only April, so I compared the same month across seasons):

| April | Four-seam velocity (mph) | Sinker velocity (mph) | Whiff rate |
|---|---|---|---|
| 2024 | 96.4 | — | 28.9% |
| 2025 | 95.8 | 95.5 | 25.3% |
| 2026 | 95.6 | 95.1 | 23.3% |

- **He threw harder and missed more bats as a starter at first**, the opposite of what usually happens when a reliever moves to the rotation. In 2024 his four-seamer climbed through the summer to about 98.5 mph, and his whiff rate (30.7%) beat his relief seasons.
- **The 2026 "velocity decline" is mostly a timing effect.** His season averages look like career lows, but he has always thrown slower in April. April to April, his four-seamer was only 0.2 mph slower in 2026 than in 2025 and his sinker 0.3 mph slower. The sinker's apparent 2024–26 drop (97.9 → 95.2) is also inflated because he only added it in mid-2024, at his velocity peak.
- **His whiffs did fall before the injury.** April to April, his whiff rate dropped from 28.9% (2024) to 25.3% (2025) to 23.3% (2026). As with Cole, velocity alone did not show the problem. His last two starts before the IL were also among his slowest, though two games is too small a sample to conclude anything.
- **He expanded his arsenal as a starter.** As a reliever he was mostly four-seamer plus sweeper. As a starter he added a cutter (about 28% of pitches in 2024) and a sinker (2.2% → 22.4% by 2026), and his four-seamer fell from about 64% to about 34%. This is the reverse of Ashby, who simplified when he moved to the bullpen.
- **His arm angle dropped about 25°**, from 56.8° in 2021 to 32.1° in 2026: first after Tommy John, then again as a starter, with a release point farther to the side and lower. Each season sits at a fairly steady but different level, and as a starter it also moved within seasons. Arm angle for 2020–21 comes from Hawk-Eye's first seasons and should be read with some caution.
- **Workload:** he went from 292 pitches in 2023 to 3,151 in 2025, more than ten times his post-surgery relief workload, before the 2026 shoulder injury. The data cannot show whether the workload caused it.

![Crochet four-seam velocity by date, start vs. relief](garrett-crochet-analysis/crochet_ff_velo_by_start.png)
![Crochet arm angle by date, start vs. relief](garrett-crochet-analysis/crochet_armangle_by_start.png)
![Crochet pitch mix](garrett-crochet-analysis/crochet_pitch_mix.png)

### Comparing the pitchers

All six had arm, shoulder, or core injuries, with different outcomes:

- **Cole** got his velocity back but kept losing spin, arm angle, and swing-and-misses.
- **Skubal** came back better on nearly every measure.
- **Miller** lost velocity *while pitching hurt*, and his whiffs did not fully recover even when his velocity did.
- **Brash** lost velocity on both main pitches and rebuilt his arsenal; his slider spun more but missed far fewer bats.
- **Ashby** came back throwing harder, even in the same role, with a higher arm slot; his 2022 numbers suggest he was pitching hurt before surgery.
- **Crochet** thrived after moving from relief to the rotation; before his 2026 shoulder injury his velocity held steady once compared month to month, but his whiff rate fell.

Takeaways so far: **no single number (velocity or spin) is a reliable sign that a pitcher is fully recovered**, and **season averages can hide an injury** that a by-start or by-month view makes obvious. Cole and Brash also both showed velocity declining during the season before their elbow injuries, and Ashby's fell during 2022 before his shoulder surgery. **Context matters too:** comparing starts with relief appearances, or April with a full season, can make a pitcher look healthier or weaker than he is. Ashby and Crochet also show opposite role changes: the reliever simplified his arsenal, the new starter expanded his.

## Limitations

- **Partial seasons:** Cole's 2024 and 2026, Skubal's 2022, 2023, and 2026, and Miller's 2023 (rookie debut in May), 2025, and 2026 have fewer pitches. Cole has no 2025 data and Brash has no 2024 data (Tommy John surgery); Ashby has no 2023 data (shoulder surgery); Crochet has no 2022 data (Tommy John surgery). Crochet's 2020 (85 pitches) and 2023 (292) are small, and his 2026 covers April only. Brash's 2026 is especially small.
- **Missing labels:** 42 of Cole's pitches, 32 of Skubal's, 11 of Miller's, 13 of Brash's, 4 of Ashby's, and 6 of Crochet's have no pitch type. Cole's and Skubal's come mostly from one-game tracking gaps (Cole: June 16, 2026; Skubal: August 18, 2024); Miller's, Brash's, and Ashby's are all automatic balls/strikes from pitch clock violations; Crochet's have not been traced. All are under 0.5% of pitches and are left out of pitch mix.
- **Small samples:** pitch types thrown only a handful of times in a season (for example Skubal's cutter, knuckle curve, and splitter, and Miller's curveball) are excluded from pitch mix and not compared. After surgery Brash threw only 41 (2025) and 16 (2026) four-seamers, so his four-seam velocity and spin for those years are unreliable; his slider numbers are the ones to trust. Ashby's relief samples in 2021, 2022, and 2024 are small (94–142 sinkers, 105–152 swings). Crochet's 35 sliders (all 2020–23, likely early versions of his sweeper), 5 splitters, and 1 unclassified pitch are excluded from his pitch mix. Miller's 3 pitchouts are also excluded.
- **Age is a confounder.** Cole was in his early-to-mid 30s, while Skubal, Miller, Brash, Ashby, and Crochet were in their mid-to-late 20s, so some differences may reflect age, not injury.
- **Injury details come from news reports**, not from the data. Dates of when a player was pitching hurt (for example Miller's lat issue) are approximate.
- **This shows what changed, not why.**

## Repo structure

```
gerrit-cole-analysis/     notebook + charts
tarik-skubal-analysis/    notebook + charts
bryce-miller-analysis/    notebook + charts
matt-brash-analysis/      notebook + charts
aaron-ashby-analysis/     notebook + charts
garrett-crochet-analysis/ notebook + charts
```

## Tools

Python (pandas, matplotlib), Jupyter Notebook, Git