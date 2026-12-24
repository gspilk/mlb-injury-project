# MLB Player Injury Recovery Analysis

**Question:** How do MLB players' Statcast metrics change before and after an injury, and does getting velocity back mean a player is fully back?

**Status:** In progress. Cross-player rankings and comparisons are in [COMPARISONS.md](COMPARISONS.md). Fourteen pitcher case studies are complete (Gerrit Cole, Tarik Skubal, Bryce Miller, Matt Brash, Aaron Ashby, Garrett Crochet, Shohei Ohtani's pitching, Jacob deGrom, Sandy Alcántara, Daniel Hudson, Chris Sale, Walker Buehler, Spencer Strider, and Edwin Díaz), plus thirteen hitters, Shohei Ohtani, Ronald Acuña Jr., Mike Trout, Yordan Alvarez, Bryce Harper, Cal Raleigh, Aaron Judge, Giancarlo Stanton, Cody Bellinger, Trevor Story, Josh Naylor, Carlos Correa, and Luis Robert Jr. All 26 players' pitch data and injured-list history are also loaded into a SQLite database ([below](#sql-database)). Next: more players and more SQL queries.

## Data

Pitch-level data from [Baseball Savant](https://baseballsavant.mlb.com/) Statcast Search, downloaded as CSV (about 3,000–35,600 pitches per pitcher, with deGrom's covering 2014–2026, Hudson's 2009–2024, Sale's 2010–2026, Buehler's 2017–2026, Strider's 2021–2026, and Díaz's 2016–2026; about 9,500–33,900 pitches per hitter; Trout's and Harper's cover their full careers, from 2011 and 2012, Judge's from 2016, Stanton's from 2010, Bellinger's from 2017, Story's from 2016, Naylor's from 2019, Correa's from 2015, and Robert's from 2020). Sprint speed comes from Baseball Savant's Sprint Speed leaderboard, downloaded one season at a time. Raw CSVs are not included in this repo. Injured-list dates come from each player's MLB.com transaction log, with MLB.com news filling in where the log was incomplete.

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

For every player, pitchers and hitters, I also checked games, starts, and home runs against [Baseball Reference](https://www.baseball-reference.com/)'s season totals.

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

He also had a shorter injured-list stint for the same elbow from May 12 to 31, so "before" includes starts on both sides of it.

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
- **His arm angle stayed at about 30°** through surgery. It is a lower, closer-to-sidearm slot than most of the pitchers here (Hudson's is similar, and Sale's and Díaz's far lower).
- **2026 is a very small sample.** Lat injuries limited him to about six weeks (263 pitches, 62 slider swings). His 0.54 ERA that season (via Baseball Reference) came over too few innings to read much into.
- **Role note:** his first few appearances in April 2022 were starts, and they show up as clearly slower velocity on the by-start charts.

![Brash pitch mix](matt-brash-analysis/mbrash_pitch_mix.png)
![Brash four-seam velocity by start](matt-brash-analysis/mbrash_velo_by_start.png)
![Brash slider whiff rate](matt-brash-analysis/mbrash_sliderswhiffrate_by_season.png)

### Aaron Ashby (forearm and shoulder IL stints 2022, shoulder surgery 2023; starter → reliever)

Ashby is a lefty whose main pitch is his sinker (he rarely throws a four-seamer), so his analysis uses the sinker. He went from mostly starting in 2022 (19 starts) to full-time relief by 2026 (75 games), so I compared his relief outings across seasons. He also started 2025 on the injured list with a right oblique strain (March 24–May 23).

| Season | Role (outings: relief / 50+ pitches) | Sinker velocity, all (mph) | Sinker velocity, relief only (mph) | Arm angle (°) | Whiff rate, all | Whiff rate, relief only |
|---|---|---|---|---|---|---|
| 2021 | 10 / 3 | 96.5 | 96.7 | 49.2 | 29.5% | 32.2% |
| 2022 | 7 / 20 | 95.7 | 95.6 | 47.0 | 28.1% | 24.8% |
| 2024 | 12 / 2 | 96.2 | 97.2 | 48.1 | 25.5% | 27.9% |
| 2025 | 41 / 2 | 97.5 | 97.4 | 50.1 | 24.8% | 23.7% |
| 2026 | 75 / 0 | 97.7 | 97.7 | 54.4 | 30.1% | 30.1% |

- **He threw about 2 mph harder after surgery, even comparing relief to relief** (95.6 in 2022 vs. 97.7 in 2026), so the gain is not only from moving to the bullpen. Every pitch got faster, including his changeup (+2.8 mph) and curveball (+4.0 mph).
- **2022 looks like a season pitched hurt.** He had IL stints for left forearm (June 17–July 2) and left shoulder (August 20–September 20) inflammation, per his MLB.com transaction log. That year he threw no harder in relief than as a starter, his velocity fell through the season in both roles, and his relief whiff rate dropped from 32.2% to 24.8%.
- **His arm slot rose steadily after surgery**, from 47.0° in 2022 to 54.4° in 2026, with a higher, more central release point: the biggest arm angle change of any pitcher here, and the opposite direction from Cole.
- **He rebuilt around the sinker.** It went from about a third of his pitches to about half, his curveball replaced his slider as his main breaking ball, and his changeup was cut roughly in half. Relievers often simplify their arsenal, so some of this reflects the role change, not only the injury.
- **Whiffs did not follow velocity.** He threw harder in 2024–25 but missed fewer bats, likely because sinkers are built for weak contact rather than whiffs. His whiff rate rebounded to 30.1% in 2026, the same year his arm angle peaked.

![Ashby sinker velocity by season](aaron-ashby-analysis/ashby_sinker_velo_by_season.png)
![Ashby sinker velocity by date, start vs. relief](aaron-ashby-analysis/ashby_sinker_velo_by_start.png)
![Ashby relief whiff rate](aaron-ashby-analysis/ashby_whiffrate_relief_by_season.png)

### Garrett Crochet (Tommy John surgery 2022, shoulder inflammation and lat strain 2026; reliever → starter)

Crochet pitched in relief through 2023, then moved to the rotation in 2024 and became an ace (2025 AL Cy Young runner-up). In 2026 he made six starts before going on the IL in late April with left shoulder inflammation (news reports later added a lat strain), and missed the rest of the season. His 2023 also included a second IL stint for left shoulder inflammation (June 17–September 20), which is why that season has only 292 pitches.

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

### Shohei Ohtani — pitching (elbow sprain and Tommy John surgery 2018, forearm strain 2020, elbow ligament tear and surgery 2023, knee and biceps injuries 2026)

Ohtani pitched in 2018, briefly in 2020, fully in 2021–2023, and returned in 2025 after missing 2024 (he hit all those years; his hitting is analyzed [below](#shohei-ohtani--hitting)). His 2026 pitching season ended after his July 3 start because of left knee inflammation (since June 11) and a right biceps issue. He was always a starter, but in 2025 he came back with short outings that gradually got longer, so I labeled each game as a full start (50+ pitches) or a short outing.

| Season | Outings (full / short) | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|---|
| 2018 | 9 / 1 | 96.7 | 2164 | n/a | 34.1% |
| 2020 | 1 / 1 | 93.8 | 2155 | 44.6 | 16.0% |
| 2021 | 22 / 1 | 95.6 | 2218 | 45.4 | 26.8% |
| 2022 | 28 / 0 | 97.3 | 2218 | 39.4 | 30.8% |
| 2023 | 21 / 2 | 96.8 | 2259 | 36.4 | 27.7% |
| 2025 | 8 / 6 | 98.4 | 2467 | 34.1 | 28.3% |
| 2026 | 14 / 0 | 98.1 | 2488 | 32.4 | 28.5% |

- **Both elbow injuries came after in-season velocity declines.** In 2018 his four-seamer fell from about 98 to about 95 mph between April and June, before his elbow sprain. In 2023 it slid from about 98 to about 95 over the summer, and in his final outing before the ligament tear it averaged 92.8 mph. His arm angle in that last 2023 game was also about 41°, well above his usual 37° that season (one game, so a detail rather than a conclusion).
- **He came back from the two surgeries very differently.** After the first (2018), he returned slower in 2021 (95.6) and took two seasons to build back to 97.3. After the second (2023), he returned throwing the hardest of his career: 98.6 mph in his full starts in 2025 and 98.1 in 2026.
- **His 2026 injuries did not show up in his fastball.** Unlike before his elbow injuries, his four-seamer stayed around 97–99.8 mph by start through his final outing on July 3. These injuries were to his knee and biceps, not his elbow, and the data does not show how they affected his pitching.
- **The 2025 gain was not a short-outing effect.** Unlike Ashby, his full starts in 2025 (98.6) were faster than his short outings (97.9), and 2026, all full starts, stayed at 98.1 (through July 3).
- **Nearly every pitch got faster after the second surgery**, including his cutter (89.5 → 93.9), slider (85.3 → 88.1), and splitter (88.2 → 90.3).
- **His fastball spin rose about 200 rpm** (about 2260 → 2470–2490), and spin per mph rose too (about 23.3 → 25.1–25.4), so his fastball spins more for its speed, the opposite of Cole.
- **His arm angle dropped every season**, from 45.4° (2021) to 32.4° (2026), with a lower release point: a steady change in delivery rather than a sudden drop at either surgery.
- **His pitch mix reshuffled.** The splitter fell from 22.4% of pitches (2018) to 5.8% (2023) and 4.6% (2025); the sweeper peaked at 37.4% in 2022; after the second surgery he leaned on the four-seamer again (45.1% in 2026).
- **His whiff rate did not follow his fastball.** Despite his best-ever velocity and spin, his whiff rate after the second surgery (about 28%) stayed below 2018 (34.1%) and 2022 (30.8%). One possible factor is the much smaller share of splitters, usually a swing-and-miss pitch, though the data cannot show cause.

![Ohtani four-seam velocity by date, full starts vs. short outings](shohei-ohtani-analysis/pitching_analysis/ohtani_ff_velo_by_start.png)
![Ohtani four-seam spin rate](shohei-ohtani-analysis/pitching_analysis/ohtani_ff_spinrate_by_season.png)
![Ohtani pitch mix](shohei-ohtani-analysis/pitching_analysis/ohtani_pitch_mix.png)

### Jacob deGrom (ulnar nerve surgery 2016, elbow hyperextension 2018, forearm and elbow 2021, scapula stress reaction 2022, Tommy John surgery 2023)

deGrom debuted in May 2014 and has always been a starter. He had his first Tommy John surgery in the minors (2010). In 2016 forearm and elbow soreness ended his season after September 1, and he had surgery to reposition the ulnar nerve (the ligament was intact). In May 2018 he hyperextended his elbow while batting and had a short injured-list stint. He also had short stints for right elbow soreness (April 16–26, 2019) and right side tightness (May 11–25, 2021). His 2016 shutdown came after September rosters expanded and never went on the injured list. In 2021 a forearm and elbow problem ended his season after July 7; a stress reaction in his scapula delayed his 2022 debut to August; and on April 28, 2023 he left a start with forearm tightness and had his second Tommy John surgery in June. He returned for three starts in September 2024, made 30 starts in 2025, and 31 in 2026 at age 38, missing one start with a glute strain (July) and leaving one early with triceps fatigue (August), without an injured-list stint. Crimson on the charts marks 2016, 2018, and 2021–2024.

| Season | Starts | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|---|
| 2014 | 22 | 94.2 | n/a | n/a | 24.6% |
| 2015 | 30 | 95.6 | 2261 | n/a | 24.7% |
| 2016 | 24 | 94.0 | 2297 | n/a | 22.2% |
| 2017 | 31 | 95.2 | 2362 | n/a | 27.0% |
| 2018 | 32 | 96.0 | 2362 | n/a | 29.3% |
| 2019 | 32 | 96.9 | 2388 | n/a | 29.1% |
| 2020 | 12 | 98.6 | 2477 | 32.8 | 40.2% |
| 2021 | 15 | 99.2 | 2418 | 34.6 | 39.3% |
| 2022 | 11 | 98.9 | 2516 | 30.4 | 38.9% |
| 2023 | 6 | 98.7 | 2550 | 35.4 | 39.7% |
| 2024 | 3 | 97.3 | 2504 | 32.1 | 28.9% |
| 2025 | 30 | 97.5 | 2519 | 29.0 | 27.6% |
| 2026 | 31 | 97.3 | 2478 | 32.1 | 30.9% |

- **He threw hardest in the seasons he got hurt.** His four-seamer sped up almost every year, from 94.2 mph (2014) to 99.2 (2021), and all four seasons at 98.6 or above (2020–2023) ended in or followed an injury. Every other pitch sped up too; his changeup gained 7.5 mph (84.5 → 92.0 by 2022).
- **His velocity mostly did not warn of his injuries**, unlike Cole, Brash, and Ohtani. By start, he showed no clear drop before his 2016 shutdown (his slowest starts that year were in April, when he pitched through a lat issue), his early-May 2018 starts were normal for that time of year, and he was flat at about 98.5–99 mph in his six 2023 starts. Before the 2021 injury his final two starts (about 98.7) were his slowest of the previous eight (99.0–100.4), a dip of about 1 mph that was still faster than any season before 2020.
- **He ramps up every season**, typically gaining 2–3 mph from April to summer, so in-season checks have to compare starts from the same part of the year.
- **After the second Tommy John surgery his fastball settled about 1.5–2 mph lower and stayed there.** It averaged 97.3–97.5 mph in 2024–2026, with no further drop at 37 and 38. His spin stayed high (2,478–2,519 rpm, near his 2,550 peak), unlike Cole, who kept losing spin.
- **His other pitches lost more speed than his fastball.** Compared with their peaks, his curveball fell from 84.8 to 80.9 mph (back to its 2014 speed), his changeup from 92.0 to about 89.7, and his slider from 92.6 to 90.0–91.4. That is the opposite of Ohtani and Ashby, whose pitches all got faster after surgery.
- **His elite swing-and-miss did not come back.** His whiff rate rose from about 25% early in his career to 39–40% in 2020–2023, then fell to 27.6% (2025) and 30.9% (2026), about his 2018–19 level, despite a faster fastball than those years. The drop came mostly from his slider (50–57% whiffs in 2021–2023, about 37% in 2025–26), now his second-most-used pitch, and his four-seamer (36.6% in 2020, 18.3% in 2025, 22.9% in 2026). His changeup held up (44.5% in 2026).
- **His arm angle started low after each long layoff and climbed.** In 2022 (after the scapula injury) it rose from about 29.5° to 32°; in 2025 it rose steadily from about 26° in April to about 31° by September, so the 29.0° season average hides a climb of about 5°. In 2026 it kept rising to about 34° by June, then fell back to about 31–33° in the second half, around his glute and triceps issues. Before the 2021 injury it held steady at 34–35.5°.
- **He narrowed to two pitches, then widened again.** From 2014 to 2018 he threw five pitches, including a sinker (about 16%) and curveball (about 10%). By 2021 four-seamers and sliders made up about 91% of his pitches, with a career-high 57.4% four-seamers. After surgery he mixed more: in 2026 he threw his fewest four-seamers since 2017 (42.1%), his most changeups since 2020 (13.6%) and curveballs since 2016 (6.7%), and brought back the sinker (3.3%, at 96.6 mph).
- **His 2026 decline did not come from velocity or whiffs.** His ERA was a career-worst 4.20 (ERA+ 92, via Baseball Reference), yet his velocity matched 2025 and his whiff rate rose (27.6% → 30.9%). His strikeouts per nine innings also rose (9.6 → 11.1) and his FIP, which counts only strikeouts, walks, and home runs, was better than in 2025 (3.11 vs. 3.64), so much of the jump in runs came on balls in play. What did change in his pitching was a higher arm angle and a wider pitch mix; the data here cannot show whether either caused the drop, and it does not measure the quality of contact against him.
- **His workload jumped quickly after surgery**, from 172 pitches in 2024 to 2,617 in 2025 and 2,747 in 2026, similar to Crochet's jump before his 2026 shoulder injury. The data cannot show whether the workload caused his 2026 issues.
- **Only three of his starts were short (under 50 pitches)**, all injury exits: the May 2, 2018 elbow hyperextension, his first start back on May 13, 2018 (his fastball averaged 94.9 mph in those two games vs. 96.1 in the rest of 2018), and a September 16, 2020 hamstring spasm (no change in velocity).

![deGrom four-seam velocity by start](jacob-degrom-analysis/degrom_ff_velo_by_start.png)
![deGrom arm angle by start](jacob-degrom-analysis/degrom_armangle_by_start.png)
![deGrom pitch mix](jacob-degrom-analysis/degrom_pitch_mix.png)
![deGrom whiff rate](jacob-degrom-analysis/degrom_whiffrate_by_season.png)

### Sandy Alcántara (elbow UCL sprain and Tommy John surgery 2023; missed 2024)

Alcántara debuted in relief for the Cardinals in 2017 and became the Marlins' ace and one of baseball's heaviest-worked starters, winning the 2022 NL Cy Young Award. In 2023 he missed one start with mild biceps tendinitis in April, then felt discomfort on his final pitch on September 3, went on the injured list (his first for an arm injury) with what was first called a forearm flexor strain and later a UCL sprain, and had Tommy John surgery in October. He missed all of 2024. In 2025 he struggled until the final two months and finished with a career-high 5.36 ERA (per news reports); in 2026 he made 33 starts over 214 innings and pitched three times in relief during a September playoff push. Crimson marks 2023. Statcast labels his hard slider as a cutter (FC), which is how it appears below.

| Season | Starts | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate | Ground-ball rate |
|---|---|---|---|---|---|---|
| 2017 | 0 (8 relief) | 98.6 | 2356 | n/a | 36.6% | 26.1% |
| 2018 | 6 | 95.5 | 2276 | n/a | 23.9% | 50.5% |
| 2019 | 32 | 95.6 | 2357 | n/a | 22.2% | 45.5% |
| 2020 | 7 | 96.8 | 2320 | 35.1 | 20.9% | 50.4% |
| 2021 | 33 | 98.1 | 2239 | 34.3 | 25.2% | 54.0% |
| 2022 | 32 | 98.0 | 2200 | 32.7 | 23.2% | 54.2% |
| 2023 | 28 | 98.0 | 2254 | 33.1 | 23.2% | 51.9% |
| 2025 | 31 | 97.7 | 2286 | 31.1 | 19.0% | 46.6% |
| 2026 | 33 (+3 relief) | 97.5 | 2245 | 33.5 | 18.6% | 42.3% |

- **His velocity gave no warning before the injury.** In his last eight starts his four-seamer held at 97.5–98.6 mph, and his final start, the one in which he felt the injury, was his fastest of the eight (99.3). deGrom showed the same thing; Cole, Brash, and Ohtani did not.
- **His arm angle may have.** In every full season it drops as the year goes on (for example, about 37.7° in April 2021 to 31.7° by September), but in 2023 it fell to about 29.7–30.2° in his final weeks, roughly 2° below where he finished 2021 and 2022. Because he always drops during the season, this is a difference of degree over a few starts, not proof.
- **Every pitch came back to within about 0.7 mph.** His four-seamer (98.0 → 97.7 → 97.5), sinker (97.6 → 97.1 → 97.3), changeup (91.1 → 90.4 → 90.8), and cutter (89.9 → 89.3 → 90.0) all returned almost fully, and his spin stayed in its usual range. Unlike deGrom, his secondary pitches did not slow down.
- **His whiffs did not come back.** His whiff rate was 22–25% from 2019 to 2023 and fell to 19.0% (2025) and 18.6% (2026), his lowest. The drop came mostly from his cutter (30–36% whiffs before surgery, 20.9% in 2026, at the same 90 mph) and his four-seamer (23.1% → 14.7% → 17.8%); his changeup mostly held (about 26%). With the same velocity, the lost whiffs point to something else, such as movement or command.
- **In 2025 his whiffs tracked his arm angle, not his velocity.** His four-seamer held at 97–98 mph every month, but his whiff rate fell to 15.3% by June. From July on, his arm angle rose about 2° (30.9° → 32.9°) and his whiff rate recovered to about 20%, alongside the late-season turnaround reported at the time. Unlike his usual in-season drop, his arm angle climbed through 2025, from about 28.6–30° in April to 32–34° by September; in 2026 it returned to his normal pattern.
- **He widened his arsenal after surgery.** He added a real slider in 2025 (0.2% → 17.1%), then a sweeper (8.8%) and curveball (4.3%) in 2026, while his four-seamer (25.5% in 2022 → 18.0%), changeup (27.5% → 20.7%), and cutter (22.1% → 15.0%) shrank. By 2026 he threw six pitches regularly, none above 27%. deGrom also widened his mix after Tommy John surgery.
- **His ground-ball rate fell too.** He allowed 52–54% ground balls in 2021–2023 but 46.6% in 2025 and 42.3% in 2026, his lowest in a full season, with more fly balls and pop-ups (9.2% in 2026). So his 2026 rebound did not come from regaining his old strengths (whiffs or grounders); the data here does not measure contact quality or command directly.
- **He is the mirror image of deGrom in 2026.** deGrom's whiffs rose while his results got worse; Alcántara's whiffs fell to a career low while he returned to a 214-inning workhorse season, a reminder that whiff rate alone does not determine results.
- **His relief outings ran faster.** In his three September 2026 relief appearances and his 2017 relief work, his four-seamer reached about 99–100 mph, above his starts, which is why relief games are labeled separately.

![Alcántara four-seam velocity by start](sandy-alcantara-analysis/sandy_a_ff_velo_by_start.png)
![Alcántara arm angle by start](sandy-alcantara-analysis/sandy_a_armangle_by_start.png)
![Alcántara pitch mix](sandy-alcantara-analysis/sandy_a_pitch_mix.png)

### Daniel Hudson (Tommy John surgeries 2012 and 2013, forearm 2018, elbow 2021, torn ACL 2022, knee injuries 2023; starter → reliever)

Hudson debuted with the White Sox in September 2009 and became a starter for Arizona, throwing 222 innings in 2011. In 2012 he went on the injured list with right shoulder impingement (April 19 – May 27), then with a sore right elbow on June 27, and had Tommy John surgery in July. He tore the ligament again during his rehab and had a second Tommy John surgery in June 2013, returning in September 2014. From 2015 on he was a full-time reliever, including for the 2019 World Series champion Nationals. He had two short stints for right forearm tightness in 2018 and one for right elbow inflammation in 2021 (June 12 – July 7). On June 25, 2022 he tore the ACL in his left knee; he returned on June 30, 2023, pitched three times, and went back on the injured list on July 6 with a right knee MCL sprain. He pitched 65 times in 2024. Crimson marks 2012, 2014, 2018, and 2021–2023. His data covers 2009–2024 (14,099 pitches); 2009–2014 come from the older PITCHf/x system, so spin rate starts in 2015 and arm angle in 2020. His pitch counts match MLB.com's in 10 of 15 seasons, and the 19 extra rows in the other five are automatic balls from intentional walks.

| Season | Role (outings: relief / 50+ pitches) | Four-seam velocity (mph) | Four-seam spin (rpm) | Arm angle (°) | Whiff rate |
|---|---|---|---|---|---|
| 2009 | 4 / 2 | 94.0 | n/a | n/a | 20.7% |
| 2010 | 0 / 14 | 93.2 | n/a | n/a | 25.1% |
| 2011 | 0 / 33 | 93.8 | n/a | n/a | 21.2% |
| 2012 | 0 / 9 | 93.4 | n/a | n/a | 20.4% |
| 2014 | 3 / 0 | 95.7 | n/a | n/a | 16.7% |
| 2015 | 63 / 1 | 96.7 | 2356 | n/a | 27.2% |
| 2016 | 70 / 0 | 96.4 | 2415 | n/a | 24.9% |
| 2017 | 71 / 0 | 95.4 | 2410 | n/a | 26.8% |
| 2018 | 40 / 0 | 95.3 | 2439 | n/a | 26.2% |
| 2019 | 69 / 0 | 96.2 | 2469 | n/a | 20.1% |
| 2020 | 21 / 0 | 96.4 | 2341 | 32.2 | 26.8% |
| 2021 | 54 / 0 | 97.0 | 2312 | 33.3 | 30.4% |
| 2022 | 25 / 0 | 97.0 | 2410 | 29.7 | 32.2% |
| 2023 | 3 / 0 | 95.4 | 2485 | 30.0 | 32.3% |
| 2024 | 65 / 0 | 95.1 | 2494 | 28.6 | 29.2% |

- **He came back from two Tommy John surgeries throwing harder, but the role change clouds it.** His four-seamer averaged 93.2–94.0 mph as a starter (2009–2012) and 95.3–97.0 as a reliever from 2015 on. Relievers usually throw harder in short outings, and he moved to the bullpen at the same time, so this cannot separate the effect of the surgeries from the role change. Unlike Ashby, he almost never pitched in relief before surgery, so there is no relief-to-relief comparison.
- **His fastball dropped after his 2012 shoulder stint, before his first elbow injury.** He averaged 94.7 and 93.9 mph in his two April starts, then about 92.9 (92.6–93.1) in all six starts after returning on May 27, until his elbow injury in late June. That is a step down rather than a gradual slide, and he was faster in April than in June, the opposite of most pitchers. It rests on eight starts of PITCHf/x data.
- **His velocity gave no warning before his 2021 elbow stint or his 2022 ACL tear.** By appearance, he was at about 97–98 mph in the weeks before both, near his career best. Before the 2018 forearm stints his velocity was rising, in line with his usual in-season ramp.
- **After the knee injuries his fastball settled lower.** It averaged 97.0 mph in 2021–2022, then 95.4 (2023, 29 four-seamers) and 95.1 (2024), fading to about 94 by September 2024. He was 36 and 37 those seasons, so age is part of it.
- **His arm angle dropped between seasons, not at the injury.** It held at about 32–35° in 2021, with no change around his June elbow stint, then started 2022 at about 27.5–29.5° and was rising toward 31° in the weeks before the ACL tear. In 2024 it started at about 25–28° and climbed to 30–32° by September, the same climb after a long layoff seen with deGrom.
- **His spin rose late in his career** to 2,485–2,494 rpm in 2023–2024, his highest, even as his velocity fell. His 2021 low (2,312) came the season MLB began enforcing its ban on sticky substances in June, though his 2020 was also low (2,341).
- **He became a fastball-slider reliever.** His changeup fell from 20–29% of pitches as a starter and early reliever to about 3% in 2021–2024, and his slider grew from 10–16% as a starter to 41–50% in 2018 and 2022–2024. Like Ashby, he simplified his arsenal in the bullpen. His 2011 pitch mix shows sinkers at 44% and four-seamers at 17.5%, nearly the reverse of 2010 and 2012, but both pitches averaged the same speed (93.8–93.9 mph) and his combined fastball share stayed about 61–66% from 2009 to 2012, so this may partly reflect PITCHf/x labels.
- **His whiffs rose in the bullpen and peaked late.** His whiff rate was 20–25% as a starter, about 25–27% in 2015–2018, and a career-high 30.4–32.2% in 2021–2022. His slider drove it: its whiff rate was 30–38% before 2020 and 47.5–48.1% in 2020–2021. After the knee injuries it held at 39.1% (2022) and 40.5% (2024), so his overall whiff rate (29.2% in 2024) stayed near his peak despite a slower fastball and lower arm slot. Unlike Brash, deGrom, and Alcántara, whose breaking balls lost whiffs after elbow surgery, Hudson's slider improved, though his surgeries came years earlier and with a role change in between.
- **His lowest reliever whiff rate came in his best-known season.** In 2019 it was 20.1%, with his slider (30.1%) and four-seamer (16.7%) both at their reliever lows, yet that was his World Series season with the Nationals (2.47 ERA, via MLB.com). Like Alcántara's, his whiffs and his results did not always move together.

![Hudson four-seam velocity by date, start vs. relief](daniel-hudson-analysis/hudson_ff_velo_by_start.png)
![Hudson arm angle by date](daniel-hudson-analysis/hudson_armangle_by_start.png)
![Hudson pitch mix](daniel-hudson-analysis/hudson_pitch_mix.png)
![Hudson whiff rate](daniel-hudson-analysis/hudson_whiffrate_by_season.png)

### Chris Sale (flexor 2014, foot 2015, shoulder 2018, elbow 2019, Tommy John surgery 2020, ribs and finger 2022, shoulder 2023, ribs 2025; reliever → starter)

Sale is a left-hander drafted 13th overall by the White Sox in June 2010 and called up that August. He pitched in relief in 2010 and 2011, then moved to the rotation in 2012. He was traded to Boston in December 2016, won the 2018 World Series with the Red Sox, and was traded to Atlanta in December 2023, where he won the 2024 NL Cy Young Award. His career strikeout-to-walk ratio (5.37) is the best in MLB history (via Baseball Reference). His injured-list stints were for a left flexor strain (April 18 – May 22, 2014), a right foot fracture in spring training (March 27 – April 12, 2015), left shoulder inflammation twice in 2018 (July 28 – August 12 and August 15 – September 11), and left elbow inflammation on August 17, 2019, which ended his season. He had Tommy John surgery and missed 2020, returning on August 14, 2021. In 2022 a right rib stress fracture delayed his debut to July 12, and in his second start, on July 17, a line drive fractured his left little finger; he later broke his wrist in a bicycle accident while recovering, which ended his season (per news reports). He missed June 2 – August 11, 2023 with left shoulder inflammation, and June 19 – August 30, 2025 with a fractured left ribcage. In 2026 he made 27 starts with no injured-list stint. Back spasms kept him out of his final 2024 start and the Wild Card Series, with no stint, so 2024 is not marked as an injury season. Crimson marks 2014, 2015, 2018, 2019, 2021, 2022, 2023, and 2025. His data covers 2010–2026 (35,628 pitches); 2010–2014 come from PITCHf/x. His game totals match Baseball Reference in every season. The 50-pitch start labels differ from Baseball Reference's start counts in five seasons, all explained: two starts cut short by rain delays (May 27, 2014 and July 10, 2026), his first two starts back in September 2018, his July 17, 2022 finger injury, and a 5⅔-inning relief outing behind an opener on September 28, 2025, which counts as a start under the 50-pitch rule.

**Fastball labels changed in 2017.** Through 2016, Statcast labeled nearly all of his fastballs as sinkers; from 2017 most are four-seamers. His pre-2017 "sinker" moved in between his later four-seamer and sinker (more rise than his later sinker, more run than his later four-seamer), so the labels cannot be fully separated. Velocity and pitch mix below combine four-seamers and sinkers into one fastball; spin and arm angle use four-seamers only, from 2017 on.

| Season | Role (outings: relief / 50+ pitches) | Fastball velocity (mph) | Four-seam spin (rpm) | Four-seam arm angle (°) | Whiff rate |
|---|---|---|---|---|---|
| 2010 | 21 / 0 | 97.0 | n/a | n/a | 28.1% |
| 2011 | 58 / 0 | 95.9 | n/a | n/a | 29.0% |
| 2012 | 1 / 29 | 92.3 | n/a | n/a | 23.3% |
| 2013 | 0 / 30 | 93.9 | n/a | n/a | 24.5% |
| 2014 | 1 / 25 | 94.6 | n/a | n/a | 27.2% |
| 2015 | 0 / 31 | 95.2 | n/a | n/a | 29.9% |
| 2016 | 0 / 32 | 93.7 | n/a | n/a | 23.3% |
| 2017 | 0 / 32 | 94.5 | 2336 | n/a | 29.8% |
| 2018 | 2 / 25 | 94.8 | 2357 | n/a | 32.9% |
| 2019 | 0 / 25 | 93.1 | 2383 | n/a | 30.1% |
| 2021 | 0 / 9 | 93.6 | 2291 | 16.5 | 26.6% |
| 2022 | 1 / 1 | 94.5 | 2315 | 14.7 | 12.5% |
| 2023 | 0 / 20 | 93.8 | 2208 | 13.8 | 27.5% |
| 2024 | 0 / 29 | 94.7 | 2240 | 12.6 | 28.8% |
| 2025 | 0 / 21 | 94.8 | 2266 | 9.1 | 27.3% |
| 2026 | 1 / 26 | 96.0 | 2351 | 11.6 | 27.7% |

- **He came back from Tommy John surgery throwing harder than before it.** His fastball averaged 97.0 and 95.9 mph in relief (2010–2011), fell to 92.3 in his first season as a starter, and built back to 95.2 by 2015. After surgery it went from 93.6 (2021) to 94.7–94.8 (2024–2025) and 96.0 in 2026, his fastest season as a starter, at age 37. In 2026 every pitch was at or near its career best: four-seamer 96.1, sinker 95.6, changeup 88.5 (faster than in his relief years), and slider 79.8. That is like Ohtani and Ashby, and the opposite of deGrom, whose fastball settled lower and whose secondary pitches slowed after surgery.
- **His four-seam spin dipped and came back.** It was 2,336–2,383 rpm in 2017–2019, fell to 2,208 in 2023, and rose every year after to 2,351 in 2026, unlike Cole, who kept losing spin.
- **His velocity did not warn of the elbow injury, but it never rebuilt after his 2018 shoulder stints.** In 2018 he climbed from 92.5 mph in April to 97.7 in August, then averaged 91.5 in September, after two shoulder stints (including his first two short starts back). In 2019 he stayed flat at 93.2–93.5 mph from May to August, about 1 mph below his healthy 2017 (93.6–94.8) and 3–4 mph below summer 2018, with no summer climb. His last five starts before the August 17 elbow stint (93.2–94.9 mph, 94.2 in the last) were normal for that season. His slow April 2019 (92.1) was not unusual: April 2018 was 92.5.
- **He has the lowest arm angle of any pitcher here, and it dropped after surgery.** His four-seam arm angle was 16.5° in 2021 and 9.1° in 2025, then rose to 11.6° in 2026, far below every other pitcher here except Díaz (16.7–20.5° in 2020–2025, 12.7° in 2026). As it dropped, his four-seamer lost rise (1.12 feet of vertical movement in 2017, 0.78 in 2025, 0.83 in 2026).
- **His arm slot, not his velocity, moved before the 2023 shoulder stint.** In 2023 his four-seam arm angle fell from about 18.4° in April to about 12° by early June, right before his June 2 stint, the biggest in-season drop in his data. In 2025 it started at his lowest, about 7–8° in April, during a slow start (a 6.17 ERA through his first five starts, per MLB.com), and in 2026, his healthy season, it rose slightly. He did not drop every season (2024 was roughly flat), so the 2023 drop stands out. This is the same kind of signal as Alcántara's late-2023 arm angle.
- **His best swing-and-miss seasons came right before surgery.** His whiff rate peaked at 32.9% in 2018 and 30.1% in 2019, and since surgery has been 26.6–28.8% (2022, with 40 swings, is left out). Like deGrom, his whiffs gave no warning.
- **His slider kept its whiffs; his fastball and changeup did not.** His slider's whiff rate was 38.7% and 43.0% in 2017–2018 and 37.0–41.1% in 2023–2026, peaking in his 2024 Cy Young season, unlike Brash, deGrom, and Alcántara, whose breaking balls lost whiffs after elbow surgery. His fastball whiff rate fell from 23–25% (2017–2019, 2021) to 16.9–19.1% (2023–2025), even as his velocity rose, along with the lost rise, and his changeup from 32.8–38.5% (2017–2019) to 20.8–27.1% (2024–2026).
- **He narrowed his arsenal around the slider.** His slider grew from 18.4% of pitches in 2014 to 47.3% in 2025, his most-used pitch that year, before easing to 39.9% in 2026. His changeup fell from 30.1% (2014) to 7.6% (2025) and 10.3% (2026). That is the opposite of deGrom and Alcántara, who widened their pitch mix after Tommy John surgery.
- **His results outran his whiffs.** In 2026 he posted a 2.16 ERA over 162⅔ innings and finished third in the Cy Young vote (via Baseball Reference), with his fastest velocity, yet a whiff rate (27.7%) below his pre-surgery peak. Like Alcántara, his whiff rate alone did not track his results.

![Sale fastball velocity by date, start vs. relief](chris-sale-analysis/sale_fb_velo_by_start.png)
![Sale four-seam arm angle by date](chris-sale-analysis/sale_armangle_by_start.png)
![Sale pitch mix](chris-sale-analysis/sale_pitch_mix.png)
![Sale whiff rate](chris-sale-analysis/sale_whiffrate_by_season.png)

### Walker Buehler (rib microfracture 2018, blisters 2020, flexor strain and Tommy John surgery 2022, hip 2024, shoulder 2025)

Buehler is a right-hander drafted 24th overall by the Dodgers in 2015, who had his first Tommy John surgery shortly after the draft. He debuted in relief in September 2017, joined the rotation in 2018 (third in Rookie of the Year voting), was an All-Star in 2019 and 2021, and finished fourth in the 2021 Cy Young vote with a 2.47 ERA over 207⅔ innings (via Baseball Reference). His injured-list stints were for a right rib microfracture from a line drive (June 12–28 and June 29 – July 13, 2018, the second stint confirmed in news reports), right hand blisters twice in 2020 (August 23 – September 2 and September 9–24), and a right forearm flexor strain on June 11, 2022. He had a bone spur removed from his elbow on June 13, 2022, then a second Tommy John surgery and a flexor tendon repair on August 23, 2022 (per MLB.com), and missed all of 2023. In 2024 he returned May 6 and missed June 19 – August 14 with right hip inflammation; in 2025, with Boston, he missed April 29 – May 20 with right shoulder bursitis, was released in August, and finished with the Phillies. In 2026 he made 32 starts for San Diego with no injured-list stint. Crimson marks 2018, 2020, 2022, 2024, and 2025. His data covers 2017–2026 (16,159 pitches), with no 2023. His game totals match Baseball Reference in every season; in 2025 the 50-pitch rule labels one bulk-relief outing with the Phillies as a start, so it shows 25 starts to Baseball Reference's 24. His May 4, 2018 start, the first part of a combined no-hitter in Monterrey, Mexico, has no Statcast tracking (no pitch type or velocity), so it is missing from the velocity, arm angle, and pitch-mix charts but counts in whiff rate.

| Season | Role (outings: relief / 50+ pitches) | Four-seam velocity (mph) | Four-seam spin (rpm) | Four-seam arm angle (°) | Whiff rate |
|---|---|---|---|---|---|
| 2017 | 8 / 0 | 98.3 | 2451 | n/a | 23.8% |
| 2018 | 1 / 23 | 96.2 | 2415 | n/a | 22.8% |
| 2019 | 0 / 30 | 96.5 | 2456 | n/a | 24.2% |
| 2020 | 0 / 8 | 96.8 | 2546 | 51.4 | 26.6% |
| 2021 | 0 / 33 | 95.3 | 2472 | 53.5 | 23.9% |
| 2022 | 0 / 12 | 95.2 | 2267 | 46.8 | 23.5% |
| 2024 | 0 / 16 | 95.0 | 2279 | 46.6 | 18.0% |
| 2025 | 1 / 25 | 94.0 | 2250 | 44.0 | 17.5% |
| 2026 | 0 / 32 | 94.0 | 2176 | 45.9 | 18.2% |

- **His velocity stepped down in 2021 and never came back.** His four-seamer averaged 96.2–96.8 mph as a starter in 2018–2020 (98.3 in his 2017 relief outings), 95.3 in 2021, 95.2 in 2022, 95.0 in 2024, and 94.0 in both 2025 and 2026. Every pitch slowed by about 2–3.5 mph from 2019–2020 to 2026 (sinker 97.2 → 94.2, cutter 92.8 → 90.4, changeup 91.6 → 89.3, knuckle curve 81.9 → 78.3), which points to lost arm strength rather than one pitch. Unlike Sale, Ohtani, and Alcántara, he did not get his velocity back after Tommy John surgery.
- **His velocity gave no warning in 2022.** It was rising in the starts before the injury, from about 94.5 mph in April to about 96 by June.
- **His spin drop came from the sticky-substance crackdown, not the injury.** His four-seam spin fell from 2,611 rpm before MLB's June 21, 2021 crackdown to 2,345 after it, at the same velocity, and was 2,267 in 2022, so the lower 2022 spin mostly reflects the crackdown.
- **His arm angle, not his velocity or spin, moved before the injury.** His four-seam arm angle did not change at the crackdown (53.8° before, 53.2° after), but by start it peaked around mid-2021 (about 56–57°), slid through the rest of 2021, and averaged 46.8° in 2022, with his two lowest 2022 starts (about 44°) right before the injury. After surgery it was about 44–47°. This is the same kind of signal as Alcántara's and Sale's 2023 arm angles, though it shows a pattern, not a cause.
- **His fastball stopped missing bats before the injury.** His fastball whiff rate (four-seam and sinker) was 19.8–23.2% in 2018–2020, fell to 16.5% in 2021 and 11.5% in 2022, and was 9.0–12.5% after surgery.
- **His breaking balls carried him, then faded.** In 2020–2022 his breaking balls (slider, sweeper, and knuckle curve) drew 32.9–36.9% whiffs, which kept his overall whiff rate near 24% while his fastball faded, including in his best season (2021). After surgery they fell to 24.2–26.9%, and his overall whiff rate dropped to about 18%. His cutter fell from about 25% (2019–2022) to 15.2% in 2026.
- **He went from a power pitcher to a pitcher who mixes.** His four-seamer was about 53% of his pitches in 2019–2020 and 20.2% in 2026, when he threw seven pitches and none more than about a quarter of the time; his cutter (24.4%) passed it as his most-used pitch. He threw a slider (about 87 mph, 7–11 inches of horizontal break) from 2018 to 2020, switched to a slower, bigger-breaking sweeper (about 82 mph, 14–16 inches) in 2021, and has thrown both since 2025.
- **He stayed healthy in 2026 but was not the same pitcher.** He made 32 starts with no injured-list stint and a below-average 88 ERA+, after a 171 ERA+ in 2021 (via Baseball Reference), and his strikeouts per nine fell from 10.6 (2019) to 7.7.

![Buehler four-seam velocity by date, start vs. relief](walker-buehler-analysis/buehler_fb_velo_by_start.png)
![Buehler four-seam arm angle by date](walker-buehler-analysis/buehler_armangle_by_start.png)
![Buehler pitch mix](walker-buehler-analysis/buehler_pitch_mix.png)
![Buehler whiff rate](walker-buehler-analysis/buehler_whiffrate_by_season.png)

### Spencer Strider (oblique 2022, elbow ligament repair with internal brace 2024, hamstring 2025, oblique and elbow 2026)

Strider is a right-hander who had Tommy John surgery in 2019 at Clemson and signed with the Braves in 2020 (per news reports). He debuted in relief in October 2021, moved into the rotation in 2022 (second in Rookie of the Year voting), and in 2023 was an All-Star and fourth in the Cy Young vote (via Baseball Reference) after leading the majors with 20 wins and an Atlanta-record 281 strikeouts (per news reports). His injured-list stints were for a left oblique strain (September 21 – October 6, 2022) and a right elbow ulnar collateral ligament sprain after his second start of 2024; on April 12, 2024, the ligament was repaired with an internal brace rather than Tommy John surgery, ending his season (per MLB.com). He returned on April 16, 2025, then missed April 18 – May 19 with a right hamstring strain. In 2026 a left oblique strain kept him out until May 3, and after eight starts he left his June 12 start with elbow and shoulder soreness and went on the injured list with right elbow inflammation; a specialist found no structural damage, but he did not pitch again in 2026 (per news reports). Crimson marks 2024, 2025, and 2026; his short 2022 stint is gray. His data covers 2021–2026 (8,398 pitches). His game and start totals match Baseball Reference in every season except 2022, when three long relief outings early in the season count as starts under the 50-pitch rule (23 to Baseball Reference's 20).

| Season | Role (outings: relief / 50+ pitches) | Four-seam velocity (mph) | Four-seam spin (rpm) | Four-seam arm angle (°) | Four-seam ride (ft) | Whiff rate |
|---|---|---|---|---|---|---|
| 2021 | 2 / 0 | 97.9 | 2357 | 48.6 | 1.40 | 20.8% |
| 2022 | 8 / 23 | 98.2 | 2343 | 46.3 | 1.48 | 31.2% |
| 2023 | 0 / 32 | 97.2 | 2362 | 48.4 | 1.53 | 35.9% |
| 2024 | 0 / 2 | 96.3 | 2260 | 46.2 | 1.44 | 33.0% |
| 2025 | 0 / 23 | 95.5 | 2300 | 43.1 | 1.37 | 29.3% |
| 2026 | 0 / 8 | 95.1 | 2338 | 46.1 | 1.45 | 26.2% |

Ride is the four-seamer's vertical movement compared with a pitch thrown without spin (Statcast's `pfx_z`): how much less it drops than gravity alone would make it.

- **His velocity fell about 1 mph a year, starting before the injury.** His four-seamer averaged 98.2 mph in 2022, 97.2 in 2023, 96.3 in his two 2024 starts, 95.5 in 2025, and 95.1 in 2026, and his fastest pitch fell from 102.4 to 98.0. Every pitch slowed (slider 86.3 → 84.0, changeup 88.9 → 85.5, curveball 79.6 → 78.0), which points to lost arm strength, like Buehler and unlike Sale.
- **His velocity warned before both elbow injuries.** Both 2024 starts (about 96.7 and 95.9 mph) were below nearly every 2023 start, and in 2026 his velocity slid across his eight starts, from about 96.4 in the first to 93.7 in the June 12 start that ended his season.
- **His fastball's shape changed before the 2024 injury, while its velocity held.** From the first half of 2023 to the second, his four-seam velocity rose slightly (97.1 → 97.4 mph), but his arm angle (49.0° → 47.9°), spin (2,383 → 2,341 rpm), and ride (1.58 → 1.49 feet) all slipped, and his two 2024 starts were lower on all four. That is the same kind of signal as Alcántara's, Sale's, and Buehler's arm angles, with the change in ride added.
- **His delivery rebuilt during his first year back.** His arm angle fell to its lowest (about 38.5–40°) in the first half of 2025, then climbed to about 46.5° by September, and his ride followed (1.37 feet in 2025, 1.45 in 2026). His spin held up better than Cole's: about 2,340–2,360 rpm before surgery, 2,300 in 2025, and 2,338 in 2026.
- **His fastball lost the most.** His fastball whiff rate was 23.1% and 24.7% in 2022–2023 and 13.8% and 13.4% in 2025–2026, about half, as the pitch lost about 2 mph and about an inch and a half of ride. His breaking balls (slider and curveball) held up better: 54.6% in 2023, 48.0% in 2025, and 37.1% on 132 swings in 2026. His overall whiff rate fell from 35.9% to 26.2%, and his strikeouts per nine from 13.5 to 9.4 (2025) and 10.6 (2026) (via Baseball Reference).
- **He widened his arsenal, starting before the injury.** His four-seamer was 67.0% of his pitches in 2022 and 47.6% in 2026. He added a curveball in his two 2024 starts, before the surgery, and threw it 14.5% of the time in 2026, when his changeup also rose to 10.3%. His slider is a tight one (about 4–6 inches of horizontal break), not a sweeper.
- **The internal brace got him back faster, but not to his old level.** He returned about 12 months after surgery (April 12, 2024 to April 16, 2025), compared with about 20 months for Buehler's second Tommy John surgery. But his ERA+ fell from 154 and 113 in 2022–2023 to 94 and 80 in 2025–2026 (via Baseball Reference), and new injuries interrupted both seasons.

![Strider four-seam velocity by date, start vs. relief](spencer-strider-analysis/strider_fb_velo_by_start.png)
![Strider four-seam arm angle by date](spencer-strider-analysis/strider_armangle_by_start.png)
![Strider pitch mix](spencer-strider-analysis/strider_pitch_mix.png)
![Strider whiff rate](spencer-strider-analysis/strider_whiffrate_by_season.png)

### Edwin Díaz (right patellar tendon tear 2023, shoulder 2024, elbow loose bodies and neck 2026; reliever)

Díaz is a right-handed reliever from Puerto Rico, signed by the Mariners in 2012. He debuted in June 2016 (fifth in Rookie of the Year voting), saved 57 games with an ERA+ of 208 as an All-Star in 2018 (via Baseball Reference), and was traded to the Mets that December. He was an All-Star again in 2022 and 2025 and signed with the Dodgers for 2026 (MLB.com transactions). He tore his right patellar tendon celebrating a Puerto Rico win at the 2023 World Baseball Classic, had it repaired, and missed all of 2023 (per news reports). His other injured-list stints were for right shoulder impingement (May 29 – June 13, 2024), loose bodies in his right elbow (April 20 – July 29, 2026), and neck inflammation (August 18 – September 18, 2026). Five loose bodies were removed from his elbow on April 22, 2026, with no ligament damage, and he said they had been in his elbow since he was drafted but only recently caused trouble (per MLB.com and ESPN). Paternity and bereavement stints and a 2024 suspension are left out. Crimson marks 2024 and 2026. His data covers 2016–2026 (9,026 pitches), with no 2023, and every outing is in relief; his game totals match Baseball Reference in every season. In 2016 Statcast labeled most of his fastballs as sinkers, faster on average than the pitches it labeled four-seamers, so his fastball numbers below combine the two.

| Season | Relief outings | Fastball velocity (mph) | Fastball spin (rpm) | Fastball arm angle (°) | Fastball ride (ft) | Whiff rate |
|---|---|---|---|---|---|---|
| 2016 | 49 | 97.9 | 2301 | n/a | 1.09 | 36.5% |
| 2017 | 66 | 97.4 | 2288 | n/a | 1.34 | 32.6% |
| 2018 | 73 | 97.3 | 2340 | n/a | 1.29 | 36.5% |
| 2019 | 66 | 97.4 | 2371 | n/a | 1.18 | 35.1% |
| 2020 | 26 | 97.8 | 2354 | 19.3 | 1.10 | 45.0% |
| 2021 | 63 | 98.8 | 2288 | 20.5 | 0.96 | 33.1% |
| 2022 | 61 | 99.1 | 2352 | 19.4 | 1.13 | 47.8% |
| 2024 | 54 | 97.5 | 2349 | 17.7 | 1.10 | 35.2% |
| 2025 | 62 | 97.2 | 2327 | 16.7 | 1.07 | 38.0% |
| 2026 | 21 | 96.5 | 2332 | 12.7 | 0.99 | 23.2% |

- **He is a two-pitch reliever who leaned on his slider at his peak.** His fastball and slider made up nearly all of his pitches (a changeup, cutter, and stray sinkers were under 1% after 2016). His slider rose from 31–38% of his pitches in 2016–2021 to 58.1% in 2022, his best season (an ERA+ of 297 and 17.1 strikeouts per nine, via Baseball Reference), and has been 44–48% since.
- **His velocity peaked right before the knee injury and has not returned.** His fastball rose to 98.8 mph in 2021 and 99.1 in 2022, then averaged 97.5 in 2024, 97.2 in 2025, and 96.5 in 2026, and his slider fell from 90.8 to 89.1–89.6. His injury was to his knee, not his arm, though he was also 28 to 30 over those seasons, so age may account for part of it.
- **His slider lost the most after the knee injury.** His slider whiff rate was 53.4% in 2022 and 37.8–40.3% in 2024–2025, while his fastball whiff rate held at 32.2–35.9%, about where it had been. His overall whiff rate in 2022 (47.8%) is the highest of any pitcher season here.
- **His results came back even though his stuff did not.** His ERA+ was 112 in 2024 and 250 in 2025 (via Baseball Reference), with a 38.0% whiff rate, about 2 mph and 10 whiff points below 2022.
- **His velocity warned before the 2026 elbow surgery.** His early-2026 outings averaged about 95.5–96 mph, his slowest stretch since his rookie year, alongside a 10.50 ERA, and he said the loose bodies had likely affected his velocity (per MLB.com). After his July return he was back to about 96–97.5.
- **His arm angle, already among the lowest here, slid before the elbow surgery.** His fastball arm angle was 19–20.5° in 2020–2022, 17.7° in 2024, and 16.7° in 2025, when it slid from about 18–19° in April to about 14–15° by September, during his ERA+ 250 season. It was about 12–14° in early 2026, dropped as low as about 10° after the surgery, and climbed back to about 14–17° by September. Only Sale's is lower. His spin held at 2,290–2,370 rpm in every season, and his low slot gives his fastball little ride (about 1.0–1.3 feet), so it relies on velocity.
- **The 2026 numbers are a small sample.** His 23.2% whiff rate and ERA+ of 49 come from 21 outings and 177 swings around two injured-list stints.

![Díaz fastball velocity by date](edwin-diaz-analysis/diaz_ff_velo_by_start.png)
![Díaz fastball arm angle by date](edwin-diaz-analysis/diaz_armangle_by_start.png)
![Díaz pitch mix](edwin-diaz-analysis/diaz_pitch_mix.png)
![Díaz fastball velocity by season](edwin-diaz-analysis/diaz_velo_by_season.png)
![Díaz whiff rate](edwin-diaz-analysis/diaz_whiffrate_by_season.png)

### Comparing the pitchers

All fourteen had arm, shoulder, or core injuries (Hudson also had two knee injuries, Buehler a hip injury, Strider a hamstring strain, and Díaz a torn patellar tendon), with different outcomes:

- **Cole** got his velocity back but kept losing spin, arm angle, and swing-and-misses.
- **Skubal** came back better on nearly every measure.
- **Miller** lost velocity *while pitching hurt*, and his whiffs did not fully recover even when his velocity did.
- **Brash** lost velocity on both main pitches and rebuilt his arsenal; his slider spun more but missed far fewer bats.
- **Ashby** came back throwing harder, even in the same role, with a higher arm slot; his 2022 numbers suggest he was pitching hurt before surgery.
- **Crochet** thrived after moving from relief to the rotation; before his 2026 shoulder injury his velocity held steady once compared month to month, but his whiff rate fell.
- **Ohtani** came back from his second elbow surgery with his best-ever velocity and spin, but his whiff rate stayed below his best seasons; his 2026 season ended early with knee and biceps injuries.
- **deGrom** threw his hardest just before his elbow injuries, then came back from his second Tommy John surgery about 1.5–2 mph slower with his spin intact, but his whiff rate fell about 10 points as his slider and fastball lost their bite.
- **Alcántara** got every pitch's velocity back after Tommy John surgery, but his whiffs and ground balls both fell; his arm angle, not his velocity, moved with his struggles and his recovery.
- **Hudson** came back from two Tommy John surgeries as a reliever throwing 2–3 mph harder (a gain the role change clouds), and his slider became his best pitch; after his knee injuries his velocity and arm slot fell, but his whiffs held.
- **Sale** came back from Tommy John surgery throwing harder on every pitch, with his spin restored, but his arm slot kept dropping and his fastball and changeup lost whiffs; his slider held up and became his main pitch, and he pitched like an ace into his late 30s.
- **Buehler** lost velocity a year before his second Tommy John surgery and never got it back; his arm angle, not his velocity, slid before the injury, and after surgery he lost whiffs on every pitch group and became a pitcher who mixes seven pitches.
- **Strider** came back from an internal brace repair, not Tommy John surgery, in about a year, but his velocity kept falling about 1 mph a year, his fastball lost ride and half its whiffs, and his fastball's shape changed in the months before the injury while its velocity held.
- **Díaz** lost about 2 mph and much of his slider's bite after a knee injury, not an arm injury, yet pitched like an elite closer again in 2025; his arm angle slid and his velocity dipped before his 2026 elbow surgery.

Takeaways so far: **no single number (velocity or spin) is a reliable sign that a pitcher is fully recovered**, and **season averages can hide an injury** that a by-start or by-month view makes obvious. Cole and Brash also both showed velocity declining during the season before their elbow injuries, Ashby's fell during 2022 before his shoulder surgery, and Ohtani's fell before both of his elbow injuries (but not before his 2026 knee and biceps injuries). A steady in-season velocity decline looks like a pattern worth watching, though Crochet, deGrom, Alcántara, and Sale show it does not always appear (deGrom and Alcántara were throwing their hardest right before their elbow injuries, as was Hudson before his 2021 elbow stint, and Sale's velocity was steady before his 2019 elbow stint). Arm angle may be a better clue: both Alcántara's and Sale's dropped noticeably in the weeks before their 2023 injuries, and Buehler's slid for most of a year before his 2022 elbow injury while his velocity rose. Strider's arm angle, spin, and ride all slipped in the second half of 2023, before his 2024 elbow injury, while his velocity held, though his velocity did drop in his two 2024 starts. Díaz's arm angle slid through 2025, before his 2026 elbow surgery, while his results were excellent. Hudson's 2012 fastball sat about 1.5 mph lower after a shoulder stint, before his first elbow injury, and Sale's never rebuilt after his 2018 shoulder stints, the season before his Tommy John surgery. Several pitchers also lost whiffs on their main breaking ball after surgery (Brash's slider, deGrom's slider, Alcántara's cutter), as Díaz's slider did after his knee injury, though Hudson's slider improved years after his and Sale's held its whiffs, and deGrom and Alcántara both widened their pitch mix on return. Better fastball traits also did not guarantee more swings and misses (Cole, Ohtani, deGrom, Alcántara, Sale). **Context matters too:** comparing starts with relief appearances, or April with a full season, can make a pitcher look healthier or weaker than he is. Ashby and Crochet also show opposite role changes: the reliever simplified his arsenal, the new starter expanded his. Hudson, another starter turned reliever, simplified like Ashby. Sale, who went from reliever to starter early in his career, narrowed his arsenal after surgery, toward his slider.

## Hitters

For hitters, the method changes in a few ways:

- **Different rows for different stats.** Exit velocity, launch angle, hard-hit rate (95+ mph), barrel rate, and batted-ball type use only balls in play. Whiff rate uses all swings, chase rate uses swings on pitches outside the strike zone (Statcast zones 11–14), and bat speed uses only swings Statcast tracked (2023 onward).
- **The pitch columns describe the pitcher he faced**, not the hitter, so they are used only to group (pitch type faced, pitcher's throwing hand).
- **Regular season only.** All of the hitting data is regular season.
- **Sprint speed** (feet per second on a hitter's fastest runs) and home-to-first time come from Baseball Savant's leaderboard. Its sample size is the number of competitive runs in a season.

### Shohei Ohtani — hitting

Ohtani hit in every season from 2018 to 2026, including 2019 and 2024, when he did not pitch. Crimson on the charts marks seasons with an injury (2018, 2020, 2023, 2026).

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Batted balls |
|---|---|---|---|---|---|---|
| 2018 | 92.6 | 12.3 | 51.1% | 16.0% | 22 | 225 |
| 2019 | 92.8 | 6.7 | 47.1% | 12.2% | 18 | 278 |
| 2020 | 89.1 | 9.2 | 42.7% | 10.7% | 7 | 103 |
| 2021 | 92.9 | 16.3 | 53.4% | 22.3% | 46 | 348 |
| 2022 | 92.7 | 11.7 | 49.8% | 16.8% | 34 | 427 |
| 2023 | 94.4 | 13.2 | 54.1% | 19.6% | 44 | 356 |
| 2024 | 95.7 | 16.0 | 60.1% | 21.5% | 54 | 479 |
| 2025 | 94.9 | 14.9 | 58.7% | 23.5% | 55 | 425 |
| 2026 | 93.3 | 12.3 | 52.1% | 16.2% | 30 | 372 |

- **His contact peaked in 2024**, his first season as a hitter only after elbow surgery: 95.7 mph exit velocity and a 60.1% hard-hit rate, both career bests. His other hitter-only season, 2019, was nothing like it, so not pitching does not by itself explain 2024.
- **Barrels, not exit velocity, tracked his home runs.** His exit velocity barely changed from 2021 (92.9 mph, 46 home runs) to 2022 (92.7, 34). His four 44–55 home run seasons all had barrel rates near or above 20%.
- **In 2019 and 2020 he hit the ball on the ground.** In his first season back from Tommy John surgery, about half his batted balls were grounders (49.6%) and only 18.0% were fly balls, giving a 6.7° launch angle and his lowest barrel rates. In 2021 his fly ball rate nearly doubled (34.6%), and his barrel rate jumped to 22.3%.
- **His bat held up through his 2023 elbow tear.** His exit velocity was about 97 mph in June and July and still 95.8 in August, the month of the tear, while his fastball velocity as a pitcher was falling. He never went on the injured list for the tear; his only 2023 stint, in mid-September, was for an oblique. The elbow injury showed up on the mound, not at the plate.
- **After his June 2026 knee injury, he missed more but hit just as hard.** Compared with before June 11, his exit velocity (93.4 → 93.3 mph), hard-hit rate (52.5% → 51.8%), and chase rate (29.5% → 30.6%) barely changed, but his whiff rate rose from 24.9% to 32.3%. The rise came against fastballs (18.4% → 26.1%) and breaking balls (30.6% → 38.7%), not offspeed pitches (35.2% → 37.6%).
- **The extra misses did not come from a slower bat.** His bat speed was 72.9 mph before June 11 and 73.2 after. Across seasons, though, it declined every year (75.5 in 2023, 74.7, 74.0, 73.0 in 2026) while his swing length stayed about 7.8 feet, which fits aging more than any one injury.
- **His 59 steals in 2024 did not come from extra speed.** His sprint speed stayed between 27.7 and 28.8 ft/s in every season from 2018 to 2026, and in 2024 it was 28.1, about the same as 2023 (27.8). What changed was how often and how well he ran: from 20 steals in 26 attempts in 2023 to 59 in 63 in 2024 (77% → 94% success). 2024 was also a season he did not pitch, but 2019, his other hitter-only season, had just 15 attempts, so not pitching does not explain it alone. Leaguewide rule changes (bigger bases, limits on pickoff throws) made stealing easier, but they started in 2023, a year before his jump, so they do not explain 2024 alone. His 2026 sprint speed (27.7) was his lowest, but only slightly, and his home-to-first time slowed steadily from 4.04 to 4.24 seconds, which fits aging more than any one injury.
- **Left-handed pitchers lowered his contact, not his contact rate.** Against lefties his exit velocity was 2–6 mph lower every season, but his whiff rate showed no consistent difference. He also faces more lefties now (about 28% of batted balls in 2018, about 35–40% since 2021).
- **His power years came with more misses on breaking balls.** His breaking-ball whiff rate was highest in 2021 (39.2%) and 2025 (40.9%), two of his biggest home run seasons. Against offspeed pitches he improved from 43.6% whiffs as a rookie to 26.8% in 2024.
- **No sign that pitching hurt his hitting the same day.** In his two-way seasons, he hit the ball just as hard on days he pitched (93.7 mph vs. 93.3) and whiffed less (24.4% vs. 30.0%). That may reflect facing more starters and fewer relievers on those days, and the sample is small (234 batted balls; in 2018 he rarely batted when he pitched). Whether hitting helps his pitching cannot be tested cleanly, since after 2018 he almost never pitched without also hitting.

![Ohtani exit velocity by season](shohei-ohtani-analysis/batting_analysis/ohtani_exit_velo_by_season.png)
![Ohtani exit velocity by month in 2023 and 2026](shohei-ohtani-analysis/batting_analysis/ohtani_exit_velo_by_month.png)
![Ohtani hard-hit rate by season](shohei-ohtani-analysis/batting_analysis/ohtani_hardhit_by_season.png)
![Ohtani barrel rate by season](shohei-ohtani-analysis/batting_analysis/ohtani_barrelrate_by_season.png)

### Ronald Acuña Jr. — hitting (right ACL tear 2021, left ACL tear 2024, Achilles 2025, two left hamstring strains 2026)

Acuña tore the ACL in his right knee in July 2021 and in his left knee in May 2024; both ended his season. He was limited by an Achilles injury in 2025 and went on the injured list twice with a left hamstring strain in 2026 (May 3–18 and June 10–July 27). Only 2019 and 2023 were close to full, healthy seasons. Crimson on the charts marks 2021, 2024, 2025, and 2026.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) |
|---|---|---|---|---|---|---|---|---|
| 2018 | 90.8 | 12.9 | 46.6% | 13.4% | 26 | 25.7% | 23.6% | 29.6 |
| 2019 | 90.6 | 14.1 | 47.4% | 15.0% | 41 | 26.0% | 24.0% | 29.3 |
| 2020 | 92.3 | 18.1 | 56.0% | 16.0% | 14 | 28.7% | 20.0% | 29.1 |
| 2021 | 93.8 | 18.2 | 54.8% | 20.3% | 24 | 25.0% | 20.8% | 29.4 |
| 2022 | 91.2 | 10.8 | 49.7% | 12.8% | 15 | 23.1% | 24.4% | 28.5 |
| 2023 | 94.7 | 7.4 | 55.2% | 15.3% | 41 | 17.0% | 22.7% | 28.0 |
| 2024 | 92.2 | 8.6 | 48.2% | 9.4% | 4 | 24.7% | 21.5% | 27.7 |
| 2025 | 92.7 | 13.4 | 52.5% | 15.7% | 21 | 27.2% | 23.2% | 27.9 |
| 2026 | 89.6 | 15.7 | 43.5% | 13.0% | 20 | 25.8% | 28.6% | 27.2 |

- **His speed dropped in steps after injuries.** His sprint speed held at 29.1–29.6 ft/s through 2021, fell to 28.5 and 28.0 after the first ACL tear, sat near 27.7–27.9 around the second, and reached a career-low 27.2 in 2026, the year of his hamstring strains. His home-to-first time slowed from 4.10 to 4.47 seconds. Age (20 to 28) also plays a part.
- **His best power came just before the first ACL tear.** In 2021 he had his highest barrel rate (20.3%) and his fewest ground balls (31.8%).
- **His first season back from the first ACL tear was much flatter.** In 2022 his ground-ball rate jumped from 31.8% to 47.7%, his launch angle fell from 18.2° to 10.8°, and his barrel rate fell to 12.8%. Ohtani showed the same pattern in his first season back from Tommy John surgery (2019).
- **2023, his MVP season, was built on contact.** He had his highest exit velocity (94.7 mph) and by far his lowest whiff rate (17.0%), including just 12.3% against fastballs, while still hitting many ground balls (48.8%) and almost no pop-ups (2.7%).
- **His 2023 and 2025 barrel rates were almost the same (15.3% and 15.7%) for different reasons**: in 2023 he hit the ball harder but lower; in 2025 he hit more fly balls (29.7% vs. 22.4%) with less exit velocity.
- **2026 was his weakest contact season.** His exit velocity (89.6 mph) and hard-hit rate (43.5%) were career lows, and his chase rate (28.6%) was a career high. By month, he was below his career norm even in his best healthy month (August, 90.6 mph), and few batted balls in June and July line up with his second injured-list stint.
- **After his first 2026 hamstring injury, he chased more but did not miss more.** His chase rate rose from 25.3% before May 3 to 30.3% after (604 pitches before, 1,271 after), while his whiff rate barely moved (25.6% → 25.9%). That is the opposite of Ohtani's 2026, when his whiff rate rose but his chase rate did not.
- **His swing slowed and got slightly longer.** His bat speed fell every season from 74.8 mph (2023) to 73.2 (2026), with the biggest drop in the hamstring year, while his swing length rose from 7.3 to 7.5 feet.
- **Offspeed pitches became a weak spot after the second ACL tear.** His whiff rate against changeups and splitters was 40.4% in 2025 and 31.5% in 2026, compared with about 23–25% in most earlier seasons. Offspeed is his smallest pitch group, so these rates move more from year to year.
- **His platoon split is not consistent.** As a right-handed hitter he hit left-handed pitchers harder in 2022 and 2023, but softer from 2024 to 2026 (87.3 vs. 90.5 mph in 2026). His samples against lefties are small (18–106 batted balls per season).

![Acuña exit velocity by season](ronald-acuna-jr-analysis/acunajr_exit_velo_by_season.png)
![Acuña hard-hit rate by season](ronald-acuna-jr-analysis/acunajr_hardhit_by_season.png)
![Acuña barrel rate by season](ronald-acuna-jr-analysis/acunajr_barrelrate_by_season.png)
![Acuña sprint speed by season](ronald-acuna-jr-analysis/acunajr_sprint_speed_by_season.png)

### Mike Trout — hitting (thumb 2017, wrist 2018, foot surgery 2019, calf 2021, back 2022, hamate 2023, meniscus 2024, knee 2025, hamstring 2026)

Trout's data covers his whole career (2011–2026, 33,853 pitches). Whiff and chase rates use every season; exit velocity, launch angle, and sprint speed start in 2015, Statcast's first season. He has had an injury in every season since 2017. Most were in-season injured-list stints; the 2019 foot surgery came in September. Crimson on the charts marks 2017–2019 and 2021–2026.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2015 | 92.9 | 14.0 | 48.6% | 16.4% | 41 | 20.0% | 22.5% | 29.6 | 417 |
| 2016 | 90.9 | 13.8 | 40.3% | 14.4% | 29 | 18.5% | 21.6% | 28.9 | 403 |
| 2017 | 88.8 | 18.0 | 40.5% | 13.3% | 33 | 16.7% | 18.9% | 29.3 | 316 |
| 2018 | 91.2 | 18.6 | 46.2% | 16.5% | 39 | 16.1% | 18.1% | 29.2 | 351 |
| 2019 | 90.9 | 22.2 | 43.8% | 18.9% | 45 | 17.8% | 17.9% | 29.2 | 349 |
| 2020 | 93.7 | 23.1 | 55.1% | 15.0% | 17 | 17.9% | 14.5% | 28.8 | 144 |
| 2021 | 91.9 | 12.8 | 52.6% | 18.4% | 8 | 26.2% | 17.6% | 29.2 | 75 |
| 2022 | 91.6 | 24.6 | 51.0% | 19.7% | 40 | 27.1% | 22.6% | 29.3 | 300 |
| 2023 | 91.9 | 19.3 | 51.9% | 16.0% | 18 | 24.6% | 19.6% | 29.5 | 206 |
| 2024 | 89.2 | 25.2 | 41.5% | 17.1% | 10 | 17.2% | 18.6% | 28.9 | 82 |
| 2025 | 90.9 | 17.5 | 49.3% | 15.8% | 26 | 27.0% | 20.8% | 27.9 | 283 |
| 2026 | 90.1 | 17.4 | 46.3% | 16.0% | 22 | 22.9% | 20.7% | 28.6 | 349 |

- **His whiff rate jumped after 2020 and has not fully come back.** From 2011 to 2020 he missed on 16–20% of swings. From 2021 on it was 24.6–27.1% in every season with a full sample, easing to 22.9% in 2026. (2024's 17.2% comes from only 244 swings.)
- **The misses came mostly against breaking balls.** His breaking-ball whiff rate was 24–29% in most seasons through 2020 and 36–38% from 2022 on. Against fastballs it rose from 12–17% to 21–23% in 2022, 2023, and 2025, then fell back to 16.4% in 2026.
- **It was a contact problem, not a decisions problem.** His chase rate after 2020 (17.6–22.6%) stayed in the same range as before, so he was not swinging at worse pitches; he was missing more of the ones he swung at. That is closer to Ohtani's 2026 than to Acuña's.
- **The whiff jump started against right-handers.** In 2021–2023 his whiff rate was 26–29% against righties but about 21% against lefties. By 2025 it had reached lefties too (27.9%).
- **He usually hit right-handers harder, which is unusual for a right-handed hitter.** His exit velocity was higher against righties in most seasons, by as much as 6 mph in 2019 (92.7 vs. 86.5). He hit lefties harder only in 2016 and 2025.
- **His swing got more and more uppercut, then flattened after the knee injuries.** His ground-ball rate fell from 46.4% (2012) to 25.4% (2019), and his fly-ball rate peaked at 44.7% in 2022, when he hit 40 home runs on just 300 batted balls with a career-high 19.7% barrel rate. After his 2024 meniscus tear, his ground-ball rate returned to 34–36% and his launch angle fell from 25.2° to about 17.5°. Ohtani (2019) and Acuña (2022) showed the same flattening in their first seasons back from major injuries.
- **His barrel rate held up even as his exit velocity drifted.** It stayed between 15.0% and 19.7% every season from 2018 to 2026. His home run totals followed his playing time more than his power.
- **His speed held for years, then dropped.** His sprint speed stayed between 28.8 and 29.6 ft/s from 2015 through 2024, despite the injuries, then fell to 27.9 in 2025 (the season after his meniscus tear) and 28.6 in 2026. His home-to-first time slowed from 4.20 to 4.50 seconds. That is a later and smaller decline than Acuña's.
- **After his June 2026 hamstring injury, his contact and discipline both slipped.** He missed about three weeks and played 68 games after returning. Compared with before June 18, his exit velocity fell from 91.2 to 88.8 mph, his whiff rate rose from 20.6% to 25.2%, and his chase rate rose from 19.3% to 22.1%. The two samples are about the same size (545 and 539 swings). He had 17 home runs before the injury and 5 after.
- **Compared with his healthy seasons, the exit velocity and chase changes stand out.** In 2015 and 2016, split at the same date, his exit velocity held steady or rose slightly after mid-June, his whiff rate rose 3–5 points, and his chase rate fell 3–5 points. So the 2026 rise in whiffs matches his usual second-half pattern, but the drop in exit velocity and the rise in chase do not. Two baseline seasons is a small comparison.
- **His bat speed stayed about 72–73 mph** from 2024 to 2026 (73.2, 71.9, 72.5), with a steady 7.4-foot swing length.

![Trout exit velocity by season](mike-trout-analysis/trout_exit_velo_by_season.png)
![Trout hard-hit rate by season](mike-trout-analysis/trout_hard_hit_rate_by_season.png)
![Trout barrel rate by season](mike-trout-analysis/trout_barrelrate_by_season.png)
![Trout sprint speed by season](mike-trout-analysis/trout_sprint_speed_by_season.png)

### Yordan Alvarez — hitting (knee surgery 2020, hand 2022, oblique 2023, hand fracture and ankle sprain 2025)

Alvarez debuted in June 2019 and bats left-handed. His knees bothered him through his rookie season, and in August 2020, after missing the start of the season with COVID-19 and playing two games, he had arthroscopic surgery on both knees (a slight patellar tendon tear in the right knee was repaired). He went on the injured list with right hand inflammation in July 2022 and a right oblique strain on June 9, 2023, and sprained his right knee in the final week of 2024 (no injured-list stint). In 2025 he was scratched with right hand pain on May 3; what was first diagnosed as a strain turned out to be a fracture, and he did not return until August 26. A left ankle sprain on September 15 ended his season. In 2026 he won the AL MVP unanimously. Crimson on the charts marks 2020, 2022, 2023, and 2025. He has mostly been a designated hitter, so sprint speed is not analyzed.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Batted balls |
|---|---|---|---|---|---|---|---|---|
| 2019 | 92.2 | 13.4 | 48.4% | 16.7% | 27 | 24.1% | 28.7% | 219 |
| 2020 | 98.6 | 6.3 | 71.4% | 0.0% | 1 | 7.1% | 10.5% | 7 |
| 2021 | 93.0 | 14.0 | 54.2% | 15.9% | 33 | 21.2% | 26.4% | 395 |
| 2022 | 95.2 | 12.2 | 59.8% | 21.0% | 37 | 21.2% | 24.8% | 370 |
| 2023 | 93.1 | 17.0 | 52.2% | 18.0% | 31 | 20.5% | 26.1% | 321 |
| 2024 | 93.0 | 18.1 | 49.7% | 14.5% | 35 | 18.7% | 30.6% | 461 |
| 2025 | 94.7 | 18.3 | 52.9% | 13.8% | 6 | 21.6% | 26.7% | 138 |
| 2026 | 94.4 | 19.0 | 53.8% | 15.9% | 42 | 17.2% | 29.0% | 450 |

- **Knee surgery did not change how he hit the ball.** His batted-ball mix in 2021 was almost identical to 2019 (ground balls 37.6% vs. 38.0%, fly balls 30.8% vs. 30.1%), while his hard-hit rate rose (48.4% → 54.2%) and his whiff rate fell (24.1% → 21.2%). That is unlike Ohtani and Acuña, who both hit far more ground balls in their first seasons back. His surgery was arthroscopic, a less severe repair than a torn ACL or Tommy John surgery.
- **But it took him about two months to get his power back.** Before June 9, 2021, his exit velocity was 90.2 mph (133 batted balls); after, it was 94.5 (262). In 2024, a season without a mid-year injury, split at the same date, his exit velocity did not change (93.0 vs. 92.9), so the early-2021 dip is not a normal spring pattern for him. His full-season average hid it.
- **His best contact season came in a hand-injury year.** In 2022, the year of his July hand stint, he posted career highs in exit velocity (95.2 mph), hard-hit rate (59.8%), and barrel rate (21.0%).
- **He has lifted the ball more every season since 2022.** His ground-ball rate fell from 39.9% to 30.3% (2026), his fly-ball rate rose from 30.5% to 37.6%, and his launch angle rose from 12.2° to 19.0°. The cost was more pop-ups (2.7% → 5–7%) and a lower barrel rate (21.0% in 2022, 13.8–18.0% since), even though his exit velocity stayed around 93–95 mph.
- **In 2025, the broken hand changed where he hit the ball, not how hard.** Before May 3, while playing on what turned out to be a fracture, he hit .210, yet his exit velocity (94.0 mph) was normal for him. What stood out was a 20.1° launch angle and a 10.7% pop-up rate, the highest of any stretch in his career. After returning on August 26, his launch angle was 15.5°, his pop-up rate 1.9%, and his line-drive rate rose from 25.0% to 29.6%, with a 95.7 mph exit velocity. His chase rate also fell (28.0% → 24.7%). Oddly, his bat speed was lower after returning (75.5 → 73.5 mph). The samples are small (84 and 54 batted balls), and about 9 pop-ups drive the before number.
- **He came back from the 2023 oblique strain about the same.** Compared with before June 9, his exit velocity (93.4 → 92.8 mph) and chase rate (26.2% → 26.0%) barely moved and his whiff rate fell (22.1% → 18.9%), on about 416 swings each. In 2021 and 2024, split at the same date, his whiff rate changed by +2.0 and −0.5 points and his chase rate fell about 2.5 points, so the 2023 whiff drop was larger than usual while his usual drop in chase did not happen: two small changes in opposite directions, not a clear injury effect.
- **He has steadily missed less, but chases more.** His whiff rate fell from 24.1% as a rookie to a career-low 17.2% in 2026, while his chase rate rose from 24.8% (2022) to 30.6% (2024) and 29.0% (2026). The 2026 drop came mostly against offspeed pitches (17.9% whiffs, compared with about 23% in 2023–24 and 36.9% in 2025); his fastball whiff rate fell from 16.5% to about 12%.
- **His bat speed barely changed**, from 75.7 mph (2023) to 74.9 (2026), with a steady 7.5–7.6-foot swing: one of the fastest bats of the hitters here (behind Stanton) and the smallest decline. He was 26 to 29 in these seasons, while Ohtani and Trout, whose bat speed fell more, were in their 30s.
- **He usually hit right-handed pitchers harder**, the normal pattern for a left-handed hitter, in five of seven seasons (2020 excluded); the exception was 2024 (94.5 mph against lefties vs. 92.2 against righties). His whiff rate showed no consistent platoon difference, and in 2026 it reached career lows against both (18.2% vs. lefties, 16.8% vs. righties).
- **His MVP season came right after his most injured one.** In 2026 he hit a career-high 42 home runs and led MLB in batting average, on-base percentage, and slugging (.316/.432/.601), with his lowest whiff rate, lowest ground-ball rate, and highest fly-ball rate. His home runs per batted ball (about 9%) were close to 2022 (about 10%); the higher total came mostly from playing a full season.

![Alvarez exit velocity by season](yordan-alvarez-analysis/alvarez_exit_velo_by_season.png)
![Alvarez hard-hit rate by season](yordan-alvarez-analysis/alvarez_hard_hit_rate_by_season.png)
![Alvarez barrel rate by season](yordan-alvarez-analysis/alvarez_barrelrate_by_season.png)

### Bryce Harper — hitting (knee 2017, forearm 2021, elbow ligament tear and broken thumb 2022, Tommy John surgery 2022–23, hamstring and wrist 2024, wrist 2025)

Harper debuted in 2012 and bats left-handed. He hyperextended his left knee in August 2017 (significant bone bruise), had a short injured-list stint for a forearm contusion in 2021 (his second MVP season), and in 2022 hit through a partial tear of his right elbow's UCL before a pitch broke his left thumb on June 25. He had Tommy John surgery in November 2022 and returned on May 2, 2023, 160 days later, the fastest return on record per news reports, and moved from right field to first base. In 2024 he had a brief hamstring stint and played through right wrist pain from May to the end of the season; in 2025 the wrist put him on the injured list from June 6 to 30. In 2026 he played all 162 games. His data covers 2012–2026; exit velocity, launch angle, and sprint speed start in 2015. Crimson on the charts marks 2017 and 2021–2025.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2015 | 91.1 | 14.4 | 48.0% | 12.9% | 42 | 24.8% | 25.4% | 27.7 | 389 |
| 2016 | 88.8 | 15.0 | 36.1% | 7.3% | 24 | 20.9% | 24.3% | 27.3 | 379 |
| 2017 | 90.9 | 14.0 | 42.6% | 11.4% | 29 | 25.1% | 30.7% | 27.7 | 317 |
| 2018 | 90.9 | 14.2 | 45.4% | 11.5% | 34 | 29.0% | 25.1% | 27.5 | 388 |
| 2019 | 91.8 | 13.6 | 45.6% | 14.8% | 35 | 31.9% | 30.0% | 28.3 | 395 |
| 2020 | 90.3 | 14.0 | 50.7% | 17.3% | 13 | 27.4% | 28.1% | 27.8 | 150 |
| 2021 | 91.1 | 12.9 | 49.7% | 18.1% | 35 | 30.8% | 24.8% | 27.8 | 360 |
| 2022 | 91.5 | 11.3 | 47.9% | 12.8% | 18 | 26.7% | 35.1% | 27.6 | 289 |
| 2023 | 91.2 | 8.5 | 46.8% | 15.2% | 21 | 31.3% | 33.2% | 27.6 | 342 |
| 2024 | 91.0 | 13.4 | 48.2% | 10.6% | 30 | 25.0% | 33.5% | 27.4 | 413 |
| 2025 | 91.0 | 11.4 | 47.5% | 12.3% | 27 | 28.9% | 35.4% | 27.0 | 383 |
| 2026 | 89.7 | 12.7 | 42.8% | 10.3% | 29 | 28.5% | 32.4% | 27.2 | 436 |

- **His exit velocity barely moved through years of injuries.** It stayed between 90.3 and 91.8 mph in every season from 2015 to 2025, through the knee, the torn UCL, Tommy John surgery, and the wrist. The only dips came in 2016 (88.8, with no injured-list stint) and 2026 (89.7).
- **Only missed games lowered his power.** He hit at least 20 home runs in every season except three shortened ones: 2014 (100 games, thumb), 2020 (the 60-game season), and 2022 (99 games, broken thumb). His home runs tracked barrels and playing time; his 35-homer seasons (2019, 2021) had his highest barrel rates.
- **He was back on the field 160 days after Tommy John surgery, but his swing took about three months to return.** His 2023 exit velocity (91.2 mph) was normal, but his launch angle (8.5°) was the lowest of his career, with his most ground balls since 2014 (45.3%) and fewest fly balls since 2015 (22.8%). By month, May was his worst (89.8 mph, 5.0° launch angle, 36.9% whiffs) and August his best (93.6 mph, 12.9°, 27.1%). In 2024 his ground-ball rate fell to a career-low 38.6%. Ohtani (2019) and Acuña (2022) showed the same flattening after major surgery; Harper's was milder and lasted one season.
- **He has chased far more since the 2022 elbow injury.** His chase rate was 25.4% and 24.8% in his MVP seasons (2015, 2021), then 32–35% in every season since 2022, with a career-high 35.4% in 2025. It began in the season of the UCL tear but continued well after he recovered, so age or approach may also play a part.
- **Playing through wrist pain in 2024 did not show up in his swing.** Compared with April, from May to September his bat speed was higher (71.5 → 72.6 mph), his exit velocity higher (89.9 → 91.2 mph), and his whiff rate much lower (31.8% → 23.5%). A slow April, rather than the wrist, likely explains the gap, and April is a small sample (74 batted balls).
- **After the 2025 wrist stint, he missed less but chased more and hit the ball lower.** Before June 6, playing with pain, his whiff rate was 32.7%; after returning June 30 it was 27.7%, with the same bat speed (72.4 vs. 72.3 mph) and exit velocity (90.8 vs. 91.0 mph). But his chase rate rose (32.3% → 36.5%), his launch angle fell (15.1° → 10.3°), and his ground-ball rate jumped (36.3% → 45.9%). The before sample is small (91 batted balls) and includes a late-May hit-by-pitch on his elbow.
- **His whiffs follow his approach more than his injuries.** Breaking balls have always been his weak spot (30–50% whiffs), peaking at 49.5% in 2019 as his power rose. His breaking-ball whiff rate after surgery (38.8% in 2023) was within his normal range, and in the 2024 wrist season his fastball whiff rate (17.7%) was his lowest since 2017.
- **His bat speed held steady after 2023**, at 72.3–72.4 mph in 2024–2026, with one of the three shortest swings of the hitters here (7.2–7.3 feet, with Story's and Correa's). His 2023 figure (73.7) covers only the second half, after tracking began.
- **He has always hit right-handed pitchers harder, and lefties are now his problem.** Against righties his exit velocity was higher in every season from 2016 on (the biggest gap was 2021, his MVP season: 93.1 vs. 85.9 mph), and he whiffed more against lefties in most seasons. Against lefties his exit velocity fell three straight years (90.4 → 89.0 → 87.1 mph, 2024–2026) while it held at 91–92 against righties.
- **His 2026 decline came in the second half.** His hard-hit rate was 42–58% from April to June (57.9% in June), then 33–44% from July to September, starting before the knee soreness that kept him at designated hitter in August. Playing all 162 games at age 33 may play a part; the data cannot show the cause.
- **His speed held for a decade.** His sprint speed stayed between 27.0 and 28.3 ft/s from 2015 to 2026, with no dip after the 2017 knee injury or 2024 hamstring strain. The small decline in 2025–26 (27.0–27.2) and slower home-to-first times (about 4.3 → 4.5 seconds) came at ages 32–33 and fit aging more than injury. His injuries were mostly to his arms and hands, not his legs. He stole 159 bases over 15 seasons on roughly league-average speed.

![Harper exit velocity by season](bryce-harper-analysis/batting_analysis/harper_exit_velo_by_season.png)
![Harper hard-hit rate by season](bryce-harper-analysis/batting_analysis/harper_hard_hit_rate_by_season.png)
![Harper barrel rate by season](bryce-harper-analysis/batting_analysis/harper_barrelrate_by_season.png)
![Harper sprint speed by season](bryce-harper-analysis/batting_analysis/harper_sprint_speed_by_season.png)

### Cal Raleigh — hitting (oblique strain 2026)

Raleigh is a switch-hitting catcher who debuted in July 2021. In 2025 he hit 60 home runs with 125 RBI, finished second in AL MVP voting, and helped the Mariners reach Game 7 of the ALCS. In 2026 he struggled from Opening Day, sat out May 2–4 with soreness in his right side, played through it for nearly two weeks, and on May 14 went on the injured list for the first time in his career with a right oblique strain, batting .161 with 7 home runs at the time. He returned on June 16 and finished with 23 home runs. On October 3, 2026, after the season, he had left shoulder acromioclavicular (AC) debridement surgery; he had hinted late in the season at persistent discomfort but was never on the injury report for it, so when it began affecting him is unknown (per news reports). Crimson marks 2026. As a catcher he rarely runs, so sprint speed is not analyzed.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Batted balls |
|---|---|---|---|---|---|---|---|---|
| 2021 | 88.0 | 17.0 | 35.2% | 6.8% | 2 | 31.6% | 43.5% | 88 |
| 2022 | 90.9 | 22.5 | 43.5% | 15.4% | 27 | 29.3% | 31.1% | 253 |
| 2023 | 89.5 | 20.3 | 41.0% | 12.6% | 30 | 28.1% | 31.3% | 355 |
| 2024 | 91.0 | 21.2 | 48.1% | 15.4% | 34 | 28.0% | 32.8% | 375 |
| 2025 | 91.3 | 25.2 | 49.6% | 19.5% | 60 | 28.7% | 31.8% | 411 |
| 2026 | 90.1 | 25.4 | 39.9% | 14.1% | 23 | 29.9% | 35.9% | 291 |

- **He built steadily to his 60-homer season.** From 2023 to 2025 his exit velocity rose from 89.5 to 91.3 mph, his hard-hit rate from 41.0% to 49.6%, and his barrel rate from 12.6% to 19.5%; his home runs followed his barrels (34 to 60).
- **His 2026 decline was in contact quality, not swing shape.** His hard-hit rate fell almost 10 points (49.6% → 39.9%) and his barrel rate to 14.1%, but his launch angle (25.4°), bat speed (72.6 mph, down 0.5), and whiff rate (29.9%) barely changed. His chase rate rose to 35.9%, his highest since his rookie half-season. Part of the drop may be a return toward normal after a career year: his 2026 barrel rate was close to his 2022–2024 level (12.6–15.4%).
- **His slump began before the injury.** In April, before any reported soreness, his hard-hit rate was already 34.6%, while his bat speed (72.7 mph), whiff rate (24.9%), and chase rate (32.3%) were normal. He hit six home runs from April 20 to 27, then went hitless from May 1 to May 11 as the soreness set in.
- **Playing through the strain affected his swing and decisions.** In May his chase rate jumped to 49.0% and his bat speed fell to 71.4 mph, his lowest of the year, and June (as he returned) was still weak. These months are small samples (20 and 28 batted balls).
- **After the injured-list stint he was his 2025 self again.** Compared with before May 14, his exit velocity rose from 87.5 to 91.7 mph (above his 2025 average), his line-drive rate from 13.2% to 20.0%, and his chase rate fell from 37.9% to 34.8%. He hit about 16 of his 23 home runs after returning, and August was his best month (94.9 mph, 54.7% hard-hit).
- **That recovery was unusual for him.** In his three healthy seasons (2023–2025), split at the same date, his exit velocity changed by −5.1 to +1.6 mph after mid-May (in 2024 he started hot and cooled off) and his chase rate always rose (+2.6 to +5.2 points). In 2026 his exit velocity jumped 4.2 mph and his chase rate fell 3.1 points. His rising launch angle after mid-May (+3.6°) matched his usual pattern.
- **Fastballs gave him more trouble in 2026.** His whiff rate against fastballs rose from 21.6% to 25.8%, his highest since 2021, while his breaking-ball whiff rate improved (40.5% → 36.4%) and his offspeed whiff rate rose (30.6% → 34.2%).
- **The decline came mostly from his left-handed side.** Batting left (against right-handed pitchers, about two-thirds of his batted balls), his exit velocity fell from 91.1 to 89.6 mph; batting right it held (91.6 → 91.0), though his right-handed whiff rate has risen three straight years (28.8% → 31.9% → 33.3%). His strain was on his right side, which faces the pitcher when he bats left-handed; that could connect, but the data cannot show it, and his left shoulder, operated on after the season, adds another possible factor of unknown timing.
- **He did not flatten out.** He is an extreme fly-ball hitter (35–43% fly balls, 25–32% ground balls), and 2026 had his most fly balls (43.3%) and fewest line drives (17.5%), more soft fly balls rather than more grounders. Like Alvarez after his 2023 oblique strain, he showed none of the flattening seen after Ohtani's, Acuña's, and Harper's major surgeries.
- **He has one of the longest swings of the hitters here** (7.7–7.8 feet, behind Judge and Stanton), with bat speed steady at 72.6–73.4 mph, which fits his combination of high power and high whiff rates (28–30% every season).

![Raleigh exit velocity by season](cal-raleigh-analysis/cal_raleigh_exit_velo_by_season.png)
![Raleigh hard-hit rate by season](cal-raleigh-analysis/cal_raleigh_hard_hit_rate_by_season.png)
![Raleigh barrel rate by season](cal-raleigh-analysis/cal_raleigh_barrelrate_by_season.png)

### Aaron Judge — hitting (oblique 2016 and 2019, wrist fracture 2018, calf 2020, hip and toe 2023, flexor strain 2025, rib stress fracture and calf 2026)

Judge debuted in August 2016 and bats right-handed. He went on the injured list in seven of his eleven seasons: a right oblique strain that ended his 2016, a right wrist fracture (July 27 – September 14, 2018), a left oblique strain (April 21 – June 21, 2019), two right calf strains in the 60-game 2020 season, a right hip strain (April 28 – May 9, 2023) and a right great toe sprain (June 4 – July 28, 2023), a right flexor strain in his elbow (July 26 – August 5, 2025), and in 2026 a right rib stress fracture (June 2 – September 7) followed by a right calf strain on September 17. He also missed about ten days in July 2021 with COVID-19, which is not counted as an injury. He won the AL MVP in 2022, when he hit an AL-record 62 home runs, and again in 2024 and 2025 (via Baseball Reference). Crimson marks 2016, 2018–2020, 2023, 2025, and 2026. His games and home runs match Baseball Reference in every season, except two games in which he did not bat. Like Alvarez and Raleigh, he is not a speed player, so sprint speed is not analyzed.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Batted balls |
|---|---|---|---|---|---|---|---|---|
| 2016 | 95.1 | 20.6 | 58.1% | 11.6% | 4 | 40.3% | 31.5% | 43 |
| 2017 | 95.0 | 15.8 | 55.0% | 25.7% | 52 | 32.5% | 22.9% | 337 |
| 2018 | 94.7 | 12.4 | 54.1% | 16.2% | 27 | 34.2% | 21.0% | 266 |
| 2019 | 96.0 | 11.6 | 58.4% | 20.2% | 27 | 35.0% | 22.5% | 238 |
| 2020 | 92.2 | 15.8 | 40.6% | 11.6% | 9 | 32.5% | 23.3% | 67 |
| 2021 | 95.8 | 11.6 | 57.9% | 17.6% | 39 | 26.8% | 23.7% | 394 |
| 2022 | 95.9 | 14.9 | 61.8% | 26.5% | 62 | 27.8% | 22.9% | 398 |
| 2023 | 97.6 | 20.4 | 64.2% | 27.5% | 37 | 33.5% | 19.4% | 239 |
| 2024 | 96.2 | 19.0 | 61.0% | 26.9% | 58 | 28.8% | 18.8% | 388 |
| 2025 | 95.4 | 19.1 | 58.2% | 24.7% | 53 | 32.4% | 22.5% | 387 |
| 2026 | 94.0 | 15.0 | 57.5% | 20.9% | 18 | 30.7% | 26.4% | 153 |

- **He hit the ball hard through nearly every injury.** His hard-hit rate was 54–64% in every season except 2020 (40.6%, on 67 batted balls during the two calf strains), and his exit velocity stayed between 94.0 and 97.6 mph. His best contact season, 2023 (97.6 mph, 64.2% hard-hit, 27.5% barrels), was also a toe-injury year.
- **He changed his batted-ball profile around 2022.** From 2018 to 2021 he hit 39–42% ground balls and 26–30% fly balls; from 2022 to 2025 that flipped to 38–41% fly balls and 30–34% ground balls. His barrel rate rose from 16–20% to 25–27%, and his three biggest home run seasons followed (62, 58, and 53). Pop-ups rose too, from 2–3% (2018–2022) to about 4–6.5% since 2023.
- **His whiff rate fell from 2021 on, and rose in his injury seasons.** He missed on 32–35% of swings from 2017 to 2020, then 26.8–28.8% in 2021, 2022, and 2024, but 33.5% in 2023 and 32.4% in 2025. Breaking balls drove it: his breaking-ball whiff rate fell from 43–52% (2017–2020) to 35–37% (2021–2022), then rose to about 42.5% in both 2023 and 2025. His healthy 2017 (32.5%) shows his early whiff rates were high either way.
- **His chase rate is low and steady,** about 19–24% in nearly every season, with lows of 18.8% (2024) and 19.4% (2023).
- **He came back from the toe and elbow injuries as good or better.** After returning from the toe sprain on July 28, 2023, his exit velocity rose (97.2 → 98.1 mph) and his whiff (34.7% → 32.3%) and chase rates (20.2% → 18.7%) fell, on about 115–125 batted balls each. After the 2025 flexor strain, his exit velocity rose (95.1 → 96.1 mph), his chase rate fell (24.0% → 19.8%), and his bat speed held (74.8 vs. 74.6 mph). In both seasons this matches his usual second-half improvement, so the injuries did not show up in his hitting after he returned.
- **2026 was different, before and after the rib fracture.** His chase rate was already 25.8% before June 2, above his usual range. After returning on September 7, his exit velocity fell (94.1 → 93.1 mph), his whiff rate rose (30.1% → 36.7%), and his chase rate rose (25.8% → 33.3%), while his bat speed did not drop (74.1 → 74.9 mph). In his healthy 2017, 2022, and 2024, split at the same dates, his exit velocity rose 0.9–2.0 mph and his chase rate fell 4.1–5.8 points by September, so the 2026 drops in contact and discipline are unusual for him; his whiff rate change (−2.4 to +6.8 in healthy years) is not. The "after" sample is only 10 batted balls and 49 swings. The rib fracture was his only injury to his torso, but the data cannot show that it caused the change.
- **His 2026 season was flatter and weaker overall.** His launch angle fell to 15.0° (from about 19° in 2023–2025), with 37.9% ground balls and 32.7% fly balls, and he hit .241 with 18 home runs in 66 games and a 140 OPS+, compared with 210–225 in 2022–2025 (via Baseball Reference). His 2026 misses came against fastballs (23.8% whiffs, up from 19.4% in 2024), not breaking balls (34.3%, his lowest), the same pattern as Raleigh's 2026.
- **His bat speed peaked at 75.7 mph in 2024**, tied with Alvarez's peak and behind only Stanton among the hitters here, then fell to 74.7 (2025) and 74.2 (2026), at ages 33 and 34. His swing is the second-longest of the hitters here (8.0–8.1 feet, behind Stanton), which fits his combination of elite hard contact and high whiff rates.
- **His platoon split reversed.** From 2016 to 2018 he hit right-handed pitchers harder, which is unusual for a right-handed hitter; from 2021 on he hit left-handers harder every season (97.3 vs. 94.9 mph in 2025). But he has missed more against lefties since 2024 (31.1%, 34.1%, and 35.2% whiffs vs. 28.0%, 31.9%, and 29.1% against righties), so he hits them harder when he connects but connects less often.

![Judge exit velocity by season](aaron-judge-analysis/judge_exit_velo_by_season.png)
![Judge hard-hit rate by season](aaron-judge-analysis/judge_hard_hit_rate_by_season.png)
![Judge barrel rate by season](aaron-judge-analysis/judge_barrelrate_by_season.png)
![Judge whiff rate by season](aaron-judge-analysis/judge_whiffrate_by_season.png)

### Giancarlo Stanton — hitting (knee surgery 2012, hamstring 2013, face 2014, broken hand 2015, groin 2016, biceps and knee 2019, hamstring 2020, quad 2021, calf and Achilles 2022, hamstring 2023 and 2024, both elbows 2025, calf 2026)

Stanton debuted with the Marlins in June 2010 as Mike Stanton (he went by Giancarlo from 2012), bats right-handed, and stands 6'5". He won the 2017 NL MVP with 59 home runs and was traded to the Yankees that December. He was hurt in 13 of his 17 seasons: arthroscopic surgery to remove loose bodies from his right knee (July 8 – August 7, 2012, per news reports), a right hamstring strain (April 30 – June 10, 2013), a hit-by-pitch to the face that ended his 2014 on September 11 (no injured-list stint, per news reports), a broken left hand on June 27, 2015 that ended that season, a left groin strain (August 14 – September 6, 2016), a left biceps strain (April 1 – June 18, 2019) followed a week later by a right knee sprain (June 26 – September 18), a left hamstring strain in 2020 (August 9 – September 15), a left quad strain (May 14–28, 2021), a right calf strain (May 25 – June 4, 2022) and left Achilles tendinitis (July 24 – August 25, 2022), left hamstring strains in 2023 (April 16 – June 1) and 2024 (June 23 – July 29), tendinitis in both elbows that kept him out until June 16, 2025, and a right calf strain on April 25, 2026 that ended his season. Only 2010, 2011, 2017, and 2018 were injury-free, and in the Statcast era only 2017 and 2018. Crimson marks 2012–2016 and 2019–2026. His data covers 2010–2026 (29,617 pitches); exit velocity and launch angle start in 2015, and his games and home runs match Baseball Reference in every season. Like Judge, he is not a speed player, so sprint speed is not analyzed.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Batted balls |
|---|---|---|---|---|---|---|---|---|
| 2015 | 96.1 | 15.7 | 52.9% | 24.1% | 27 | 34.2% | 29.4% | 184 |
| 2016 | 93.9 | 13.9 | 47.6% | 15.6% | 27 | 33.3% | 30.9% | 270 |
| 2017 | 92.0 | 11.2 | 45.8% | 17.4% | 59 | 29.5% | 24.3% | 435 |
| 2018 | 93.7 | 11.7 | 50.7% | 15.1% | 38 | 32.2% | 28.7% | 414 |
| 2019 | 92.7 | 7.9 | 47.2% | 25.0% | 3 | 32.5% | 28.7% | 36 |
| 2020 | 91.1 | 8.3 | 51.0% | 18.4% | 4 | 29.3% | 22.3% | 49 |
| 2021 | 95.1 | 10.3 | 55.6% | 15.7% | 35 | 30.0% | 28.1% | 352 |
| 2022 | 95.0 | 10.8 | 52.3% | 19.3% | 31 | 33.9% | 26.6% | 263 |
| 2023 | 93.3 | 12.5 | 48.4% | 15.7% | 24 | 32.4% | 27.2% | 247 |
| 2024 | 94.6 | 14.8 | 55.1% | 20.7% | 27 | 31.7% | 31.0% | 273 |
| 2025 | 94.4 | 17.5 | 55.2% | 22.1% | 24 | 34.8% | 25.5% | 154 |
| 2026 | 94.1 | 21.5 | 44.3% | 18.0% | 3 | 35.3% | 30.3% | 61 |

- **His injuries cost him games more than contact.** His two healthy Statcast seasons had his two lowest full-season exit velocities (92.0 and 93.7 mph), while from 2021 to 2025, injured every year at ages 31–35, his exit velocity was 93.3–95.1 mph and his hard-hit rate reached 55–56% in 2021, 2024, and 2025. What the injuries took was playing time: 435 batted balls in 2017 against 61–352 in every season since 2019.
- **His 59-homer MVP season came from volume and decisions, not harder contact.** In 2017 he had his lowest full-season exit velocity (92.0 mph) and hard-hit rate (45.8%), but his most batted balls (435), his lowest full-season chase rate (24.3%), his lowest full-season whiff rate (29.5%), and his lowest full-season offspeed whiff rate (31.6%).
- **He has the fastest bat of any hitter here, and it held through his mid-30s.** His bat speed was 79.1, 79.6, and 79.0 mph in 2023–2025, faster than any other hitter in this study, at ages 33–35 and through injuries every year. It fell to 77.4 mph in 2026, at 36, on 172 swings. His swing is long too (8.4–8.7 feet). Judge is even taller (6'7") but slower, so size alone does not explain it.
- **He lifted the ball more late in his career, with mixed results.** His launch angle rose from 8–12° (2017–2022) to 14.8° (2024), 17.5° (2025), and 21.5° (2026), and his ground-ball rate fell from 45.5% and 47.0% (2021–2022) to 35.1% (2025) and 29.5% (2026). In 2025 the extra lift paid off: 24 home runs on 154 batted balls (15.6%), his highest rate of the Statcast era, above his 2017 MVP season (13.6%). It also brought some of his highest pop-up rates (11.6%, 11.0%, and 13.1% in 2024–2026; 6–13% across his career), and in 2026 he hit 3 home runs on 61 batted balls. Average launch angle mixes ground balls and pop-ups, so the barrel and home run rates say more than the average does.
- **His whiff rate has been high and steady for his whole career,** 29–35% in every season from 2010 to 2026, without the improvement Judge made from 2021 on. Breaking balls have been his weak spot (40% or more whiffs in every season but 2010 and 2020, peaking at 54.7% in 2026). His fastball whiff rate, 19–27% from 2010 to 2021, rose to 28.1% in 2022 and 29.5% in 2025, his two highest, even though his bat speed was still 79.0 mph; that season he also had his longest swing (8.7 feet) and tendinitis in both elbows, though the data cannot show which, if either, explains it.
- **He came back from the 2024 hamstring strain as usual.** After returning on July 29, his exit velocity (94.3 → 95.0 mph), chase rate (32.1% → 29.3%), and whiff rate (31.1% → 32.8%) changed by about as much as in his healthy 2017 and 2018 split at the same dates (exit velocity +0.8 to +2.5 mph, chase −2.7 to −3.2 points, whiff −5.1 to +1.9), and his bat speed rose (79.3 → 80.1 mph). The samples are 168 and 105 batted balls.
- **After the 2022 Achilles stint, his decisions and contact rate slipped, not his power.** After returning on August 25, his exit velocity (95.1 → 94.6 mph) was within his normal range, but his whiff rate rose 6.0 points (32.1% → 38.1%) and his chase rate 2.7 (25.9% → 28.6%). In 2017 and 2018, split at the same dates, his whiff rate changed by less than 2 points and his chase rate fell 3.2–3.5 points, so the 2022 changes are unusual for him. The "after" sample is 65 batted balls, and the "before" period includes a short calf strain stint. Two leg injuries, two different results.
- **He has a normal platoon split.** As a right-handed hitter he hit left-handed pitchers 1.5–4.0 mph harder in 2015–2018, 2021, 2023, and 2025 (not in 2022, 2024, or 2026). From 2011 to 2014 he also whiffed less against them (24–30% vs. 32–35%); since then that has varied, from 15 points lower in 2023 to even in 2022 and 2025. That is the opposite of Judge, who hit right-handers harder early in his career.

![Stanton exit velocity by season](giancarlo-stanton-analysis/stanton_exit_velo_by_season.png)
![Stanton hard-hit rate by season](giancarlo-stanton-analysis/stanton_hard_hit_rate_by_season.png)
![Stanton barrel rate by season](giancarlo-stanton-analysis/stanton_barrelrate_by_season.png)
![Stanton whiff rate by season](giancarlo-stanton-analysis/stanton_whiffrate_by_season.png)

### Cody Bellinger — hitting (ankle 2017, shoulder surgery after 2020, leg fracture, hamstring, and ribs 2021, knee 2023, ribs and finger 2024, hamstring 2026)

Bellinger bats left-handed and debuted with the Dodgers in April 2017, winning NL Rookie of the Year that season and the NL MVP and a Gold Glove in 2019 (via Baseball Reference). He signed with the Cubs for 2023–2024, was traded to the Yankees in December 2024, and re-signed with them for 2026. His injured-list stints were for a right ankle sprain (August 20–30, 2017); a hairline fracture of his left fibula, first listed as a calf contusion (April 6 – May 29, 2021, per news reports), a left hamstring (June 15–23, 2021), and a left rib fracture (September 21–28, 2021); a left knee contusion from a catch at the wall in Houston (May 16 – June 15, 2023, per news reports); a right rib fracture (April 24 – May 7, 2024) and a left middle finger fracture (July 11–29, 2024); and a left hamstring strain (July 26 – August 23, 2026). He also dislocated his right (non-throwing) shoulder celebrating a home run in Game 7 of the 2020 NLCS, had dislocated it before, and had surgery on November 17, 2020 (per news reports). That came in the postseason, outside this data, so 2020 is not marked, but it came right before his worst seasons. Crimson marks 2017, 2021, 2023, 2024, and 2026. His data covers 2017–2026 (21,371 pitches). His home runs match Baseball Reference in every season, and his games in every season except six (two each in 2018, 2021, and 2022), most likely games in which he did not bat.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2017 | 89.7 | 16.7 | 45.7% | 12.2% | 39 | 30.4% | 23.4% | 28.8 | 334 |
| 2018 | 89.8 | 16.2 | 38.4% | 8.6% | 25 | 27.9% | 24.5% | 28.8 | 402 |
| 2019 | 90.9 | 17.5 | 45.5% | 12.7% | 47 | 21.9% | 23.7% | 28.8 | 450 |
| 2020 | 89.0 | 16.3 | 41.5% | 9.4% | 12 | 21.1% | 27.9% | 28.6 | 168 |
| 2021 | 89.1 | 21.8 | 34.4% | 7.1% | 10 | 27.7% | 30.9% | 28.0 | 223 |
| 2022 | 89.4 | 20.3 | 38.1% | 8.3% | 19 | 24.2% | 31.7% | 28.1 | 359 |
| 2023 | 87.9 | 17.2 | 31.4% | 6.1% | 26 | 18.8% | 31.0% | 28.3 | 423 |
| 2024 | 87.8 | 17.4 | 32.9% | 6.2% | 18 | 20.3% | 32.4% | 28.4 | 432 |
| 2025 | 88.2 | 18.5 | 37.9% | 7.5% | 29 | 15.8% | 30.1% | 28.2 | 505 |
| 2026 | 89.2 | 17.6 | 37.7% | 6.5% | 17 | 18.0% | 30.3% | 27.3 | 411 |

- **He collapsed in the first season after his shoulder surgery, then came back as a different hitter.** His OPS+ went from 167 in his 2019 MVP season to 44 in 2021 and 81 in 2022 (he hit .165 and .210), then back to 139 in 2023 (.307) and 111–122 since (via Baseball Reference). In 2021 nearly everything went wrong at once: his whiff rate rose from 21.1% to 27.7%, his chase rate from 27.9% to 30.9%, his launch angle from 16.3° to 21.8°, and his hard-hit rate fell from 41.5% to 34.4%, in a season that also included the leg fracture, hamstring, and rib injuries.
- **He traded power for contact.** His barrel rate was 12.2% and 12.7% in 2017 and 2019 and 6.1–8.3% in every season since 2021, and his home runs per batted ball fell from about 10–12% to about 4–6%. At the same time his whiff rate fell to 18.8% (2023) and 15.8% (2025), the lowest full season of any hitter here, and his strikeout rate (13.7–15.6% in 2023 and 2025) was lower than in his MVP season (16.3%), via Baseball Reference.
- **Line drives, not power, drove his best averages.** His two .300 seasons had his two highest line-drive rates (29.9% in 2019, 26.4% in 2023), while 2021 had his most fly balls of that period (33.9%) and his most pop-ups (11.2%, tied with 2018). In 2024 his line-drive rate fell to a career-low 21.1% and his average to .266. His exit velocity barely moved through all of it (87.8–90.9 mph in every season), so how he hit the ball changed more than how hard.
- **His swing path recovered before his results did.** His normal launch angle is high (16–17.5° in 2017–2020, compared with Harper's 11–14°), and in 2021–2022 it rose 3–5° above that (21.8° and 20.3°), then returned to 17.2° in 2023, the season he turned it around. Contact came back first and his swing path second; his power never did.
- **He has the slowest bat of the hitters here (matched only by Naylor in 2025–2026), yet almost never misses a fastball.** His bat speed was 67.4–68.7 mph in 2023–2026 (69.0–70.2 counting only his fastest 90% of swings, as Baseball Savant does), about 3–4 mph below Trout, Harper, and Raleigh and 10 below Stanton. Even so, his fastball whiff rate fell from 25.6% in 2021 to 12.9% in 2026, his lowest, and his whiffs dropped against breaking balls (20.0% in 2025) and offspeed pitches (15.2% in 2023) too. Bat tracking starts in 2023, after his collapse, so the data cannot show whether the surgery slowed his bat.
- **He has chased more ever since 2021.** His chase rate was 23–24.5% in 2017–2019 and 30–32% in every season since 2021. Harper's also rose after his 2022 elbow injury and stayed up.
- **His speed dropped a step after the 2021 leg injuries.** His sprint speed was 28.8 ft/s in 2017–2019 and 28.6 in 2020 (no change after the shoulder), 28.0 in 2021, 28.0–28.4 in 2022–2025, and a career-low 27.3 in 2026, the year of his hamstring strain; his home-to-first time slowed from 3.97 seconds (2019) to 4.24 (2021). He was still well above average in his .300 seasons, but faster in his MVP years, so speed does not explain his comeback. He aged from 21 to 30 over these seasons, so part of it is age.
- **After each in-season injury, his contact held up better than in a normal second half.** After his 2023 knee, 2024 finger, and 2026 hamstring stints, his exit velocity rose 0.1–1.3 mph; in his healthy 2019, 2022, and 2025, split at the same dates, it fell 1.7–3.7 mph every time. His whiff rate changes stayed within his healthy range. One possible reason, which the data cannot show, is that the time off worked as rest.
- **After the 2023 knee injury he hit more line drives but chased more.** His line-drive rate rose from 24.1% to 27.3% and his pop-up rate fell from 12.1% to 7.1%, a bigger pop-up drop than in any healthy season (−3.0 to +3.8 points), while his chase rate rose 4.7 points, also more than in any healthy season (−4.7 to +2.6). The "before" sample is 115 batted balls.
- **After the 2024 finger fracture his bat slowed but his contact did not.** His bat speed fell from 68.5 to 65.7 mph (in 2025, split at the same dates, it did not change), but his exit velocity held (87.7 → 87.8 mph) and his whiff rate fell (21.4% → 18.7%). The "before" period includes his April rib fracture stint.
- **He has a normal platoon split, and lefties faded as a problem.** As a left-handed hitter he hit right-handed pitchers harder in most seasons, by as much as 4.2 mph in 2021 (90.4 vs. 86.2), and lefties were a weak spot in 2023–2024 (86.1–86.9 mph), but by 2025–2026 he hit them about as hard (88.2 vs. 88.2 in 2025). His whiff rate was similar against both. That is the opposite of Harper, whose results against lefties kept getting worse.
- **Compared with Harper, his pair:** both are left-handed MVPs who had surgery on the arm side and kept their exit velocity, but Harper's barrel rate stayed at 10–18% after Tommy John surgery while Bellinger's fell by about half after his front-shoulder surgery. Both chased more afterward. Bellinger's power also stayed low in his healthy seasons, so the data cannot tie it to the shoulder alone.

![Bellinger exit velocity by season](cody-bellinger-analysis/bellinger_exit_velo_by_season.png)
![Bellinger hard-hit rate by season](cody-bellinger-analysis/bellinger_hard_hit_rate_by_season.png)
![Bellinger barrel rate by season](cody-bellinger-analysis/bellinger_barrelrate_by_season.png)
![Bellinger whiff rate by season](cody-bellinger-analysis/bellinger_whiffrate_by_season.png)
![Bellinger sprint speed by season](cody-bellinger-analysis/bellinger_sprint_speed_by_season.png)

### Trevor Story — hitting (thumb 2016, shoulder 2017, thumb 2019, elbow 2021, wrist and heel 2022, elbow ligament repair 2023, shoulder dislocation 2024, sports hernia 2026)

Story is a right-handed-hitting shortstop who debuted with the Rockies in 2016, made the All-Star team and won the Silver Slugger in 2018 and 2019, and signed with the Red Sox in March 2022 (via Baseball Reference). His injured-list stints were for a torn ligament in his left thumb that ended his rookie season (July 31, 2016), a left shoulder strain (May 10–23, 2017), a right thumb sprain (June 20 – July 2, 2019), right elbow inflammation after he left a game on May 27, 2021 (May 28 – June 10, per news reports), a right hand injury from a pitch he was hit by while swinging on July 12, 2022, later found to be a hairline fracture near his wrist (July 13 – August 27, per news reports), a left heel contusion that ended his 2022 (September 19), a right elbow ulnar collateral ligament repair that kept him out until August 8, 2023, a left shoulder dislocation (April 6 – September 7, 2024), and a sports hernia (May 15 – August 30, 2026). He also missed a few games with a right elbow strain in September 2018 without an injured-list stint, so 2018 is not marked. Crimson marks 2016, 2017, 2019, and 2021–2024 and 2026. His data covers 2016–2026 (18,836 pitches). His home runs match Baseball Reference in every season, and his games in every season except three (two in 2023, one in 2025), most likely games in which he did not bat. His first six seasons were with Colorado, whose home park, Coors Field, is at high altitude, so his home and road numbers are compared below.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2016 | 91.0 | 18.0 | 44.5% | 13.9% | 27 | 27.4% | 28.4% | 29.6 | 238 |
| 2017 | 89.3 | 19.4 | 38.3% | 10.5% | 24 | 29.7% | 26.7% | 29.3 | 310 |
| 2018 | 91.0 | 15.9 | 46.1% | 12.7% | 37 | 22.8% | 28.4% | 29.6 | 431 |
| 2019 | 91.0 | 17.5 | 46.0% | 8.6% | 35 | 24.7% | 28.6% | 29.2 | 416 |
| 2020 | 90.0 | 20.8 | 41.3% | 8.7% | 11 | 23.4% | 28.3% | 28.9 | 171 |
| 2021 | 90.6 | 17.4 | 42.6% | 9.9% | 24 | 25.5% | 30.3% | 28.6 | 392 |
| 2022 | 88.9 | 17.8 | 40.6% | 11.3% | 16 | 27.6% | 33.1% | 28.4 | 239 |
| 2023 | 87.9 | 15.5 | 39.8% | 9.7% | 3 | 28.6% | 30.6% | 28.8 | 103 |
| 2024 | 86.1 | 18.7 | 29.5% | 6.6% | 2 | 27.7% | 34.9% | 28.1 | 61 |
| 2025 | 91.3 | 14.0 | 47.0% | 9.8% | 25 | 27.2% | 35.2% | 28.6 | 433 |
| 2026 | 86.8 | 14.6 | 36.5% | 5.4% | 5 | 28.8% | 43.4% | 27.8 | 167 |

- **His injuries showed up directly in his contact.** His three weakest contact seasons were injury years: 2023 (87.9 mph, after the elbow repair), 2024 (86.1 mph and a 29.5% hard-hit rate, the shoulder), and 2026 (86.8 mph and a career-low 5.4% barrel rate, the sports hernia). That is unlike Bellinger and Stanton, whose injury seasons did not stand out. In his healthy 2025, after both surgeries, he posted his career-best exit velocity (91.3 mph) and hard-hit rate (47.0%).
- **His swing flattened after the elbow surgery and kept flattening.** His ground-ball rate was 31.8–36.5% from 2016 to 2022, then 39.8% (2023), 43.6% (2025), and 46.1% (2026); his line-drive rate fell from 28–34% in 2016 and 2018–2020 to 20.5% and 20.4% in 2025–2026; and his launch angle was a career-low 14.0° and 14.6°. So his hardest contact, in 2025, came mostly on the ground, and his OPS+ was 104. Ohtani, Acuña, and Harper flattened for one season after surgery and then recovered; Story did not. He was 30 to 33 in these seasons, so age or a change in approach may also play a part.
- **Coors Field inflated his early power.** In 2016, 2018, and 2019 he homered on 11.0–13.4% of his batted balls at home and 5.3–8.7% on the road, with exit velocity only 0.7–1.5 mph higher at home, so the park, not harder contact, made the difference (in 2017, 2020, and 2021 his home and road rates were similar). On the road in 2025 he homered on 6.7% of batted balls, within his Colorado road range, so part of his power decline after 2021 reflects leaving Coors, not only injuries. Adjusted for park, his OPS+ was 120–127 in 2016 and 2018–2020, 102 in 2022, 52 in his first season back from the elbow repair (2023, 43 games), 104 in 2025, and 75 in 2026 (via Baseball Reference).
- **He has chased more every few years.** His chase rate was 26.7–28.6% from 2016 to 2020, then 30.3% (2021), 33.1% (2022), 34.9–35.2% (2024–2025), and 43.4% in 2026, the highest here except Raleigh's 2021 rookie half-season. In 2026 he was already at 43.8% before his injury. His whiff rate was 22.8–24.7% at his best (2018–2019) and 27–29% in every Boston season, and his offspeed whiff rate rose from 21.5–27.8% (2018–2021) to 34.8–40.3% (2024–2026). With Harper and Bellinger, he is the third hitter here who chased more after his injuries, though his rise was gradual.
- **His bat is slow but held steady.** His bat speed was 69.1–69.8 mph in his full tracked seasons (2023, 2025, 2026), or 71.0–71.1 counting only his fastest 90% of swings, among the slowest here with Bellinger and Naylor, with no drop after the shoulder or the hernia. His swing is among the shortest here, with Harper's and Correa's (7.1–7.3 feet). Bat tracking starts after his elbow repair, so his Colorado bat speed is unknown.
- **His speed declined with age more than with any injury.** His sprint speed was 29.2–29.6 ft/s in 2016–2019, 28.1–28.8 in 2021–2025, and a career-low 27.8 in 2026, the hernia season; his home-to-first time slowed steadily from 4.16 to 4.44 seconds. In 2025 he stole a career-high 31 bases at about 1 ft/s slower than as a rookie, so the steals came from running more and better, helped by the 2023 rule changes, not from speed.
- **His 2021 elbow stint showed up in his swing.** After returning on June 10 he hit the ball harder (89.1 → 91.4 mph), but his whiff rate rose 2.8 points and his line-drive rate fell from 29.3% to 21.4%, while in his healthy 2018 and 2025, split at the same dates, his whiff rate fell (−1.6 and −1.8 points) and his line-drive rate rose (about +2 points). The same elbow needed ligament repair after 2022, though the data cannot connect the two. After his 2017 shoulder and 2019 thumb stints, his changes matched his healthy seasons.
- **He came back from the 2026 sports hernia hitting much softer.** His exit velocity fell from 88.3 to 83.9 mph after returning on August 30, while in 2018 and 2025, split at the same dates, it rose (+1.8 and +3.5 mph), and his line-drive rate fell from 22.7% to 15.8%. The "after" sample is 57 batted balls.
- **His platoon advantage faded.** As a right-handed hitter he hit left-handed pitchers harder in every Colorado season but 2020, by as much as 7.3 mph (2016, 56 batted balls); since 2022 he has hit them about the same as or softer than righties.

![Story exit velocity by season](trevor-story-analysis/story_exit_velo_by_season.png)
![Story hard-hit rate by season](trevor-story-analysis/story_hard_hit_rate_by_season.png)
![Story barrel rate by season](trevor-story-analysis/story_barrelrate_by_season.png)
![Story whiff rate by season](trevor-story-analysis/story_whiffrate_by_season.png)
![Story sprint speed by season](trevor-story-analysis/story_sprint_speed_by_season.png)

### Josh Naylor — hitting (ankle fracture 2021, oblique 2023, wrist 2026)

Naylor is a left-handed-hitting first baseman from Mississauga, Ontario, drafted 12th overall by the Marlins in 2015. He was traded to San Diego in 2016, debuted in May 2019, and was traded to Cleveland in 2020, where he hit .308 in 2023 and made the All-Star team with 31 home runs in 2024. Traded to Arizona that December and to Seattle in July 2025, he re-signed with the Mariners for five years and $92.5 million (via Baseball Reference). On June 27, 2021, a collision left him with a closed fracture and dislocation of his right ankle and torn ligaments, which needed surgery (per news reports); he began 2022 on the injured list and returned on April 15, then played through right ankle soreness that summer. He had a right oblique strain (August 1 – September 3, 2023). In 2026 he played all 152 games through a right wrist injury, visibly uncomfortable from June on, with no injured-list stint, and had a triangular fibrocartilage complex (TFCC) repair on October 3 (per news reports). A May 2022 COVID-19 stint is left out. Crimson marks 2021, 2022, 2023, and 2026. His data covers 2019–2026 (12,383 pitches); he sees few pitches for a regular because he swings early in counts. His home runs match Baseball Reference in every season, and his games in every season except two (one each in 2021 and 2025), most likely games in which he did not bat.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2019 | 89.6 | 4.5 | 36.3% | 6.3% | 8 | 20.5% | 30.7% | 26.1 | 190 |
| 2020 | 86.7 | 7.8 | 34.1% | 3.5% | 1 | 13.5% | 27.0% | 27.1 | 85 |
| 2021 | 89.8 | 9.0 | 42.6% | 7.4% | 7 | 19.1% | 35.4% | 26.4 | 188 |
| 2022 | 89.4 | 10.3 | 42.8% | 8.6% | 20 | 18.5% | 33.0% | 25.3 | 372 |
| 2023 | 89.1 | 12.3 | 41.2% | 8.2% | 17 | 17.6% | 39.6% | 25.8 | 389 |
| 2024 | 89.9 | 11.1 | 40.9% | 8.4% | 31 | 20.7% | 32.2% | 25.2 | 461 |
| 2025 | 89.1 | 11.6 | 41.9% | 6.7% | 20 | 20.7% | 37.0% | 24.4 | 464 |
| 2026 | 86.8 | 10.5 | 35.6% | 4.4% | 10 | 15.9% | 37.8% | 24.3 | 517 |

- **Playing through the wrist cost him power, not contact.** In 2026 his exit velocity (86.8 mph), hard-hit rate (35.6%), and barrel rate (4.4%) were the lowest of any full season, his isolated power fell from .168 to .089, and his OPS+ from 129 to 93 (via Baseball Reference). Yet his whiff rate (15.9%) was his lowest in a full season, his fastball whiff rate the lowest of any full season (7.8%), and his strikeout rate 12.2%. His fly-ball rate fell from 26.0% to 21.0% and his line-drive rate rose to 24.6%, and he had 123 singles, fourth in the AL.
- **His contact was weak before the wrist was reported.** His exit velocity was 86.1–87.8 mph in every month from March to July 2026, below every month of 2024, although news reports date his visible discomfort to June. After June 1, his exit velocity fell less than in his healthy 2024 and 2025 split at the same date (−0.8 mph vs. −1.9 and −1.4), while his whiff rate fell 3.9 points (vs. −0.3 and +4.6) and his bat speed slipped 0.5 mph (vs. +0.3 and +0.8). By month his whiff rate went from 20.0% in April to 10.5% in September. That fits a shorter, contact-first swing while hurt, though the data cannot show intent.
- **His bat slowed a year before any reported injury.** His bat speed was 71.0–71.5 mph in 2023–2024 (72.9–73.3 counting his fastest 90% of swings), then 68.6 in 2025 and 67.9 in 2026 (70.9 and 70.1). By month it was 70.3–71.5 throughout 2024 and 67.6–69.6 from the first month of 2025, so the drop came between seasons, not at his July 2025 trade, and his barrel rate followed (8.4% → 6.7% → 4.4%). His swing length held at 7.4–7.6 feet. The data cannot say whether the wrist was already a factor or something else, such as age, was.
- **The ankle fracture showed up in his speed, not his swing.** His contact in 2022, his first season back, matched his healthy level (89.4 mph, 42.8% hard-hit), but his sprint speed fell from 26.1–27.1 ft/s before the injury to 25.3 in 2022 and kept falling to 24.3 in 2026, among the slowest in baseball. Even so, he stole 30 bases in 2025 (caught twice) and 30 in 2026, on jumps and timing helped by the 2023 rule changes rather than speed, and his 218–245 competitive runs a season in 2024–2026 are more than Bellinger or Story, both faster runners, ever logged.
- **He flattened out after the 2023 oblique strain.** After returning on September 3 his exit velocity held (+0.6 mph), but his launch angle fell 7.1° and his ground-ball rate rose from 40.6% to 53.0%, far more than in his healthy 2024 and 2025 split at the same date (+2.6 and +3.4 points). The "after" sample is 82 batted balls. Alvarez and Raleigh showed no such flattening after their oblique strains.
- **He chases a lot but makes contact.** His chase rate was 30.7–39.6% in every season, highest in his .308 season (2023), while his whiff rate stayed at 17.6–20.7% in full seasons and his fastball whiff rate at about 10–13%, so his chasing is part of his approach rather than an injury sign.
- **He has a strong platoon split.** As a left-handed hitter he hit right-handed pitchers harder in every season, by 2.5–7.7 mph outside the short 2020 season, and whiffed more against lefties in most. In 2026 his exit velocity fell 2–3 mph against both, so the decline was his, not the matchups.
- **His teammate Raleigh's 2026 decline looked different.** Both played hurt and had surgery on October 3, but Raleigh lost contact quality and chased more, while Naylor kept making contact and lost power.

![Naylor exit velocity by season](josh-naylor-analysis/naylor_exit_velo_by_season.png)
![Naylor hard-hit rate by season](josh-naylor-analysis/naylor_hard_hit_rate_by_season.png)
![Naylor barrel rate by season](josh-naylor-analysis/naylor_barrelrate_by_season.png)
![Naylor whiff rate by season](josh-naylor-analysis/naylor_whiffrate_by_season.png)
![Naylor sprint speed by season](josh-naylor-analysis/naylor_sprint_speed_by_season.png)

### Carlos Correa — hitting (thumb 2017, back 2018, rib and back 2019, plantar fasciitis 2023, oblique and plantar fasciitis 2024, concussion 2025, ankle tendon surgery 2026)

Correa is a right-handed-hitting infielder from Puerto Rico, drafted first overall by the Astros in 2012. He debuted in June 2015 and won the AL Rookie of the Year award, was an All-Star in 2017, 2021, and 2024, and won a Gold Glove at shortstop in 2021 (via Baseball Reference). He signed with Minnesota in 2022; after the 2022 season, deals with the Giants and Mets fell through over concerns about the right ankle he had surgically repaired in 2014, in the minors, and he re-signed with the Twins, who traded him back to Houston in July 2025, where he moved to third base (per news reports). His injured-list stints were for a torn ligament in his left thumb (July 18 – September 3, 2017), lower back soreness (June 26 – August 10, 2018), a fractured rib (May 29 – July 26, 2019), back discomfort (August 20 – September 17, 2019), a right middle finger contusion (May 6–18, 2022), left foot plantar fasciitis (September 19 – October 2, 2023), a right oblique strain (April 13–29, 2024), right foot plantar fasciitis (July 16 – September 14, 2024), and a concussion (May 16–23, 2025). On May 5, 2026, he tore the peroneus brevis tendon in his left ankle while swinging in the batting cage and had surgery on May 11, ending his season (per news reports). He played through the 2023 plantar fasciitis from May 22, when he first felt it, until his September stint, calling it the most painful injury he had played through (per news reports). Two health-and-safety stints (July 2021, an illness, and May–June 2022, COVID-19) are left out. Crimson marks 2017, 2018, 2019, 2023, 2024, and 2026; his short 2022 and 2025 stints are gray. His data covers 2015–2026 (22,063 pitches). His home runs match Baseball Reference in every season, and his games in every season except two (two in 2023 and one in 2025), most likely games in which he did not bat. MLB found that the Astros used electronic sign stealing during the 2017 season and early in 2018. His home and road whiff rates in 2017–2019 were mixed: in 2017 he whiffed less at home on fastballs (12.8% vs. 17.0%) and offspeed pitches but more on breaking balls (30.7% vs. 27.5%), while in 2019, with no violations found, he whiffed more at home on every pitch group. The samples (25–264 swings per group) are too small to draw conclusions about the sign stealing.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2015 | 90.0 | 8.3 | 40.6% | 8.9% | 22 | 18.8% | 31.4% | 28.3 | 308 |
| 2016 | 91.0 | 7.0 | 43.5% | 7.7% | 20 | 23.2% | 27.9% | 28.0 | 431 |
| 2017 | 90.5 | 9.3 | 45.8% | 9.3% | 24 | 20.1% | 25.2% | 27.7 | 333 |
| 2018 | 88.2 | 11.6 | 33.4% | 7.0% | 15 | 22.2% | 25.6% | 27.8 | 302 |
| 2019 | 89.0 | 12.5 | 40.2% | 12.9% | 21 | 22.8% | 28.1% | 27.6 | 199 |
| 2020 | 88.8 | 11.3 | 41.8% | 5.9% | 5 | 21.2% | 31.9% | 27.2 | 151 |
| 2021 | 90.2 | 12.1 | 42.7% | 9.4% | 26 | 19.6% | 24.1% | 27.0 | 445 |
| 2022 | 89.9 | 11.6 | 44.7% | 11.4% | 22 | 20.5% | 26.8% | 27.1 | 405 |
| 2023 | 90.4 | 10.6 | 45.9% | 9.6% | 18 | 22.7% | 26.8% | 26.6 | 382 |
| 2024 | 90.3 | 9.0 | 44.7% | 9.2% | 14 | 18.6% | 25.6% | 26.8 | 262 |
| 2025 | 90.5 | 7.3 | 45.9% | 6.8% | 13 | 20.1% | 28.9% | 26.5 | 422 |
| 2026 | 89.2 | 7.2 | 41.2% | 10.3% | 3 | 21.0% | 32.0% | 27.2 | 97 |

- **He came back from the 2018 back injury making much weaker contact.** His exit velocity fell from 89.3 mph before his June 26 stint to 85.9 after his August 10 return, while his healthy 2016 and 2021 split at the same dates fell only 0.7–0.8 mph. His line-drive rate dropped from 28.6% to 18.4% and his popup rate more than doubled (6.0% to 14.6%), yet his whiff rate fell (23.0% to 20.7%): he kept making contact, just weak contact. The "after" sample is 103 batted balls. His 2018 hard-hit rate (33.4%) and exit velocity (88.2) are his lowest of any season, his OPS+ fell from 155 to 99 (via Baseball Reference), and the drop in 2018–2019 came against right-handers (87.6 and 87.4 mph), while against lefties he held at 89.9 and 93.3.
- **He bounced back in 2019 with his best power.** In 75 games around a fractured rib and back discomfort he posted his highest barrel rate (12.9%) and lowest ground-ball rate (38.9%), with 21 home runs.
- **The 2023 foot injury changed how he hit the ball, not how often he missed.** His 2023 contact was among his best (45.9% hard-hit, tied for his highest, and 90.4 mph), but he hit .230 with an OPS+ of 94 and grounded into 30 double plays (via Baseball Reference). After May 22, when the plantar fasciitis began, his launch angle fell from 14.1° to 8.9° and his ground-ball rate rose from 43.4% to 47.7%; his healthy 2021 split at the same date showed only a 2.5° drop and no change in ground balls. His whiff rate was actually higher before May 22 (26.4%) than after (20.8%), and 2022 showed the same early-season pattern (25.2% to 19.2%), so his higher 2023 whiff rate came mostly from a slow start, not the foot.
- **His breaking-ball whiffs peaked in both major injury seasons.** His whiff rate on breaking balls was 37.9% in 2018 (219 swings) and 35.8% in 2023 (341 swings), his two highest, while his fastball whiff rate stayed at 13–14%. Because his 2023 whiffs were highest before the foot injury, this is a pattern across injury seasons, not evidence that the injuries caused it. His offspeed samples (28–148 swings a season) are too small to compare.
- **He bounced back again in 2024 before the other foot gave out.** His whiff rate fell to 18.6%, his lowest of any season, his breaking-ball whiff rate to 26.4%, and his OPS+ rose to 152 (via Baseball Reference), before right foot plantar fasciitis cost him two months.
- **His swing has flattened in his 30s.** His launch angle was 7.0–9.3° in 2015–2017, 10.6–12.5° in 2018–2023, then 9.0° in 2024 and 7.2–7.3° in 2025–2026, and his fly-ball rate fell from 25.9% (2022) to 18.8% (2025). His exit velocity held at 88.2–91.0 mph in every season.
- **His bat has slowed steadily, consistent with aging.** His bat speed fell a little every season, from 73.5 mph in 2023 to 71.9 in 2026 (75.0 to 73.5 counting only his fastest 90% of swings), from ages 28 to 31, with no single-season drop, and his swing length was 7.2 feet in every season. His 2023 figure covers only the second half, after tracking began.
- **He lost speed gradually, with a dip in the foot-injury season.** His sprint speed fell from 28.3 ft/s as a rookie (when he stole 14 bases) to 27.0–27.8 in 2017–2022, 26.6 in 2023, and 26.5 in 2025, and his home-to-first time slowed from 4.26 seconds (2016) to 4.64 (2025). His 2026 figure (27.2) rests on only 58 competitive runs.
- **He has a typical platoon split for a right-handed hitter.** He hit left-handed pitchers harder in 9 of 12 seasons and whiffed less against them in most, on 34–155 batted balls a season against lefties.

![Correa exit velocity by season](carlos-correa-analysis/correa_exit_velo_by_season.png)
![Correa hard-hit rate by season](carlos-correa-analysis/correa_hard_hit_rate_by_season.png)
![Correa barrel rate by season](carlos-correa-analysis/correa_barrelrate_by_season.png)
![Correa whiff rate by season](carlos-correa-analysis/correa_whiffrate_by_season.png)
![Correa sprint speed by season](carlos-correa-analysis/correa_sprint_speed_by_season.png)

### Luis Robert Jr. — hitting (hip flexor tear 2021, vision and wrist 2022, hip flexor 2024, hamstrings 2025, back and hamstring 2026)

Robert is a right-handed-hitting center fielder from Cuba who signed with the White Sox in May 2017. He debuted in 2020, finished second in Rookie of the Year voting and won a Gold Glove, and in 2023, his only near-full season, was an All-Star, won a Silver Slugger, and hit 38 home runs (via Baseball Reference). The White Sox traded him to the Mets in January 2026; the Orioles claimed him off waivers that August and signed him as a free agent in November (MLB.com transactions). His injured-list stints were for a complete tear (Grade 3 strain) of his right hip flexor (May 4 – August 9, 2021), blurred vision (July 19 – August 2, 2022), a left wrist sprain (September 24 – October 6, 2022), a mild left MCL sprain (September 26 – October 2, 2023), a Grade 2 strain of the same right hip flexor (April 6 – June 4, 2024), left hamstring strains twice in 2025 (June 26 – July 8 and August 27 – September 29), a lumbar spine disc herniation (April 27 – July 20, 2026), and left hamstring discomfort (September 5–28, 2026) (injury grades per MLB.com). A precautionary April 2021 stint for flu-like symptoms (he tested negative for COVID-19), a May 2022 COVID-19 stint, and a 2022 paternity stint are left out. Crimson marks 2021, 2022, 2024, 2025, and 2026; his six-day 2023 stint at the end of the season is gray. His data covers 2020–2026 (9,460 pitches, the fewest of the hitters here). His home runs match Baseball Reference in every season, and his games in three of seven; he is 11 games short in all (six in 2022, three in 2025, and one each in 2023 and 2026), most likely games in which he did not bat.

| Season | Exit velocity (mph) | Launch angle (°) | Hard-hit rate | Barrel rate | Home runs | Whiff rate | Chase rate | Sprint speed (ft/s) | Batted balls |
|---|---|---|---|---|---|---|---|---|---|
| 2020 | 87.9 | 16.7 | 40.5% | 13.0% | 11 | 38.9% | 39.5% | 29.1 | 129 |
| 2021 | 91.2 | 13.8 | 44.4% | 12.5% | 13 | 26.4% | 39.8% | 28.0 | 211 |
| 2022 | 89.3 | 10.0 | 42.8% | 8.9% | 12 | 24.8% | 43.3% | 27.9 | 304 |
| 2023 | 89.1 | 16.1 | 42.3% | 15.4% | 38 | 31.3% | 40.5% | 28.7 | 375 |
| 2024 | 90.1 | 13.5 | 40.7% | 9.9% | 14 | 32.9% | 35.8% | 28.8 | 252 |
| 2025 | 89.1 | 18.1 | 41.6% | 10.2% | 14 | 29.5% | 32.6% | 29.0 | 272 |
| 2026 | 89.8 | 15.1 | 40.4% | 9.9% | 11 | 25.8% | 32.7% | 28.9 | 151 |

- **His injuries cost him games more than tools.** His exit velocity (87.9–91.2 mph) and hard-hit rate (40.4–44.4%) barely moved across seven seasons, and his sprint speed and bat speed both recovered. What did not come back is squared-up contact: his barrel rate fell from 15.4% in 2023 to 9.9–10.2% in 2024–2026, and his OPS+ from 130 to 86 and 85 in 2024–2025 (via Baseball Reference). He has never played more than 145 games.
- **His speed came back after the hip tear, the exception among the hitters here.** His sprint speed dropped from 29.1 ft/s as a rookie to 28.0 and 27.9 in 2021–2022, after the hip flexor tear, then returned to 28.7–29.0 in 2023–2026 despite a second hip flexor strain and three hamstring stints, and he stole 23 and 33 bases in 2024–2025 (via Baseball Reference). Acuña, Naylor, and Bellinger each lost speed for good after leg injuries.
- **The 2024 hip injury showed up in his bat.** His bat speed fell from 74.2 mph in 2023 to 72.8 in 2024 (75.9 to 74.6 counting only his fastest 90% of swings), his whiff rate rose to 32.9%, his highest outside his rookie season, and his fastball whiff rate rose from 24.2% to 27.9%. By 2026 his bat was his fastest (75.0 mph, 77.3 competitive) and his fastball whiff rate his lowest (19.2%).
- **He chased far less after the 2024 hip injury.** His chase rate was 39.5–43.3% in 2020–2023, among the highest here, and 32.6–35.8% in 2024–2026, the opposite of Harper, Bellinger, and Story, who chased more after their injuries. Yet his 2024 whiff rate still rose, so the extra misses came on pitches in the zone.
- **He came back from the 2021 hip tear making more contact.** His whiff rate fell from 31.2% before the tear to 23.6% after his August 9 return, while his healthy 2023 showed no change at the same dates (30.6% and 31.5%), and he hit .338 that season (via Baseball Reference). His exit velocity rose too (89.1 → 92.2 mph), but by less than in 2023 at the same dates (86.1 → 91.8), because he usually starts seasons slowly. Each period has only 67–144 batted balls.
- **After the 2026 back injury his bat was faster but his contact slightly weaker.** His bat speed rose from 73.8 to 75.9 mph after his July 20 return, but his exit velocity dipped (90.2 → 89.4) when it rose by about 2 mph in 2023 at the same dates, on only 68 and 83 batted balls.
- **His contact problems in 2024–2026 were about angle, not strength.** His 2025 launch angle (18.1°) was his highest, with more popups (9.9%) and fewer line drives (23.4%), and in 2026 his line-drive rate fell to 17.9%. In 2022, the season of the vision and wrist stints, he was at the other extreme: a 10.0° launch angle and 45.1% ground balls.
- **Offspeed pitches were his weakness in every season.** His whiff rate on changeups and splitters was 38–45% in 2022–2025 (70–150 swings a season), compared with 29–37% on breaking balls and 19–28% on fastballs. He showed no consistent platoon split, on only 36–72 batted balls a season against left-handers.

![Robert exit velocity by season](luis-robert-jr-analysis/robert_exit_velo_by_season.png)
![Robert hard-hit rate by season](luis-robert-jr-analysis/robert_hard_hit_rate_by_season.png)
![Robert barrel rate by season](luis-robert-jr-analysis/robert_barrelrate_by_season.png)
![Robert whiff rate by season](luis-robert-jr-analysis/robert_whiffrate_by_season.png)
![Robert sprint speed by season](luis-robert-jr-analysis/robert_sprint_speed_by_season.png)

## SQL database

To compare players in one place, I loaded the same CSVs into a SQLite database (`sql_work/`, built in `database_build.ipynb`; the `.db` file itself is not included in this repo).

| Table | Rows | Contents |
|---|---|---|
| `pitchesforbatter` | 266,443 | Every pitch to the thirteen hitters, with a `batter_name` column |
| `pitchesforpitcher` | 187,705 | Every pitch by the fourteen pitchers, with a `pitcher_name` column |
| `batters` | 13 | Player name and batting side (Raleigh is a switch-hitter) |
| `pitchers` | 14 | Player name and throwing hand |
| `injuries` | 179 | One row per MLB injured-list stint: injury, start date, return date, and source |

Ohtani appears in both player tables, and his injuries join to both. I built the `injuries` table by hand from each player's MLB.com transaction log, using these rules:

- **Start date** is the retroactive date when the placement was backdated, since that is when the player stopped playing.
- **A new row starts each time a player is activated.** A season-ending injury followed by a recovery stint the next spring (for example Crochet's Tommy John surgery) is two rows.
- **Left out:** rehab assignments (part of the same stint), minor-league stints, paternity and bereavement lists, and COVID-19 stints (checked in news reports when the log gave no reason).

**Queries so far** (in `queries.sql`):

- **IL stints per player:** Stanton had the most (14), then Sale (11), Hudson, Judge, and Correa (10 each), Trout, Acuña, Story, Buehler, and Robert (9 each) and Harper, Bellinger, Cole, and deGrom (8 each); Raleigh had 1. This counts stints, not separate injuries, since some injuries span two stints.
- **Stints by throwing hand (first join, `injuries` with `pitchers`):** the 4 left-handers had 23 stints (5.8 per pitcher) and the 10 right-handers 61 (6.1 per pitcher). These players were chosen because they were hurt, so this describes this group, not pitchers in general.

## Limitations

- **Partial seasons:** Cole's 2024 and 2026, Skubal's 2022, 2023, and 2026, and Miller's 2023 (rookie debut in May), 2025, and 2026 have fewer pitches. Cole has no 2025 data and Brash has no 2024 data (Tommy John surgery); Ashby has no 2023 data (shoulder surgery); Crochet has no 2022 data (Tommy John surgery). Crochet's 2020 (85 pitches) and 2023 (292) are small, and his 2026 covers April only. Ohtani did not pitch in 2019 or 2024; his 2020 is two outings (80 pitches, 25 swings), and his 2026 pitching ended July 3 after 14 starts. As a hitter, his 2018 (part-time), 2019 (started late after surgery), 2020 (60-game season), 2023 (ended early), and 2026 (injured list in September) are partial. Acuña's 2018 (debut in late April), 2020 (60-game season), 2021 and 2024 (ACL tears), 2022 (late start), 2025, and 2026 are partial; 2024 has only 138 batted balls. Alvarez's 2019 (debut in June), 2020 (two games, 7 batted balls, left out of comparisons), and 2025 (138 batted balls) are partial. Raleigh's 2021 (debut in July, 88 batted balls) and 2022 (253) are partial, and his 2026 is shortened by the injured list. Judge's 2016 (debut in August, 43 batted balls), 2020 (60-game season, 67), and 2026 (66 games, 153) are partial. Stanton's 2010 (debut in June), 2015 (ended June 26), 2019 (18 games, 36 batted balls), 2020 (23 games, 49), 2025 (77 games, 154), and 2026 (24 games, 61) are partial. Bellinger's 2017 (debut in late April), 2020 (60-game season, 168 batted balls), and 2021 (95 games, 223) are partial. Story's 2016 (97 games), 2020 (60-game season, 171 batted balls), 2022 (94 games), 2023 (43 games, 103), 2024 (26 games, 61), and 2026 (64 games, 167) are partial. Naylor's 2019 (debut in late May, 190 batted balls), 2020 (85), and 2021 (68 games, 188) are partial. Correa's 2015 (debut in June, 308 batted balls), 2019 (75 games, 199), 2020 (60-game season, 151), 2024 (86 games, 262), and 2026 (32 games, 97) are partial. Robert's 2020 (60-game season, 129 batted balls), 2021 (68 games, 211), and 2026 (61 games, 151) are partial, and he played 98–110 games in 2022, 2024, and 2025. Harper's 2017 (111 games), 2020 (60-game season, 150 batted balls), and 2022 (99 games) are partial. Trout's 2011 (debut), 2017 (thumb), 2020 (60-game season), 2021 (75 batted balls), 2023 (206), and 2024 (82) are partial. Alcántara's 2017 (8 relief outings, 155 pitches), 2018 (6 starts, with an injured-list stint for an armpit infection), and 2020 (7 starts, after a positive COVID-19 test) are partial, and he has no 2024 data (Tommy John surgery). deGrom's 2014 (debut in May), 2016 (ended September 1), 2020 (60-game season), 2021 (15 starts), 2022 (11), 2023 (6), and 2024 (3 starts, 172 pitches) are partial. Brash's 2026 is especially small. Hudson's 2009 (debut in September), 2012 (9 starts), 2014 (3 games, 49 pitches), 2020 (60-game season), 2022 (25 games), and 2023 (3 games, 64 pitches) are partial, and he has no 2013 data (Tommy John surgery). Sale's 2010 (debut in August, relief), 2021 (9 starts), 2022 (2 starts, 102 pitches), 2023 (20 starts), and 2025 (21 games) are partial, and he has no 2020 data (Tommy John surgery). Buehler's 2017 (8 relief outings, 196 pitches), 2020 (8 starts), 2022 (12 starts), and 2024 (16 starts) are partial, and he has no 2023 data (Tommy John surgery). Strider's 2021 (2 relief outings, 38 pitches), 2024 (2 starts, 178 pitches), and 2026 (8 starts, 691 pitches) are partial. Díaz's 2016 (debut in June), 2020 (60-game season, 26 outings), and 2026 (21 outings) are partial, and he has no 2023 data (knee surgery).
- **Missing labels:** 42 of Cole's pitches, 32 of Skubal's, 11 of Miller's, 13 of Brash's, 4 of Ashby's, 6 of Crochet's, 9 of Ohtani's, 162 of deGrom's, 35 of Alcántara's, and 47 of Hudson's have no pitch type. Cole's and Skubal's come mostly from one-game tracking gaps (Cole: June 16, 2026; Skubal: August 18, 2024); Miller's, Brash's, and Ashby's are all automatic balls/strikes from pitch clock violations; Crochet's and Ohtani's have not been traced. deGrom's come from one untracked game (all 105 of his pitches on May 27, 2019), 42 automatic balls (likely intentional walks and, from 2023 on, pitch clock violations), and 15 scattered unclassified pitches. Alcántara's are 34 automatic balls and strikes (intentional walks and pitch clock violations) and 1 unclassified pitch. Hudson's are 19 automatic balls (intentional walks and likely one pitch clock violation), 22 from one untracked game (May 5, 2018), and 6 unclassified pitches (0.3%). Sale's 127 (0.4%) come mostly from two partly untracked games (67 on June 4, 2016, and 17 on August 24, 2010), plus intentional balls (18), automatic balls and strikes (10), and scattered unclassified pitches; his single eephus, two generic "fastball" labels, and two unknown pitches are also left out of pitch mix. Buehler's 126 (0.8%) come from one untracked game (93 on May 4, 2018, in Monterrey, Mexico), 24 automatic balls from 6 intentional walks (matching Baseball Reference), 1 automatic strike, and 8 scattered unclassified pitches. Strider's 4 are automatic balls (3 of them likely pitch clock violations), and his single pitchout is also left out. Díaz's 42 (under 0.5%) are 36 automatic balls, mostly from intentional walks, and 6 unclassified pitches; his few changeups and cutters (under 1%) are also left out of pitch mix. All are under 0.5% of pitches except deGrom's (0.6%) and Buehler's (0.8%), and are left out of pitch mix, along with deGrom's 16 intentional balls and 2 pitchouts.
- **Small samples:** pitch types thrown only a handful of times in a season (for example Skubal's cutter, knuckle curve, and splitter, and Miller's curveball) are excluded from pitch mix and not compared. After surgery Brash threw only 41 (2025) and 16 (2026) four-seamers, so his four-seam velocity and spin for those years are unreliable; his slider numbers are the ones to trust. Ashby's relief samples in 2021, 2022, and 2024 are small (94–142 sinkers, 105–152 swings). Crochet's 35 sliders (all 2020–23, likely early versions of his sweeper), 5 splitters, and 1 unclassified pitch are excluded from his pitch mix. Miller's 3 pitchouts and Ohtani's single slow curve are also excluded. deGrom's curveball was rarely thrown after 2018 (0.3–6.7% of pitches), so its year-to-year whiff rates are unreliable, and his 2024 rests on 172 pitches and 83 swings. Alcántara's new 2026 curveball (141 pitches) and sweeper (289) are small samples, his 2025 monthly splits rest on about 180–310 swings per month (his single March start is left out), and his single pitchout is excluded. Hudson's 2014 (13 four-seamers, 24 swings) and 2023 (29 four-seamers, 31 swings) are too small to compare, as are his rarely thrown curveball and his late-career sinker, and his 2012 velocity comparison rests on eight starts. Sale's 2022 (40 swings, 36 four-seamers) is too small to compare, and his fastball labels before 2017 cannot be split cleanly into four-seamers and sinkers. Buehler's 2017 (84 swings) and 2020 (278 swings) are small, his changeup samples are small except in 2021 and 2026 (81 and 108 swings), and his 2022 rests on 363 four-seamers. Strider's 2024 (91 four-seamers, 91 swings) is too small to compare as a season, his changeup samples (25–99 swings) are too small to compare, and his 2026 breaking-ball whiff rate rests on 132 swings. Díaz's 2026 rests on 223 fastballs and 177 swings, and his 2020 on 229 swings.
- **Statcast arm angle is not available before 2020**, so Ohtani's, deGrom's, Hudson's, Sale's, Buehler's, and Díaz's arm angles start in 2020 (Sale's in 2021, since he did not pitch in 2020). Hudson's 2009–2014 come from PITCHf/x (no spin rate), and its four-seam and sinker labels are less reliable than Statcast's. deGrom's 2014 comes from the older PITCHf/x system (no spin rate), and the 2020 switch from TrackMan to Hawk-Eye may account for part of his spin increase that year. Trout's and Harper's whiff and chase rates before 2015 come from the older PITCHf/x tracking system, and 2015, Statcast's first season, classified an unusually high share of their batted balls as line drives (Trout 37.2%, Harper 33.5%). Bat tracking starts partway through 2023 (355 swings; Trout had only 8, so his bat speed starts in 2024), and my bat speed averages include bunts and checked swings that Baseball Savant's leaderboards filter out, so they run slightly lower than official numbers.
- **Monthly hitting samples are small** (about 50–80 batted balls), so month-to-month changes of 1–2 mph can be noise. Months with fewer than 20 batted balls are left off the chart. Ohtani's batted balls against lefties in 2018–2020 (29–67 per season) are also small. His 2020 sprint speed rests on only 59 competitive runs. Acuña's 2026 is split before and after his first hamstring injury only, so 'after' includes the weeks between his two stints, the second stint itself (June 10–July 27), and his return. His sprint speed rests on 62–90 competitive runs in 2020, 2021, and 2024. Trout's rests on 23–79 runs in 2020, 2021, 2023, and 2024, and his batted balls against lefties in 2021 (22) and 2024 (11) are too few to compare. His before/after baseline uses only two healthy seasons (2015 and 2016). Harper's 2025 wrist split rests on 91 batted balls before his injured-list stint, his 2024 April comparison on 74, and his monthly 2023 and 2026 splits on about 57–77 per month (March 2026, with 16, is left out); his splits have no healthy-season baseline, and his sprint speed rests on 58 competitive runs in 2020. Raleigh's 2026 monthly split rests on 8, 20, and 28 batted balls in March, May, and June, his before/after split on 106 and 185, and his right-handed batting on about 57–124 batted balls per season. Alvarez's 2025 hand split rests on 84 and 54 batted balls, his 2023 oblique split has no bat speed before June 9 (bat tracking had not started), and his baseline uses only 2021 and 2024. Judge's 2026 rib split rests on only 10 batted balls and 49 swings after his return, his 2023 toe split has no bat speed before June 4 and its "before" period includes a short hip stint, and his batted balls against lefties are small (41–118 per season; 5 in 2016 and 16 in 2020). Stanton's 2022 Achilles split rests on 65 batted balls after his return, his batted balls against lefties number only 6, 9, and 16 in 2019, 2020, and 2026, his 2026 bat speed rests on 172 swings, and his whiff and chase rates for 2010–2014 come from PITCHf/x. His 2014 injury (a hit-by-pitch with no injured-list stint) comes from news reports. Bellinger's batted balls against lefties number only 55 and 65 in 2020 and 2021, his sprint speed rests on 84 and 90 competitive runs in those seasons, his 2023 knee split rests on 115 batted balls before the injury and his 2026 hamstring split on 105 after it, and his bat speed baseline is a single season (2025). Story's 2022 wrist split rests on 33 batted balls after his return and his 2026 hernia split on 57, his splits use only 2018 and 2025 as healthy baselines (2020's season started in late July), his batted balls against lefties number only 24 and 9 in 2023 and 2024, and his sprint speed rests on 52 and 31 competitive runs in those seasons. His home and road numbers for 2016–2021 reflect Coors Field. Naylor's 2023 oblique split rests on 82 batted balls after his return, his 2025 baseline spans his midseason trade, his 2026 wrist split uses June 1 as an approximate start because there was no injured-list stint, and his 2020 numbers (85 batted balls, 7 against lefties, 50 competitive runs) are too small to compare. Correa's 2018 back split rests on 103 batted balls after his return, his 2023 foot split uses May 22 (the day the injury began) because there was no injured-list stint until September, his batted balls against lefties number only 34–155 per season, his offspeed swings 28–148, and his 2026 sprint speed rests on 58 competitive runs. Robert's 2021 and 2026 splits rest on 67–144 and 68–83 batted balls per period, his 2023 baseline split on 67–128, his batted balls against lefties number only 36–72 per season, and his sprint speed rests on 63 and 75 competitive runs in 2020 and 2026.
- **Age is a confounder.** Cole was in his early-to-mid 30s, while Skubal, Miller, Brash, Ashby, and Crochet were in their mid-to-late 20s, Ohtani was 23–32, Acuña was 20–28, Trout was 19–34, Harper was 19–33, Alvarez was 22–29, Raleigh was 24–29, deGrom was 26–38, Alcántara was 21–30, Hudson was 22–37, Sale was 21–37, Buehler was 22–31, Strider was 22–27, Díaz was 22–32, Judge was 24–34, Stanton was 20–36, Bellinger was 21–30, Story was 23–33, Naylor was 22–29, Correa was 20–31, and Robert was 22–28, so some differences may reflect age, not injury.
- **Injured-list dates were checked against each player's MLB.com transaction log**, with MLB.com news used where the log was incomplete or listed no reason. Stints for COVID-19, paternity, and bereavement are left out. Injuries that never led to an injured-list stint (for example deGrom's 2016 shutdown, Ohtani's 2023 elbow tear, or Miller's 2026 lat issue) come from news reports, and dates of when a player was playing hurt are approximate.
- **This shows what changed, not why.**

## Repo structure

```
gerrit-cole-analysis/     notebook + charts
tarik-skubal-analysis/    notebook + charts
bryce-miller-analysis/    notebook + charts
matt-brash-analysis/      notebook + charts
aaron-ashby-analysis/     notebook + charts
garrett-crochet-analysis/ notebook + charts
jacob-degrom-analysis/    notebook + charts
sandy-alcantara-analysis/ notebook + charts
daniel-hudson-analysis/   notebook + charts
chris-sale-analysis/      notebook + charts
walker-buehler-analysis/  notebook + charts
spencer-strider-analysis/ notebook + charts
edwin-diaz-analysis/      notebook + charts
shohei-ohtani-analysis/   pitching_analysis/ and batting_analysis/ (notebook + charts each)
ronald-acuna-jr-analysis/ notebook + charts
mike-trout-analysis/      notebook + charts
bryce-harper-analysis/    batting_analysis/ (notebook + charts)
cal-raleigh-analysis/     notebook + charts
yordan-alvarez-analysis/  notebook + charts
aaron-judge-analysis/     notebook + charts
giancarlo-stanton-analysis/ notebook + charts
cody-bellinger-analysis/  notebook + charts
trevor-story-analysis/    notebook + charts
josh-naylor-analysis/     notebook + charts
carlos-correa-analysis/   notebook + charts
luis-robert-jr-analysis/  notebook + charts
sql_work/                 database_build.ipynb, injuries.csv, queries.sql
COMPARISONS.md            cross-player rankings
```

## Tools

Python (pandas, matplotlib), SQL (SQLite), Jupyter Notebook, VS Code, Git, Claude (AI assistant) for code hints, debugging, and checking results