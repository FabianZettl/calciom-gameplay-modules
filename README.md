# CalcioM Gameplay Modules

Lua modules for **SP Football Life 2027**, made for **Full Manual players**. They make the AI play more like humans and give you more ways to strike the ball. No boosted ratings, no extra speed, no aiming help.

They work on their own. You do not need the [CalcioM manager](https://github.com/FabianZettl/calciom) for them.

| Module | Version | What it does |
|---|---|---|
| HumanAI | 2.16 | Passing, shooting, decisions and runs of the AI, with human mistakes |
| DefensiveAI | 2.9 | Late reactions, duels, covering, pressing and fouls of the AI, derbies, second yellow cards |
| KeeperAI | 2.0 | Both goalkeepers live by their real attributes, sweeper keepers come out, the AI keeper builds up play |
| Passes and Shots | 2.11 | Trivela, driven passes, chips and power shots on their own buttons |
| Dribbling | 0.1 | Bigger gap in pace and acceleration, close control and LT feints. **Every part is off by default** |
| Fluid Motion | 0.1 | Softer changes between running motions without the ball |

**Early versions:** two real matches ran without a crash, the last one with HumanAI 2.14, DefensiveAI 2.8, KeeperAI 2.0, Passes and Shots 2.10 and Dribbling 0.1. HumanAI 2.16, DefensiveAI 2.9 and Passes and Shots 2.11 are tested offline only. The [changelog](CHANGELOG.md) has the test status of every module.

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
| AI passes and shots miss more or less often | `level` in `CalcioM_HumanAI.ini` |
| Defenders easier or harder to beat | `level` in `CalcioM_DefensiveAI.ini` |
| Fewer rebounds | `level` or `parry = 0` in `CalcioM_KeeperAI.ini` |
| Your own goalkeeper as in the original | `both_keepers = 0` in `CalcioM_KeeperAI.ini` |
| Your team-mates' runs as in the original | `runs_own_team = 0` in `CalcioM_HumanAI.ini` |
| Second yellow cards as in the original | `second_yellow = 0` in `CalcioM_DefensiveAI.ini` |
| Your own derbies | Add a line to `CalcioM_Derbies.txt` |
| No special passes and shots by the AI | `ai_techniques = 0` in `calciom_pass_schuss.ini` |
| Real pace gaps, close control or LT feints | Set the part to 1 in `CalcioM_Dribbling.ini` |
| Knuckleball power shots | `knuckleball = 1` in `calciom_pass_schuss.ini` |
| Keepers stay closer to their line | `sweeper = 0` in `CalcioM_KeeperAI.ini` |
| A module off | `enabled = 0` in its ini |

## Your own team

- Your aim is never changed, and normal passes and shots keep your power. Passes and Shots changes pace, height or curve only on the buttons below, and gives the finesse shot more curve. Special passes by weaker passers vary a little in power and curve, never in direction (`skill_own_team = 0` turns that off).
- HumanAI also rates the runs of your team-mates off the ball, never the player you control.
- KeeperAI treats your goalkeeper like the opponent's. Only the build-up play (`distribution`) is for the AI opponent alone.
- Dribbling uses the same formulas for both teams, also for the player you control. Slower players get slower, nobody gets faster than in the original.
- DefensiveAI only changes your team in one point: strikers, number tens and wingers you do not control press when your team tactics ask for it (`forward_pressing`). Its referee rules (derbies, second yellow) count for both teams. `light_contact`, off by default, counts for all players, also the one you control.

## Buttons for Passes and Shots

Default layout. A double tap is the same button again within about a third of a second.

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

## Feedback

Tell us your difficulty level and what felt wrong, here as an issue or in `#real-football-intelligence` on the [CalcioM Discord](https://discord.gg/UcPWyG4cTc). If the game crashed, attach `sider.log`.

## Licence

[MIT](LICENSE). Unofficial fan project, not affiliated with Konami or the Football Life team. This repository contains no game files.
