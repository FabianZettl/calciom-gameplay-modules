# Changelog

Every module has its own version. "Tested offline" means: checked against the game code, not in a match.

## HumanAI

*Test status: 2.16 ran in eight full matches without a crash. 2.17 and 2.18 are tested offline only. Bolder passes happen only as often as the game itself finds a free man, the module cannot add a pass the game does not offer.*

- **2.18** A one on one on the wing no longer swallows a cross the player wanted to play, and good crossers cross more often when two team-mates are in the box. Players who want to carry the ball into open space now really do it. Dribblers play their feint as soon as their foot is free instead of missing the moment. The log shows crosses, early crosses and forward balls under their real names. New settings: `crosses`, `carry_into_space`, `feint_timing` (on).
- **2.17** Two attackers no longer run into the same space. Strikers in your team you do not control brake just before the last line and wait when you keep the ball. Player types from CalcioM stay after substitutions.
- **2.16** Strikers wait at the last line while their team-mate on the ball cannot pass, instead of running offside. Also strikers in your team you do not control. At a draw the AI is a little braver from the start, and this fades from minute 55.
- **2.15** AI attackers hesitate for three quarters of a second at most before a shot. Pushing the ball past a defender no longer breaks off the one on one.
- **2.14** Team-mates get out of the way when you sprint at them and offer help under pressure. The best passer in midfield comes for the ball and spreads the play. New settings: `clear_lane`, `deep_playmaker` (on).
- **2.13** With time and space the player on the ball slows down, looks up and then decides. Good passers play the free man further forward more often.
- **2.12** Reads player types if CalcioM provides them. Without them it plays by attributes and playing style.
- **2.11** Strikers have clearer habits. Centre-backs who pass well play the deep or diagonal ball when a run has just started. New setting: `build_up` (on).
- **2.10** Strikers move by their type while their team has the ball.
- **2.9** The AI looks for one on ones when there is space and nobody covers. Before, it practically never did. Classic dribblers, wingers who cut inside, sprinters and technicians each do it their own way, poor dribblers pass. New switch: `one_on_ones`.
- **2.8** Good finishers take good shooting positions more often. When behind, teams about as strong as yours play bolder in steps from minute 60, 70 and 80. Fixed: looking up, shielding and carrying the ball were chosen but never carried out. Fixed: team strength could jump during a match and made the AI less accurate than intended. New switch: `attacking_intent`.
- **2.7** After winning the ball quick players start runs, three at most, while centre-backs and holding midfielders stay. Good passers try the quick ball, playmakers under pressure calm things down. New switch: `transition`.
- **2.6** Centre-backs carry the ball forward less often without cover. Number tens drift away more often when the winger comes inside. Your team-mates off the ball always read the situation fully.
- **2.5** Full-backs decide between overlapping, moving inside and staying back. Number tens react to the striker. New switches: `full_back_movement`, `number_ten_movement`.
- **2.4** Wingers cut inside or stay wide, holding and central midfielders balance each other. New switches: `winger_movement`, `midfield_balance`.
- **2.3** Fixed a fault that could crash the game. Strikers vary between running deep and dropping off. New switch: `striker_movement`.

## DefensiveAI

*Test status: 2.9 ran in eight full matches without a crash. 2.10 and 2.11 are tested offline only. Counter-pressing is not confirmed in a match yet. Neither are last-man fouls, frustration fouls and derbies.*

- **2.11** Fixed: the player who commits a foul and the player who is fouled were mixed up. The rule for a second yellow card, the derby rule and the card statistics in the log now look at the right player.
- **2.10** The opponent's holding midfielder keeps moving into the passing lane to your most dangerous player behind him. Player types from CalcioM stay after substitutions.
- **2.9** Strikers, number tens and wingers press when the team tactics ask for it: one goes for the ball, one closes the next pass. New setting: `forward_pressing` (on).
- **2.8** Holding and central midfielders follow their playing style. New setting: `midfield_types` (on).
- **2.7** Prepared for roles without the ball from CalcioM. Without them nothing changes.
- **2.6** Fixed: chasing the ball after losing it (from 2.2) hardly ever happened. Now the nearest midfielder or forward may chase it for up to 4 seconds, never more than one.
- **2.5** One on one, defenders stand side-on, close the middle and the strong foot and wait for a heavy touch. They roughly remember where an opponent usually goes. New switch: `one_on_one_defending`.
- **2.4** When behind, teams about as strong as yours move up and mark tighter in steps from minute 60, 70 and 80. When leading late, the AI drops deeper. Derbies are tougher and the referee lets light fouls go, pairs are in `CalcioM_Derbies.txt`. A second yellow needs a clearly harder foul, for both teams. AI players on a yellow card avoid contact. Fixed: team strength could jump during a match. New switches: `derby`, `derby_referee`, `chase_the_game`, `booked_careful`, `second_yellow`, `light_contact` (off by default).
- **2.3** Fouls with a reason: last man, tactical and out of frustration, never in a penalty area and never on a yellow card. Duels depend on the player's build. New switches: `last_man_foul`, `tactical_foul`, `frustration`, `body_use`.
- **2.2** Counter-pressing and dropping back after losing the ball, midfielders press by type. New switches: `transition`, `midfield_pressing`.
- **2.1** Holding midfielders fill in, the far full-back tucks in, number tens defend by type. New switch: `team_shape`.
- **2.0** Centre-backs play as a pair: one steps out, one covers. New switch: `centre_backs`.
- **1.9** Fixed the crash when an AI player received a pass. Defenders now recognise your skill moves and fake shots.

## KeeperAI

*Test status: 2.0 ran in eight full matches without a crash. 2.1 is tested offline only.*

- **2.1** Sweeper keepers offer themselves for the back pass when the lane is blocked. Same for both teams.
- **2.0** Sweeper keepers stand higher when the ball is far away and come out earlier. Defensive keepers stay on their line. New setting: `sweeper` (on).
- **1.9** The AI goalkeeper decides between a short pass, a long pass and a clearance. New setting: `distribution` (on).
- **1.8** Fixed a wrong note in `sider.log` after a normal exit. The goalkeepers behave as before.
- **1.7** Fixed a fault that could crash the game.

## Passes and Shots

*Test status: 2.11 ran in eight full matches without a crash. The trivela cross (LT+B) does not always come out yet, and some trivelas have no outside-of-the-foot animation.*

- **2.11** Knuckleball for power shots (LT+RT+X) from about 18 m by very good shooters. The goalkeeper already knows its path, so it is not harder to save for him than other shots. New settings: `knuckleball`, `ai_knuckleball` (both off).
- **2.10** Driven passes, chips, trivelas, curled balls and high through balls depend on the passer: clean from a rating of about 85, below that sometimes too hard, too soft or with too much or too little curve (at most 12 % power and 25 % curve). Pressure, the weak foot and fatigue make it harder. The direction is never turned. Low trivela passes are 11 % softer. Normal passes and all shots are not changed. New settings: `trivela_pass_power`, `skill_own_team`, `skill_ai`.
- **2.9** Trivelas, curled balls and finesse shots bend more for players with a high curl rating: nothing up to 70, full bonus of 25 % from 92. The target stays the same. The AI gets the same bonus. More power shots have an instep animation. New setting: `curl_bonus`.
- **2.8.1** Fixed a wrong note in `sider.log` after a normal exit. Passes and shots behave as before.
- **2.8** The AI opponent can use trivelas, driven passes, driven through balls, chips and power shots. New settings: `ai_...`.
- **2.7** Power shots are struck with the instep, more trivela kicks have an outside-of-the-foot animation.
- **2.6** Trivelas swing out and bend back onto your line. Settings, overlay and log are in English, so old setting names no longer work.
- **2.4** Trivelas arrive on the line you aimed at.

## Dribbling

*Test status: 0.1 ran in eight full matches without a crash. Pace and the LT feints were noticeable, the other parts are not confirmed yet.*

- **0.1** First version: bigger gap in pace and acceleration between quick and slow players, true form, close control and LT feints. Same formulas for both teams. Settings: `pace`, `acceleration`, `true_form`, `close_control`, `lt_feints` (all off).

## Fluid Motion

*Test status: early test version, its look is not confirmed.*

- **0.1** First test version.
