# CalcioM Real Football Intelligence

![Real Football Intelligence 2.0: Football AI, Passing, Shooting & Set Pieces, Movement & Control](docs/real-football-intelligence-2.0.png)

The gameplay suite for **SP Football Life 2027**, made for **Full Manual players**. Three Lua modules make the AI play more like humans and give you more ways to strike the ball. Our modules do not raise the AI's ratings or speed. No aiming help.

They work on their own. You do not need the [CalcioM manager](https://github.com/FabianZettl/calciom) for them.

| Module | Version | What it does |
|---|---|---|
| Football AI | 1.12.0 | HumanAI, DefensiveAI and KeeperAI in one: how the AI passes, shoots, runs, presses, covers and fouls, with human mistakes. Goalkeepers play by their real ratings. The AI gets stronger on Top Player, Superstar and Legend, and dynamic difficulty adjusts slowly to how you play |
| Movement & Control | 1.0.5 | Dribbling, Fluid Motion and Player Switch in one: softer running motions without the ball, real pace gaps, close control by ratings, LT feints, and the right stick picks the player you point at |
| Passing, Shooting & Set Pieces | 2.31 | Trivelas, driven passes, chips, extra crosses, power shots, and set pieces from several positions, on their own buttons. Before: Passes and Shots |

**Coming from 1.x?** Seven modules are now three, so you have to change `sider.ini`. [INSTALL.txt](INSTALL.txt) has the steps, your old settings are taken over.

**Keeping your old `.ini` files?** Your values stay, so newer functions stay off. [INSTALL.txt](INSTALL.txt) lists the lines to turn them on.

**Test status:** Football AI 1.2.0 and 1.3.1 (plays like 1.3.0, logs more) each ran in a full match without a module error. The changes in 2.3.0 come from match logs and were tuned in simulations, the difficulty steps in 2.4.0 were set in simulations. The attacking changes in 2.5.0 also come from match logs and were tuned in simulations. In 2.6.0 the decisions of Football AI 1.8.0 ran in one full match without a module error. The rest of 2.6.0 also ran in one full match without a module error. `forwards_hold_up` in 2.6.1 comes from the log of that match and was tuned in simulations. The changes from 2.7.0 on come from player feedback and match logs and were tuned in simulations. Each function has its own switch, 0 turns it off. The [changelog](CHANGELOG.md) has the test status of every module.

**Known issue:** the curve on free kicks with the outside of the foot from the side doesn't work yet. They often fly like a normal shot. The AI still plays very few high crosses. We are looking into a crash report from free kick training.

**Player types and team profiles:** they come from CalcioM. Without them everybody plays by attributes, playing style and the tactics in the game. Team profiles need CalcioM 2.4.1.

## Requirements

- SP Football Life 2027, version 1.2 (27.1.2)
- Sider 7.4.1

If your game version does not match, the modules change nothing and say so in `sider.log`. The exe is never modified. The long blocks of hex in the `.lua` files are our own compiled code, loaded into memory while the game runs. Its C source is not in this repository yet. Do not combine them with other modules that change passes, shots, AI defending or goalkeepers.

## Installation

See [INSTALL.txt](INSTALL.txt). In short: copy the files from `modules` into `SiderAddons\modules` and add one line per module to `sider.ini`. Each module also works alone.

## Settings

Every module has an `.ini` with a short explanation for each value. Open the module's page in the Sider overlay (space bar by default), change a value and save. It applies after about 3 seconds.

| You want | Change |
|---|---|
| AI passes miss more or less often | `ai_error_pass_side` and `ai_error_pass_height` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| AI shots miss more or less often | `level` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| The AI makes the same mistakes on every difficulty, or gets less strong on the higher ones | `stronger_on_top_levels = 0`, or a lower `stronger_on_top_levels_strength`, in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| The ball as fast as in the original | `ball_speed = 1.0` in `calciom_pass_schuss.ini`, values from 0.85 to 1.0. Passes then arrive sooner and get cut out less often |
| Good dribblers push the ball as far ahead on a double tap of sprint as before 2.10.0 | `short_burst_touch = 0` in `CalcioM_MovementControl.ini`, section `[Dribbling]` |
| Corners are defended as before 2.10.0 | `corner_marking = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| No extra one on ones up front, as before 2.10.0 | `duels_up_front = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| The AI carries the ball and starts one on ones as before 2.8.1 | `go_around_early = 0`, `angled_duels = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| The AI does not learn from you, as before 2.8.0 | `match_intelligence = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| AI strikers and number tens stay as high without the ball as before 2.8.0 | `close_gaps = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Power shots when sprint sits on RT / R2 in your button layout. Otherwise LT+RT with the shoot button gives a trivela shot | `key_power = LT+RB+X` and `key_power_low = LT+RB+X X` in `calciom_pass_schuss.ini`. The names mean the game's function: RB is sprint, X is shoot |
| The AI decides on the ball and runs as before 2.6.0 | `decisions = 0`, `track_runs = 0`, `support_early = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| AI strikers and number tens play on as before 2.6.1 | `forwards_hold_up = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| The AI stays in one on ones as before 2.7.0, even if a second opponent comes | `protect_ball = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| AI defenders run next to a winger as before 2.7.0 | `wide_sprints_pace = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Topspin free kicks as strong for everyone as before 2.7.1 | `topspin_by_ratings = 0` in `calciom_pass_schuss.ini` |
| Power shots as before 2.7.0: same speed for everyone, and as accurate as your normal shot | `power_by_kicking_power = 0`, `power_accuracy_by_finishing = 0` in `calciom_pass_schuss.ini` |
| Players can go down again right after getting up | `steady_after_fall = 0` in `CalcioM_MovementControl.ini`, section `[FluidMotion]` |
| AI defenders decide as before 2.6.0 | `decisions = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Tackles with the ball played end as before | `tackle_recovery = 0` in `CalcioM_MovementControl.ini`, section `[FluidMotion]` |
| The AI attacks as before 2.5.0 | `play_forward_early = 0`, `passes_into_runs = 0`, `support_attacks = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| No dynamic difficulty, or less of it | `dynamic_difficulty = 0`, or a lower `dynamic_difficulty_max`, in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| No match summary file | `match_log = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Dynamic difficulty starts again | Close the game and delete `modules\CalcioM_Difficulty.txt` |
| The AI in front of goal as before 2.2.0 | `final_third = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Defenders easier or harder to beat | `level` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Fewer rebounds | `level` or `parry = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Your own goalkeeper as in the original | `both_keepers = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Your team-mates' runs as in the original | `runs_own_team = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Second yellow cards as in the original | `second_yellow = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Your own derbies | Add a line to `CalcioM_Derbies.txt` |
| No special passes and shots by the AI | `ai_techniques = 0` in `calciom_pass_schuss.ini` |
| Pace, close control or LT feints as in the original | Set the part to 0 in `CalcioM_MovementControl.ini`, section `[Dribbling]` |
| No knuckleball power shots | `knuckleball = 0` in `calciom_pass_schuss.ini` |
| Keepers stay closer to their line | `sweeper = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Right stick switch as in the original | `direct_stick = 0` in `CalcioM_MovementControl.ini`, section `[PlayerSwitch]` |
| Other buttons for the special passes and shots | The `key_` lines in `calciom_pass_schuss.ini` |
| Free kicks as in the original | `own_free_kick_position = 0`, `own_free_kicks = 0`, `own_under_the_wall = 0` in `calciom_pass_schuss.ini` |
| The game's own crosses on RT+B and LB+B | `curled_cross = 0`, `early_cross = 0` in `calciom_pass_schuss.ini` |
| Penalties and corners as in the original | `own_penalty_position = 0`, `own_corner_position = 0`, `own_corners = 0` in `calciom_pass_schuss.ini` |
| Walls jump as in the original | `wall_jumps_earlier = 0` in `calciom_pass_schuss.ini` |
| Body duels as in the original | `duel_values = 0`, `light_contact = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Keepers parry easy balls as before 2.3.0 | `easy_catches_first = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Full-backs defend sprints down the wing as before 2.3.0 | `wide_sprints = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| The AI attacks from wide areas as before 2.3.0 | `wide_play = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Keepers stay in for high crosses | `claim_crosses = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Keepers do not read one on ones | `read_one_on_ones = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| The AI goes forward more or less often | `attack_drive_strength` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| A clearly weaker AI team passes more or less accurately | `team_gap_passes` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| A module or one part of it off | `enabled = 0` in its ini or section |

## Your own team

- Your aim is never changed, with one exception: power shots (LT+RT+X, also the low one) scatter by finishing and kicking power. Weak shooters often miss, top shooters hit almost where you aim. `power_accuracy_by_finishing = 0` turns that off. Normal passes and shots keep your power and distance, they are only 5 percent slower on the same path, for both teams (`ball_speed = 1.0` is the original). Apart from that, Passing, Shooting & Set Pieces changes pace, height or curve only on the buttons below, and gives the finesse shot more curve. Special passes by weaker passers vary a little in power and curve, never in direction (`skill_own_team = 0` turns that off).
- HumanAI also rates the runs of your team-mates off the ball, never the player you control.
- Player Switch changes only who you select with the right stick.
- KeeperAI treats your goalkeeper like the opponent's. Only the build-up play (`distribution`) is for the AI opponent alone.
- Dribbling uses the same formulas for both teams, also for the player you control. On a double tap of sprint good dribblers keep the ball closer, nobody pushes it further than in the original. Slower players get slower, nobody gets faster than in the original. With LT held, a good dribbler may feint by himself when an opponent attacks. Your passes and shots on LT come first (`lt_feints = 0` turns it off).
- DefensiveAI changes only team-mates you do not control: strikers, number tens and wingers press when your team tactics ask for it (`forward_pressing`), players follow up on rebounds (`second_balls_teammates`), the best placed one comes to meet a pass nobody goes for (`read_passes`), clearances go wide (`clearance_direction`) with fewer bicycle kicks (`fewer_overhead_clearances`), and full-backs with a role from CalcioM follow it (`full_back_roles`). Its referee rules (derbies, second yellow) count for both teams. `light_contact` and `duel_values` count for all players, also the one you control.

## Buttons

Default layout, every technique has its own `key_` line in the ini. A double tap is the same button again within about a third of a second.

| Technique | Xbox | PlayStation |
|---|---|---|
| Driven pass | RT+A | R2+Cross |
| Low chip pass | A, A | Cross, Cross |
| Trivela pass | LT+A | L2+Cross |
| Trivela cross | LT+B | L2+Circle |
| Curled cross | RT+B | R2+Circle |
| Early cross | LB+B | L1+Circle |
| Driven through ball | LT+Y | L2+Triangle |
| Chip into space | Y, Y | Triangle, Triangle |
| Curled ball | LT+RT+Y | L2+R2+Triangle |
| High through ball | LB+RT+Y | L1+R2+Triangle |
| Finesse shot with more curve | RT+X | R2+Square |
| Low finesse shot | RT+X, X | R2+Square, Square |
| Trivela shot | LT+X | L2+Square |
| Low shot | X, X | Square, Square |
| Power shot or power header | LT+RT+X | L2+R2+Square |
| Low power shot | LT+RT+X, X | L2+R2+Square, Square |

Free kicks, penalties and corners: hold LT and tap RB or LB (L2, then R1 or L1) while you aim to change the position, let go of LT, then shoot.

| Set piece | Xbox | PlayStation |
|---|---|---|
| Free kick: laces | LT+RT+X | L2+R2+Square |
| Free kick: topspin | RB+X | R1+Square |
| Free kick: knuckleball | LT+X | L2+Square |
| Free kick: low under the wall (experimental) | RT+RB+X | R2+R1+Square |
| Free kick: outside of the foot (hold LT and RB) | LT+RB+X | L2+R1+Square |
| Corner: driven | LB+B | L1+Circle |
| Corner: high | RB+B | R1+Circle |
| Corner: more curve | RT+B | R2+Circle |

## Feedback

Tell us your difficulty level and what felt wrong, here as an issue or in `#real-football-intelligence` on the [CalcioM Discord](https://discord.gg/UcPWyG4cTc). If the game crashed, attach `sider.log`.

## Credits

The base gameplay values come from "PS9 Ignite Soccer Special Z3 – How I Play Wide Range Keeper + Attack Variation + Ultra Defense" by SLKing, shared freely with the community. Our modules are built on top of them and change a lot of how the AI plays. Thanks SLKing!

## Licence

[MIT](LICENSE) for our own code. The base values in `modules/CalcioM_BaseValues` are SLKing's work and not covered by it. Unofficial fan project, not affiliated with Konami or the Football Life team.
