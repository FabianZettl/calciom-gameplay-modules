# CalcioM Real Football Intelligence

![Real Football Intelligence 2.0: Football AI, Passing, Shooting & Set Pieces, Movement & Control](docs/real-football-intelligence-2.0.png)

The gameplay suite for **SP Football Life 2027**, made for **Full Manual players**. Three Lua modules make the AI play more like humans and give you more ways to strike the ball. No boosted ratings, no extra speed, no aiming help.

They work on their own. You do not need the [CalcioM manager](https://github.com/FabianZettl/calciom) for them.

| Module | Version | What it does |
|---|---|---|
| Football AI | 1.0.1 | HumanAI, DefensiveAI and KeeperAI in one: how the AI passes, shoots, runs, presses, covers and fouls, with human mistakes. Goalkeepers play by their real ratings |
| Movement & Control | 1.0.1 | Dribbling, Fluid Motion and Player Switch in one: softer running motions without the ball. Pace gaps, close control, LT feints and the right stick switch are **off by default** |
| Passing, Shooting & Set Pieces | 2.25 | Trivelas, driven passes, chips, power shots and free kicks from four positions, on their own buttons. Before: Passes and Shots |

**Coming from 1.x?** Seven modules are now three, so you have to change `sider.ini`. [INSTALL.txt](INSTALL.txt) has the steps, your old settings are taken over.

**Test status:** free kicks were tested in training with 28 shots. A full match with the three merged modules has not been tested yet. The [changelog](CHANGELOG.md) has the test status of every module.

**Known issue:** from far inside and from the outside the curve of free kicks is still missing. They fly like normal shots and can hit the wall more often. A fix is coming.

**Player types:** they are set in CalcioM. Without them everybody plays by attributes and playing style.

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
| AI passes and shots miss more or less often | `level` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Defenders easier or harder to beat | `level` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Fewer rebounds | `level` or `parry = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Your own goalkeeper as in the original | `both_keepers = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Your team-mates' runs as in the original | `runs_own_team = 0` in `CalcioM_FootballAI.ini`, section `[HumanAI]` |
| Second yellow cards as in the original | `second_yellow = 0` in `CalcioM_FootballAI.ini`, section `[DefensiveAI]` |
| Your own derbies | Add a line to `CalcioM_Derbies.txt` |
| No special passes and shots by the AI | `ai_techniques = 0` in `calciom_pass_schuss.ini` |
| Real pace gaps, close control or LT feints | Set the part to 1 in `CalcioM_MovementControl.ini`, section `[Dribbling]` |
| Knuckleball power shots | `knuckleball = 1` in `calciom_pass_schuss.ini` |
| Keepers stay closer to their line | `sweeper = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| Switch players with the right stick | `direct_stick = 1` in `CalcioM_MovementControl.ini`, section `[PlayerSwitch]` |
| Other buttons for the special passes and shots | The `key_` lines in `calciom_pass_schuss.ini` |
| Free kicks as in the original | `own_free_kick_position = 0`, `own_free_kicks = 0`, `own_under_the_wall = 0` in `calciom_pass_schuss.ini` |
| Positions for penalties and corners | `own_penalty_position = 1`, `own_corner_position = 1` in `calciom_pass_schuss.ini` |
| Walls that jump around the kick | `wall_jumps_earlier = 1` in `calciom_pass_schuss.ini` |
| Keepers do not read one on ones | `read_one_on_ones = 0` in `CalcioM_FootballAI.ini`, section `[KeeperAI]` |
| A module or one part of it off | `enabled = 0` in its ini or section |

## Your own team

- Your aim is never changed, and normal passes and shots keep your power. Passing, Shooting & Set Pieces changes pace, height or curve only on the buttons below, and gives the finesse shot more curve. Special passes by weaker passers vary a little in power and curve, never in direction (`skill_own_team = 0` turns that off).
- HumanAI also rates the runs of your team-mates off the ball, never the player you control.
- Player Switch changes only who you select with the right stick, and only with `direct_stick = 1`.
- KeeperAI treats your goalkeeper like the opponent's. Only the build-up play (`distribution`) is for the AI opponent alone.
- Dribbling uses the same formulas for both teams, also for the player you control. Slower players get slower, nobody gets faster than in the original.
- DefensiveAI changes only team-mates you do not control: strikers, number tens and wingers press when your team tactics ask for it (`forward_pressing`), players follow up on rebounds (`second_balls_teammates`), the best placed one comes to meet a pass nobody goes for (`read_passes`), and clearances go wide (`clearance_direction`). Its referee rules (derbies, second yellow) count for both teams. `light_contact` and `duel_values`, both off by default, count for all players, also the one you control.

## Buttons

Default layout, every technique has its own `key_` line in the ini. A double tap is the same button again within about a third of a second.

| Technique | Xbox | PlayStation |
|---|---|---|
| Driven pass | RT+A | R2+Cross |
| Low chip pass | A, A | Cross, Cross |
| Trivela pass | LT+A | L2+Cross |
| Trivela cross | LT+B | L2+Circle |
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

Free kicks: hold LT and tap RB or LB (L2, then R1 or L1) while you aim to change the position, let go of LT, then shoot.

| Free kick | Xbox | PlayStation |
|---|---|---|
| Laces | LT+RT+X | L2+R2+Square |
| Topspin | RB+X | R1+Square |
| Knuckleball | LT+X | L2+Square |
| Low under the wall (experimental) | RT+RB+X | R2+R1+Square |

## Feedback

Tell us your difficulty level and what felt wrong, here as an issue or in `#real-football-intelligence` on the [CalcioM Discord](https://discord.gg/UcPWyG4cTc). If the game crashed, attach `sider.log`.

## Credits

The base gameplay values come from "PS9 Ignite Soccer Special Z3 – How I Play Wide Range Keeper + Attack Variation + Ultra Defense" by SLKing, shared freely with the community. Our modules are built on top of them and change a lot of how the AI plays. Thanks SLKing!

## Licence

[MIT](LICENSE) for our own code. The base values in `modules/CalcioM_BaseValues` are SLKing's work and not covered by it. Unofficial fan project, not affiliated with Konami or the Football Life team.
