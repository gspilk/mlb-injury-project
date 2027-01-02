# MLB Player Injury Recovery Analysis

**Question:** How do MLB players' Statcast metrics change before and after an injury, and does getting velocity back mean a player is fully back?

**Status:** In progress. 35 players so far (18 pitchers and 18 hitters; Shohei Ohtani counts as both), about 659,000 pitches, all loaded into a SQLite database. Each player has his own page (linked below), cross-player rankings are in [COMPARISONS.md](COMPARISONS.md), and full data caveats are in [LIMITATIONS.md](LIMITATIONS.md).

## Key findings so far

- **Getting velocity back did not mean getting swing-and-misses back.** Of eight pitchers compared before and after elbow surgery, four matched or beat their old velocity, but seven of the eight lost whiffs ([details](COMPARISONS.md)). Díaz lost about 2 mph and 10 whiff points after a knee injury, and Bumgarner got his velocity back after back and shoulder injuries but lost about 7 whiff points.
- **Arm angle often moved before velocity did.** Alcántara's and Sale's arm angles dropped in the weeks before their 2023 injuries, Buehler's slid for most of a year before his 2022 elbow injury, Strider's slipped along with his spin and ride in the second half of 2023, and Díaz's slid through 2025, while their velocity held or rose.
- **Season averages can hide an injury** that a by-start, by-month, or before/after view makes obvious, and comparing relief outings with starts, or April with a full season, can make a player look healthier or weaker than he is.
- **Leg injuries usually cost hitters speed for good.** Acuña (two ACL tears), Naylor (ankle fracture), Bellinger (fibula fracture), Kris Bryant (foot and heel injuries, with a failing back), and Ozzie Albies (foot fracture) each stepped down and stayed down, Bryant by the most (3.2 ft/s); Luis Robert Jr. is the exception, back to his rookie speed after a hip flexor tear, Jose Altuve's speed held through two hamstring strains, and Christian Yelich's top speed held through a fractured kneecap and back surgery, declining slowly with age, while Ketel Marte's two hamstring seasons were his two slowest.
- **Hitters often changed their swing or approach after major injuries.** Ohtani, Acuña, and Harper hit more ground balls or lower launch angles the season after, then recovered, while Story and Correa kept flattening and Bryant flattened after a 2023 heel injury that his season average hid; Harper, Bellinger, and Story chased more, and Robert chased less. Albies kept making contact after a 2024 wrist fracture but lost power every season after it, and batted only right-handed for the rest of that season. Marte is the opposite case: his injuries never showed in his swing, and his bat got faster every season from 2023 to 2026. Yelich's biggest slump (2020) came before his back injuries, with the best contact of his career but a doubled fastball whiff rate; the back injuries later cost him about 1 mph of exit velocity, not bat speed.

## Players

| Pitcher | Injuries covered |
|---|---|
| [Gerrit Cole](gerrit-cole-analysis/README.md) | Tommy John surgery, missed 2025 |
| [Tarik Skubal](tarik-skubal-analysis/README.md) | flexor tendon surgery 2022, elbow surgery 2026 |
| [Bryce Miller](bryce-miller-analysis/README.md) | bone spurs in elbow 2025, oblique and lat 2026 |
| [Matt Brash](matt-brash-analysis/README.md) | Tommy John surgery 2024, lat injuries 2026 |
| [Aaron Ashby](aaron-ashby-analysis/README.md) | forearm and shoulder IL stints 2022, shoulder surgery 2023; starter → reliever |
| [Garrett Crochet](garrett-crochet-analysis/README.md) | Tommy John surgery 2022, shoulder inflammation and lat strain 2026; reliever → starter |
| [Shohei Ohtani (pitching)](shohei-ohtani-analysis/pitching_analysis/README.md) | elbow sprain and Tommy John surgery 2018, forearm strain 2020, elbow ligament tear and surgery 2023, knee and biceps injuries 2026 |
| [Jacob deGrom](jacob-degrom-analysis/README.md) | ulnar nerve surgery 2016, elbow hyperextension 2018, forearm and elbow 2021, scapula stress reaction 2022, Tommy John surgery 2023 |
| [Sandy Alcántara](sandy-alcantara-analysis/README.md) | elbow UCL sprain and Tommy John surgery 2023; missed 2024 |
| [Daniel Hudson](daniel-hudson-analysis/README.md) | Tommy John surgeries 2012 and 2013, forearm 2018, elbow 2021, torn ACL 2022, knee injuries 2023; starter → reliever |
| [Chris Sale](chris-sale-analysis/README.md) | flexor 2014, foot 2015, shoulder 2018, elbow 2019, Tommy John surgery 2020, ribs and finger 2022, shoulder 2023, ribs 2025; reliever → starter |
| [Walker Buehler](walker-buehler-analysis/README.md) | rib microfracture 2018, blisters 2020, flexor strain and Tommy John surgery 2022, hip 2024, shoulder 2025 |
| [Spencer Strider](spencer-strider-analysis/README.md) | oblique 2022, elbow ligament repair with internal brace 2024, hamstring 2025, oblique and elbow 2026 |
| [Edwin Díaz](edwin-diaz-analysis/README.md) | right patellar tendon tear 2023, shoulder 2024, elbow loose bodies and neck 2026; reliever |
| [Madison Bumgarner](madison-bumgarner-analysis/README.md) | bruised ribs and sprained shoulder 2017, broken pitching hand 2018, back 2020, shoulder 2021 |
| [Shane McClanahan](shane-mcclanahan-analysis/README.md) | lower back 2021, shoulder 2022, mid-back and forearm 2023, Tommy John surgery (missed 2024), triceps nerve (missed 2025), mid-back and forearm 2026 |
| [Blake Snell](blake-snell-analysis/README.md) | shoulder 2018, toe and elbow loose bodies 2019, groin 2021, adductor 2022, adductor and groin 2024, shoulder 2025, shoulder and elbow surgery 2026 |
| [Max Fried](max-fried-analysis/README.md) | finger blister and groin 2018, finger blister 2019, back 2020, hamstring and finger blister 2021, concussion 2022, hamstring, forearm, and finger blister 2023, forearm 2024, elbow 2026 |

| Hitter | Injuries covered |
|---|---|
| [Shohei Ohtani (hitting)](shohei-ohtani-analysis/batting_analysis/README.md) | See his pitching page |
| [Ronald Acuña Jr.](ronald-acuna-jr-analysis/README.md) | right ACL tear 2021, left ACL tear 2024, Achilles 2025, two left hamstring strains 2026 |
| [Mike Trout](mike-trout-analysis/README.md) | thumb 2017, wrist 2018, foot surgery 2019, calf 2021, back 2022, hamate 2023, meniscus 2024, knee 2025, hamstring 2026 |
| [Yordan Alvarez](yordan-alvarez-analysis/README.md) | knee surgery 2020, hand 2022, oblique 2023, hand fracture and ankle sprain 2025 |
| [Bryce Harper](bryce-harper-analysis/batting_analysis/README.md) | knee 2017, forearm 2021, elbow ligament tear and broken thumb 2022, Tommy John surgery 2022–23, hamstring and wrist 2024, wrist 2025 |
| [Cal Raleigh](cal-raleigh-analysis/README.md) | oblique strain 2026 |
| [Aaron Judge](aaron-judge-analysis/README.md) | oblique 2016 and 2019, wrist fracture 2018, calf 2020, hip and toe 2023, flexor strain 2025, rib stress fracture and calf 2026 |
| [Giancarlo Stanton](giancarlo-stanton-analysis/README.md) | knee surgery 2012, hamstring 2013, face 2014, broken hand 2015, groin 2016, biceps and knee 2019, hamstring 2020, quad 2021, calf and Achilles 2022, hamstring 2023 and 2024, both elbows 2025, calf 2026 |
| [Cody Bellinger](cody-bellinger-analysis/README.md) | ankle 2017, shoulder surgery after 2020, leg fracture, hamstring, and ribs 2021, knee 2023, ribs and finger 2024, hamstring 2026 |
| [Trevor Story](trevor-story-analysis/README.md) | thumb 2016, shoulder 2017, thumb 2019, elbow 2021, wrist and heel 2022, elbow ligament repair 2023, shoulder dislocation 2024, sports hernia 2026 |
| [Josh Naylor](josh-naylor-analysis/README.md) | ankle fracture 2021, oblique 2023, wrist 2026 |
| [Carlos Correa](carlos-correa-analysis/README.md) | thumb 2017, back 2018, rib and back 2019, plantar fasciitis 2023, oblique and plantar fasciitis 2024, concussion 2025, ankle tendon surgery 2026 |
| [Luis Robert Jr.](luis-robert-jr-analysis/README.md) | hip flexor tear 2021, vision and wrist 2022, hip flexor 2024, hamstrings 2025, back and hamstring 2026 |
| [Jose Altuve](jose-altuve-analysis/README.md) | knee 2018, hamstring 2019, knee 2020, hamstring 2022, thumb fracture and surgery 2023, oblique 2023 and 2026 |
| [Kris Bryant](kris-bryant-analysis/README.md) | shoulder 2018, finger 2020, back and foot 2022, heel and finger 2023, back and ribs 2024, lumbar degenerative disc disease 2025–2026 |
| [Ozzie Albies](ozzie-albies-analysis/README.md) | wrist 2020, foot fracture (surgery) and pinky fracture 2022, hamstring 2023, toe and wrist fractures 2024, hamate fracture 2025 |
| [Ketel Marte](ketel-marte-analysis/README.md) | thumb and mononucleosis 2016, back 2019, wrist 2020, both hamstrings 2021, undisclosed 2022, ankle 2024, hamstring 2025, knee 2026 |
| [Christian Yelich](christian-yelich-analysis/README.md) | back 2014 and 2015, knee 2015, oblique 2018, kneecap fracture 2019, back 2021, back 2024 (season-ending surgery), groin 2026 |

### Pitchers at a glance

All eighteen had arm, shoulder, or core injuries (Hudson also had two knee injuries, Buehler a hip injury, Strider a hamstring strain, Díaz a torn patellar tendon, Bumgarner a broken pitching hand, and Fried two hamstring strains, a groin strain, a concussion, and four blisters), with different outcomes:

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
- **Bumgarner** came back about 2 mph slower after both a 2017 dirt bike accident and a 2021 shoulder injury, recovering by late September each time; his velocity returned after his 2020 back injury, but his whiffs did not, and he threw his four-seamer less as it declined.
- **McClanahan** came back from Tommy John surgery about 1.2 mph slower with his spin intact, but his whiff rate fell 6 points, led by his changeup; his velocity peaked right before his elbow injury, while his slider lost spin and whiffs that season.
- **Snell** kept his velocity through ten injured-list stints and threw his hardest in 2026, the year of his elbow surgery; his injuries cost him starts more than stuff, and his whiffs dipped mainly in 2021–2022, when his curveball lost spin.
- **Fried** rebuilt his arsenal without surgery (a new cutter replaced most of his four-seamers in 2025), lost velocity on nearly every pitch in his 2026 elbow season but kept most of his whiffs, and his velocity fell in five straight starts before his second elbow stint.

Takeaways so far: **no single number (velocity or spin) is a reliable sign that a pitcher is fully recovered**, and **season averages can hide an injury** that a by-start or by-month view makes obvious. Cole and Brash also both showed velocity declining during the season before their elbow injuries, Fried's fell in five straight starts before his second 2026 elbow stint, Ashby's fell during 2022 before his shoulder surgery, and Ohtani's fell before both of his elbow injuries (but not before his 2026 knee and biceps injuries). A steady in-season velocity decline looks like a pattern worth watching, though Crochet, deGrom, Alcántara, Sale, and Snell show it does not always appear (deGrom, Alcántara, and McClanahan were throwing their hardest right before their elbow injuries, as was Hudson before his 2021 elbow stint, and Sale's velocity was steady before his 2019 elbow stint). Arm angle may be a better clue: both Alcántara's and Sale's dropped noticeably in the weeks before their 2023 injuries, and Buehler's slid for most of a year before his 2022 elbow injury while his velocity rose. Strider's arm angle, spin, and ride all slipped in the second half of 2023, before his 2024 elbow injury, while his velocity held, though his velocity did drop in his two 2024 starts. Díaz's arm angle slid through 2025, before his 2026 elbow surgery, while his results were excellent. Bumgarner's velocity and arm angle both held steady before his 2021 shoulder injury, even though he said it had bothered him for weeks; his arm angle fell only after he returned. Hudson's 2012 fastball sat about 1.5 mph lower after a shoulder stint, before his first elbow injury, and Sale's never rebuilt after his 2018 shoulder stints, the season before his Tommy John surgery. Several pitchers also lost whiffs on their main breaking ball after surgery (Brash's slider, deGrom's slider, Alcántara's cutter), as Díaz's slider did after his knee injury, though Hudson's slider improved years after his and Sale's held its whiffs, and deGrom and Alcántara both widened their pitch mix on return. Better fastball traits also did not guarantee more swings and misses (Cole, Ohtani, deGrom, Alcántara, Sale). **Context matters too:** comparing starts with relief appearances, or April with a full season, can make a pitcher look healthier or weaker than he is. Ashby and Crochet also show opposite role changes: the reliever simplified his arsenal, the new starter expanded his. Hudson, another starter turned reliever, simplified like Ashby. Sale, who went from reliever to starter early in his career, narrowed his arsenal after surgery, toward his slider.

## Data

Pitch-level data from [Baseball Savant](https://baseballsavant.mlb.com/) Statcast Search, downloaded as CSV (about 3,000–35,600 pitches per pitcher, with deGrom's covering 2014–2026, Hudson's 2009–2024, Sale's 2010–2026, Buehler's 2017–2026, Strider's 2021–2026, Díaz's 2016–2026, Bumgarner's 2009–2023, McClanahan's 2021–2026, with no 2024–2025, Snell's 2016–2026, and Fried's 2017–2026; about 9,500–33,900 pitches per hitter; Trout's and Harper's cover their full careers, from 2011 and 2012, Judge's from 2016, Stanton's from 2010, Bellinger's from 2017, Story's from 2016, Naylor's from 2019, Correa's from 2015, Robert's from 2020, Altuve's from 2011, Bryant's 2015–2025, Albies's from 2017, Marte's from 2015, and Yelich's from 2013). Sprint speed comes from Baseball Savant's Sprint Speed leaderboard, downloaded one season at a time. Raw CSVs are not included in this repo. Injured-list dates come from each player's MLB.com transaction log, with MLB.com news filling in where the log was incomplete.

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

### For hitters

For hitters, the method changes in a few ways:

- **Different rows for different stats.** Exit velocity, launch angle, hard-hit rate (95+ mph), barrel rate, and batted-ball type use only balls in play. Whiff rate uses all swings, chase rate uses swings on pitches outside the strike zone (Statcast zones 11–14), and bat speed uses only swings Statcast tracked (2023 onward).
- **The pitch columns describe the pitcher he faced**, not the hitter, so they are used only to group (pitch type faced, pitcher's throwing hand).
- **Regular season only.** All of the hitting data is regular season.
- **Sprint speed** (feet per second on a hitter's fastest runs) and home-to-first time come from Baseball Savant's leaderboard. Its sample size is the number of competitive runs in a season.

## SQL database

To compare players in one place, I loaded the same CSVs into a SQLite database (`sql_work/`, built in `database_build.ipynb`; the `.db` file itself is not included in this repo).

| Table | Rows | Contents |
|---|---|---|
| `pitchesforbatter` | 388,511 | Every pitch to the eighteen hitters, with a `batter_name` column (duplicate rows removed) |
| `pitchesforpitcher` | 270,536 | Every pitch by the eighteen pitchers, with a `pitcher_name` column |
| `batters` | 18 | Player name and batting side (Raleigh, Albies, and Marte are switch-hitters) |
| `pitchers` | 18 | Player name and throwing hand |
| `injuries` | 261 | One row per MLB injured-list stint (plus two season-ending injuries with no stint, Marte's 2019 back and Yelich's 2019 kneecap fracture): injury, start date, return date, and source |

Ohtani appears in both player tables, and his injuries join to both. I built the `injuries` table by hand from each player's MLB.com transaction log, using these rules:

- **Start date** is the retroactive date when the placement was backdated, since that is when the player stopped playing.
- **A new row starts each time a player is activated.** A season-ending injury followed by a recovery stint the next spring (for example Crochet's Tommy John surgery) is two rows.
- **Left out:** rehab assignments (part of the same stint), minor-league stints, paternity and bereavement lists, and COVID-19 stints (checked in news reports when the log gave no reason).

**Queries so far** (in `queries.sql`):

- **IL stints per player:** Stanton had the most (14), then Bryant and Fried (13 each), Sale (11), Hudson, Judge, Correa, Snell, Marte, and Yelich (10 each), Trout, Acuña, Story, Buehler, and Robert (9 each) and Harper, Bellinger, Cole, deGrom, and McClanahan (8 each), and Altuve and Albies (7 each); Raleigh had 1. This counts stints, not separate injuries, since some injuries span two stints.
- **Days on the injured list per player** (`julianday` date math) and **stints and days by pitchers vs. hitters** (two joins). Day totals include offseason days when a player was activated after the season.
- **Healthy days between stints** (a `LAG` window function inside a `WITH` block, labeled short, within a year, or over a year with `CASE WHEN`), plus a count of stints by label.
- **Stints by throwing hand (first join, `injuries` with `pitchers`):** the 8 left-handers had 58 stints (7.3 per pitcher) and the 10 right-handers 61 (6.1 per pitcher). These players were chosen because they were hurt, so this describes this group, not pitchers in general.

## Limitations

- **These players were chosen because they were hurt**, so the results describe this group, not MLB players in general.
- **Many seasons are partial or small** (debuts, the 60-game 2020 season, injury-shortened years, small before/after splits). Each one is listed in [LIMITATIONS.md](LIMITATIONS.md).
- **Tracking changed over time:** PITCHf/x before 2015, the 2020 switch to Hawk-Eye, arm angle from 2020, and bat tracking from partway through 2023.
- **Age is a confounder**, since some careers here span up to 18 seasons.
- **Injured-list dates come from MLB.com transaction logs**, with news reports filling gaps. Stints for COVID-19, paternity, and bereavement are left out, and injuries played through without a stint have approximate dates.
- **This shows what changed, not why.**

## Repo structure

```
<player>-analysis/        README.md (findings) + notebook + charts, one folder per player
shohei-ohtani-analysis/   pitching_analysis/ and batting_analysis/ (each with README.md, notebook, charts)
bryce-harper-analysis/    batting_analysis/ (README.md, notebook, charts)
sql_work/                 database_build.ipynb, injuries.csv, queries.sql
COMPARISONS.md            cross-player rankings
LIMITATIONS.md            full data caveats, player by player
```

## Tools

Python (pandas, matplotlib), SQL (SQLite), Jupyter Notebook, VS Code, Git, Claude (AI assistant) for code hints, debugging, and checking results