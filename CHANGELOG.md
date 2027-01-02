# Changelog

Every module has its own version. "Tested offline" means: checked against the game code, not in a match.

## Football AI

*Test status: 1.2.0 and 1.3.1 (plays like 1.3.0, logs more) each ran in a full match without a module error. The changes in 1.4.0 come from match logs and were tuned in simulations, the difficulty steps in 1.5.0 were set in simulations. The attacking changes in 1.6.0 come from match logs and were tuned in simulations. 1.8.0 ran in one full match without a module error, 1.9.0 ran in one too. What came after that was tuned in simulations.*

Known issue: the AI still plays very few high crosses.

- **1.12.0** HumanAI 2.44, DefensiveAI 2.28, KeeperAI 2.11. If you keep your ini, your values stay and the two new functions are off until you add their lines, see INSTALL.txt. Tuned in simulations.
  - When a team defends a corner, the best header of the ball marks the most dangerous one, the second best takes the next, and so on. He stays with him even if he runs past another defender. Weaker defenders lose their man more often. If he leaves the box, the defender lets him go and takes another man. Zonal players, the posts and the goalkeeper stay as the game sets them. Both teams, never the player you control: `corner_marking`.
  - Wingers, number tens and strikers of the AI take on a single opponent more often in your half if nobody covers him. They now decide before the ball is passed on, so there are fewer quick passes. An opponent who comes running at them does not trigger extra one on ones, so pressing still works. It depends on player type and the direct opponent, and getting past him is as hard as before: `duels_up_front`, needs `decisions_duels`.
  - AI players look up while a longer pass is on its way to them, so they see a close opponent sooner. Good players do it often, weak ones rarely. Part of `go_around_early`.
  - Strikers of AI teams close the gap to their midfield sooner on every level except Legend, where they were already closer. Counter-attacking teams still keep them higher. Part of `close_gaps`.
  - No extra pace or ratings.
- **1.11.2** HumanAI 2.43.1, DefensiveAI 2.27, KeeperAI 2.11. No new settings, your ini stays as it is.
  - Fixed: early avoiding could crash the game if a player's data wasn't loaded (`go_around_early`, new in 1.11.1).
- **1.11.1** HumanAI 2.43, DefensiveAI 2.27, KeeperAI 2.11. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt. Tuned in simulations.
  - The AI runs straight into a single opponent less often when it carries the ball. It moves into the free space next to him earlier, and if he comes along it shields or passes. Weak and tired players still miss him more often. Close it down well and you still get to the ball: `go_around_early`.
  - In a one on one the dribbler goes at the weak side of the opponent just before he reaches him, not right at him: `angled_duels`.
  - No extra pace or ratings. Your own team is not changed.
- **1.11.0** HumanAI 2.42, DefensiveAI 2.27, KeeperAI 2.11. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt. Tuned in simulations.
  - From Top Player up the AI learns from you during the match: `match_intelligence`.
    - It counts which side you attack, who you keep passing to and how often you play it in behind. All three levels learn the same way, from about the third time on, and forget about half after two and a half minutes. They answer differently.
    - Top Player: one defender stands a little tighter, and not on every attack. The pass you repeat usually stays on.
    - Superstar: the block moves over to your side, one man takes the lane of the pass you repeat and a second one covers behind him.
    - Legend: the same, but he lurks. The lane looks open until your passer has the ball. After winning the ball the AI prefers to break into the side you keep attacking from.
    - After winning the ball more players run into open space behind opponents who had gone forward: one on Top Player, two on Superstar, up to four on Legend. Two always stay back.
    - Superstar and Legend go into fewer one on ones when a second man covers, Top Player only when two do. On Legend the AI also controls the ball more often before passing and does not always pick the same one of two equal options.
    - On Superstar the number ten and the wingers come back further, on Legend the whole team except its fastest striker.
    - If you change your play, the other side has more room on Superstar and Legend.
    - It only counts what already happened in the match and never reads your buttons. Ratings, pace and accuracy stay the same. Press it well and it can still lose the ball. Below Top Player nothing changes.
  - Without the ball, strikers and number tens of AI teams drop back when the gap to their midfield gets too big, 6 m at most. Midfielders close up by up to 7 m instead of 5. Counter-attacking teams keep their strikers higher. All levels: `close_gaps`.
  - Fixed: after a goal and its kick-off, or after a throw-in, the AI team could act as if it had just lost the ball in open play and run off to press: `calm_restarts`.
- **1.10.0** HumanAI 2.41, DefensiveAI 2.26, KeeperAI 2.11. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt. Tuned in simulations.
  - When a second opponent closes in during a one on one, the AI player leaves the duel and passes or shields the ball. He also sees an opponent in his way a little earlier. Players who read the game badly often miss it and lose the ball. One on ones without a second man stay as they are: `protect_ball`, needs `decisions`.
  - An AI defender running next to a sprinting winger sprints too instead of jogging. Good defenders react sooner. His top speed and stamina stay as they are: `wide_sprints_pace`, needs `wide_sprints`.
  - The log now shows the gaps between defence, midfield and attack.
- **1.9.2** HumanAI 2.41, DefensiveAI 2.26, KeeperAI 2.11. If you keep your ini, your values stay and the new function is off until you add its line, see INSTALL.txt.
  - AI strikers and number tens with a man on them hold the ball up, turn or take him on, instead of passing with the first touch. It depends on player type, strength, technique, the opponent and how many team-mates are already up front. If a team-mate is free towards goal or a one-two is on, they still play it first time. Ratings stay the same and they can still lose the ball: `forwards_hold_up`, needs `decisions_first_touch`. Tuned in simulations.
  - Why: in 1.9.1 `decisions_first_touch` almost never worked with an opponent close by, so strikers kept passing with the first touch. It's still rare in a match. I'm working on it.
  - The log now says why the AI still passed with the first touch.
- **1.9.1** HumanAI 2.41, DefensiveAI 2.26, KeeperAI 2.11. Includes everything from 1.7.x, 1.8.0 and 1.9.0, which had no public release. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt.
  - One decision on the ball instead of many separate rules. The AI weighs up ratings, player type, the direct opponent, space and pressure: `decisions` with `decisions_duels`, `decisions_pressure`, `decisions_space`, `decisions_types`.
  - Good dribblers take on their man more often, a winger of a small team too if the full-back is weak. The chance to get past him is unchanged.
  - Without pressure the AI controls the ball first and then decides, instead of passing with the first touch: `decisions_first_touch`.
  - Up to three or four players fill different zones in the box: near post, far post and the edge of the box. At least two stay behind. Wingers stand higher when their team has the ball: `decisions_box`.
  - On Top Player, Superstar and Legend the AI spots good options more often. Ratings, pace and accuracy stay the same: `decisions_level`.
  - The AI knows who is already running forward, so runs come one after the other. Midfielders and full-backs join in earlier: `track_runs`, `support_early`.
  - Closed down with a pass on, the AI plays it earlier: `release_in_time`, only counts with `decisions_pressure = 0`. Only good shooters aim for the very corner: `corner_aim_by_skill`.
  - Defenders decide once whether to go in or hold the man off, and stay with a winger into the box: `decisions` in `[DefensiveAI]`, `wide_sprints_box`, `wide_sprints_challenge`.
  - A loose ball only counts as lost once an opponent touches it, so attackers keep going for it: `loose_ball`.
  - After minute 90 the module adds one line about the match to `modules/CalcioM_Matches.txt`: level, team strengths, score, shots and how often the AI passed, dribbled or lost the ball. No player or team names. The file stays on your computer and is never sent anywhere, you can delete it at any time. `match_log`, 0 writes nothing.
- **1.6.0** HumanAI 2.39, DefensiveAI 2.26, KeeperAI 2.11. If you keep your ini, your values stay and the three new functions are off until you add their lines, see INSTALL.txt. The fix works with your old ini.
  - Fixed: in 1.5.0 the stronger AI on Top Player, Superstar and Legend was off for most of the match. Now it stays on until the final whistle. Dynamic difficulty had the same weakness.
  - The AI no longer looks around for up to 2 seconds when somebody is free up front, and hardly at all after winning the ball: `play_forward_early`.
  - When a team-mate starts a run and the passer can see him, the AI plays it, from midfield too. How often depends on style, passer and pressure: `passes_into_runs`.
  - Number tens, midfielders and full-backs join the attack more often, depending on the team's style. At least two players stay back: `support_attacks`.
- **1.5.0** HumanAI 2.38, DefensiveAI 2.26, KeeperAI 2.11. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt.
  - The AI gets harder on the higher levels. Of the mistakes our modules add, 65 percent are left on Top Player, 30 on Superstar and 5 on Legend. Below Top Player nothing changes. This covers passing, shooting, late challenges, slow reactions and goalkeepers, also your own keeper: `stronger_on_top_levels`, `stronger_on_top_levels_strength`.
  - On these levels the AI also sees the free man and gets into the box more often, and every team plays its own style more clearly. No extra pace or ratings, and never more accurate than the original game.
  - Fixed: attackers stopped their run in behind although the pass was already played and they were onside. Also for your team-mates: `finish_runs`.
- **1.4.0** HumanAI 2.37, DefensiveAI 2.25, KeeperAI 2.10. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt.
  - Goalkeepers try to catch slow balls close to the body first instead of parrying them, if no opponent is near. The old rule came in too late and never kicked in in the match logs. Same for both keepers, hard shots are unchanged: `easy_catches_first`, needs `easy_catches`. `sider.log` shows why an easy ball was held or not.
  - Full-backs turn earlier when you sprint down the wing, run along on the inside and go for the ball if you push it too far ahead. A second defender covers. Weak defenders still get beaten, no extra speed: `wide_sprints`.
  - With space on the wing the AI plays it low to a free man in the box. If nobody is free, it goes to the byline or cuts inside, depending on the player: `wide_play`.
  - The AI looks further ahead and turns away from opponents earlier, the fix in 1.3.0 was not enough: `avoid_earlier`, needs `avoid_opponents`.
- **1.3.0** HumanAI 2.36, DefensiveAI 2.24, KeeperAI 2.8. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt.
  - Dynamic difficulty: if you keep doing better than the strength of both teams suggests, opponents slowly get better over several matches, and it goes back if you do worse. They make fewer of our extra passing and defending mistakes and go forward more. Never easier than the level you set, and clearly weaker teams only get a small part. Ratings, pace and shots stay: `dynamic_difficulty`, `dynamic_difficulty_max`.
  - Each difficulty level has its own progress, saved after minute 90 in `modules/CalcioM_Difficulty.txt`. Delete the file to start again.
  - Near the goal the AI looks for a free team-mate in a better position before it plays sideways or back or shoots from distance, and more players get into the box. Much less under pressure: `final_third`.
  - Fixed: the AI did not react to defenders who were backing off, so it kept running into them (`avoid_opponents`).
  - Attacking midfielders go wider if the coach wants wing play: `team_profiles`, needs CalcioM 2.4.1.
  - New defaults: `ai_error_pass_side` and `ai_error_pass_height` 1.6 (was 1.8), `team_gap_passes` 0.20 (was 0.35). With these two pass values set, `level` no longer changes the passing error. Put a `;` in front of them to let `level` decide again.
- **1.2.0** HumanAI 2.33, DefensiveAI 2.23, KeeperAI 2.8. Everything new is on by default and has its own switch. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt.
  - More dangerous going forward, depending on team strength, tactics, score, time left, home or away: `attack_drive`, `attack_drive_strength`. Simple free passes are safer. Under pressure the AI still loses the ball as before.
  - One-twos, cutbacks from the byline, and low or high crosses depending on who is in the box: `one_two`, `cutback`, `cross_height`.
  - The AI should no longer run straight into your players with the ball: `avoid_opponents`.
  - The back line holds after losing the ball and midfield stays closer to it: `hold_line`, `midfield_link`.
  - Full-back roles, a leader in the back line and header specialists: `full_back_roles`, `defence_chief`, `aerial_duels`.
  - Fewer bicycle kick clearances: `fewer_overhead_clearances`.
  - Attack and defence follow the tactics of the team: `tactics_attack`, `tactics_defence`.
  - Team profiles by coach, written by a later CalcioM version. Without that file the FL27 tactics count: `team_profiles`.
  - A second player type counts a little, if CalcioM gives a player one: `second_role`.
  - New slider `team_gap_passes`: how much less accurately a clearly weaker AI team passes.
  - Runs that fit together: `open_space`, `type_pairs`.
- **1.0.2** On by default now: `duel_values`, `light_contact`, `pressing_moments`, `easy_catches`, `claim_crosses`. If you keep your ini, your values stay.
- **1.0.1** HumanAI 2.31, DefensiveAI 2.21 and KeeperAI 2.8 in one module, since release 1.3.0:
  - One module and one ini instead of three. Your old values are taken over at the first start.
  - Fixed: after changing your team in the controller menu after kick-off, the AI modules come back after about ten seconds of play.
  - Body duels depend on the players: a strong dribbler stumbles less often, a weak defender can bounce off him. The same for both teams. New setting: `duel_values` (off).

## Movement & Control

*Test status: ran in one full match without a module error.*

- **1.0.5** Tuned in simulations. When you double tap sprint, good dribblers keep the ball closer. Both teams. If you keep your ini, it is off until you add the line, see INSTALL.txt: `short_burst_touch`.
  - While dribbling, from standing or running into a sprint: up to dribbling 70 as in the original, 12 percent shorter at 80, 25 percent shorter from 90.
  - On the first touch from a run: 2.5 instead of 3 metres at 80, 2 metres from 90. With the base values the first touch into a sprint could go 4 metres ahead, now it is 3 at most.
- **1.0.4** Tuned in simulations. After a fall or a slide a player cannot stumble or fall again for 0.75 seconds, not even from a hard hit. After a stumble he cannot stumble again right away, but a hard hit still brings him down. Both teams, also the player you control. He can still lose the ball: `steady_after_fall`. If you keep your ini, it is off until you add the line, see INSTALL.txt.
- **1.0.3** Tuned in simulations. Some animation packs hold a player until the very end of a standing tackle. Whoever played the ball can now move again sooner, at least 0.2 seconds after touching it. Both teams, also the player you control. Slides and missed tackles are unchanged, and with the original animations nothing changes: `tackle_recovery`.
- **1.0.2** Everything is on by default now: `pace`, `acceleration`, `true_form`, `close_control`, `lt_feints`, `play_on`, `direct_stick`. If you keep your ini, your values stay.
- **1.0.1** Dribbling 0.2, Fluid Motion 0.3 and Player Switch 0.2 in one module, since release 1.3.0:
  - One module and one ini instead of three. Your old values are taken over at the first start.
  - After a stumble players run on sooner if the ball lies in front of them. New setting: `play_on` (off).
  - Fixed: false alarm "STOPPED INSIDE OUR CODE" in `sider.log`.

## Passing, Shooting & Set Pieces

*Test status: 28 free kicks in training with 2.25: the four positions, laces, topspin and the earlier wall worked, under the wall 1 of 4 got through with the earlier wall on. With 2.26, 3 of 3 free kicks with the outside of the foot still flew like a normal shot. The module ran in one full match without an error.*

- **2.31** Normal passes, shots and headers are 5 percent slower for both teams. Tuned in simulations. If you keep your ini, it is off until you add the two lines, see INSTALL.txt: `slower_ball`, `ball_speed`.
  - The ball flies and rolls on the same path and just as far. A flat 20 metre pass at 65 km/h takes 2.20 instead of 2.09 seconds.
  - Passes arrive a little later, so they get cut out a bit more often. `ball_speed = 1.0` is the original.
  - Driven passes, power shots, chips, trivelas, free kicks, corners and penalties keep their pace.
- **2.30** Free kicks. Tuned in simulations.
  - Fixed: a free kick with very little power (below about 72 km/h) got turned into a high lob so that it still reached the goal. Now it stays the game's own kick, without any change from us. That also works with your old ini.
  - Fixed: the knuckleball free kick hopped up when it touched the ground, by up to 70 cm.
  - A last check throws our flight away if it is much faster or steeper than the game's shot. Then the normal shot flies.
  - Topspin (RB+X) depends on the taker: place kicking, curl and kicking power. From 89 as strong as before, around 80 about a fifth of it, 67 and below like a normal free kick. It goes wrong more often too: at 80 about every fourth one misses the goal, at 65 about every second. It flies too high or drops too early, the direction stays yours. Same for the AI: `topspin_by_ratings`. If you keep your ini, it is off until you add the line, see INSTALL.txt.
  - Known issue: some of you saw the ball jump straight into the net while the camera jumped too. We found the lob while looking for it, but could not rebuild the jump itself. If you still see it, please send your sider.log.
- **2.29** Power shots (LT+RT+X, also the low one) depend on the player now. If you keep your ini, your values stay and the new functions are off until you add their lines, see INSTALL.txt. Tuned in simulations.
  - Speed by kicking power: up to 62 hardly harder than the normal shot, from 90 as hard as before. Also for the AI: `power_by_kicking_power`.
  - Accuracy by finishing and kicking power, only for your power shots: weak shooters often shoot wide or over the bar, top shooters hit almost where you aim. Distance, pressure, the weak foot and fatigue make it harder. Normal shots, finesse shots and free kicks stay as they are: `power_accuracy_by_finishing`.
- **2.28** Low through balls of the AI are a little firmer if an opponent stands close to the lane, depending on the passer, 20 percent at most: `ai_through_ball_weight`.
- **2.27** Fixed: hard outside-of-the-foot passes hit out of the air could curl far too much. Known issue: we are looking into a crash report from free kick training.
- **2.26** Known issue: the curve on free kicks with the outside of the foot from the side doesn't work yet. They often fly like a normal shot.
  - On by default now: positions for penalties and corners, corner techniques, the RT+B and LB+B crosses, the earlier wall, knuckleball power shots, the free kick on LT+RB+X, and all of it for the AI. If you keep your ini, your values stay.
- **2.25** All changes since 2.18, when the module was called Passes and Shots:
  - Free kicks from four positions: hold LT and tap RB or LB, let go of LT, then shoot. New setting: `own_free_kick_position` (on).
  - Free kick techniques are on now: laces, topspin and knuckleball (`own_free_kicks`), and as an experiment the low shot under the wall (`own_under_the_wall`).
  - Walls jump around the kick instead of after it, for you and the AI. New setting: `wall_jumps_earlier` (off).
  - Positions for penalties and corners, and all positions for the AI. New settings: `own_penalty_position`, `own_corner_position` and the `ai_` versions (off).
  - Free kick with the outside of the foot, LT+RB+X. New settings: `own_outside_free_kick`, `ai_outside_free_kick` (off).
  - AI free kicks over or around the wall. New settings: `ai_free_kick_lob`, `ai_free_kick_around_the_wall` (off).
  - Fixed: after changing your team in the controller menu after kick-off, the AI team gets the module back after about ten seconds of play.

# Before 2.0.0

The seven single modules.

## HumanAI

*Test status: Ran in two full matches without errors. The clear chance shot and the corner tasks are tested offline only. If you change your team in the controller menu after kick-off, the AI plays like in the original for that match.*

- **2.28** All changes since 2.18:
  - The AI shoots when it has a clear path to goal in your box and nobody is close. Block the path or get tight and it has to pass or loses the ball. No bonus on aim or power.
  - The striker goes into the box when the ball is out wide. Also for team-mates you do not control.
  - High balls under pressure: the AI flicks on, lays back, heads sideways or clears, depending on who is free.
  - AI corners: players get tasks like near post, far post, edge of the box or staying back, and it is not always the same player who gets the ball.
  - Under pressure in its own third the AI plays it safe or clears it instead of dribbling.
  - Base values included. The base gameplay values come from "PS9 Ignite Soccer Special Z3 – How I Play Wide Range Keeper + Attack Variation + Ultra Defense" by SLKing, shared freely with the community. Our modules are built on top of them and change a lot of how the AI plays. Thanks SLKing!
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

*Test status: Ran in two full matches without errors. `hold_line`, `midfield_link` and `pressing_moments` are tested offline only.*

- **2.19** All changes since 2.11:
  - Second balls: players wait at the edge of the box before a shot and follow up on rebounds. Also your team-mates you do not control.
  - If nobody goes for your pass, the best placed team-mate comes to meet it.
  - Clearances go where they make sense.
  - Off by default: `pressing_moments` (deep teams press now and then), `hold_line` and `midfield_link` (team shape after losing the ball).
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

*Test status: Ran in two full matches without errors.*

- **2.7** All changes since 2.1:
  - Reads one on ones: he comes out earlier when the ball is far from the attacker's foot and stays when it is close. No extra speed, no better saves. Same for both keepers, `read_one_on_ones = 0` turns it off.
  - Off by default: `claim_crosses` (good keepers come for high crosses and hold them) and `easy_catches` (holds easy balls instead of punching them).
- **2.1** Sweeper keepers offer themselves for the back pass when the lane is blocked. Same for both teams.
- **2.0** Sweeper keepers stand higher when the ball is far away and come out earlier. Defensive keepers stay on their line. New setting: `sweeper` (on).
- **1.9** The AI goalkeeper decides between a short pass, a long pass and a clearance. New setting: `distribution` (on).
- **1.8** Fixed a wrong note in `sider.log` after a normal exit. The goalkeepers behave as before.
- **1.7** Fixed a fault that could crash the game.

## Passes and Shots

*Test status: Ran in two full matches without errors. All free kicks and the AI corner variety are tested offline only.*

- **2.18** All changes since 2.11:
  - Your own buttons: every technique has its own `key_` line in the ini.
  - The driven pass starts softer (`driven_factor` 1.4) and rolls out instead of stopping suddenly. Your old ini keeps its own value.
  - Trivelas use the outside of the foot more often. If the game has no fitting animation, only a little of the curve stays.
  - Two new crosses, off by default: `curled_cross` (RT+B) and `early_cross` (LB+B).
  - Experimental, off by default:
    - `own_free_kicks`: LT+RT+X laces, LT+X knuckleball, RB+X topspin. With `own_under_the_wall` also RT+RB+X, low under the wall.
    - `own_corners`: RT+B more curve, LB+B driven, RB+B high.
    - `ai_free_kicks`, `ai_under_the_wall` and `ai_corners`: more variety for the AI.
- **2.11** Knuckleball for power shots (LT+RT+X) from about 18 m by very good shooters. The goalkeeper already knows its path, so it is not harder to save for him than other shots. New settings: `knuckleball`, `ai_knuckleball` (both off).
- **2.10** Driven passes, chips, trivelas, curled balls and high through balls depend on the passer: clean from a rating of about 85, below that sometimes too hard, too soft or with too much or too little curve (at most 12 % power and 25 % curve). Pressure, the weak foot and fatigue make it harder. The direction is never turned. Low trivela passes are 11 % softer. Normal passes and all shots are not changed. New settings: `trivela_pass_power`, `skill_own_team`, `skill_ai`.
- **2.9** Trivelas, curled balls and finesse shots bend more for players with a high curl rating: nothing up to 70, full bonus of 25 % from 92. The target stays the same. The AI gets the same bonus. More power shots have an instep animation. New setting: `curl_bonus`.
- **2.8.1** Fixed a wrong note in `sider.log` after a normal exit. Passes and shots behave as before.
- **2.8** The AI opponent can use trivelas, driven passes, driven through balls, chips and power shots. New settings: `ai_...`.
- **2.7** Power shots are struck with the instep, more trivela kicks have an outside-of-the-foot animation.
- **2.6** Trivelas swing out and bend back onto your line. Settings, overlay and log are in English, so old setting names no longer work.
- **2.4** Trivelas arrive on the line you aimed at.

## Player Switch

*Test status: ran in one full match with one player without errors. Two people on one team is tested offline only.*

- **0.1** First version: the right stick picks the player you point at. Off by default, set `direct_stick = 1`.

## Dribbling

*Test status: 0.1 ran in eight full matches without a crash. Pace and the LT feints were noticeable.*

- **0.2** Only safer: runs without Sider's Lua compiler, which froze the game once. Why it did is not proven.
- **0.1** First version: bigger gap in pace and acceleration between quick and slow players, true form, close control and LT feints. Same formulas for both teams. Settings: `pace`, `acceleration`, `true_form`, `close_control`, `lt_feints` (all off).

## Fluid Motion

*Test status: early test version.*

- **0.2** Only safer: runs without Sider's Lua compiler, which froze the game once. Why it did is not proven.
- **0.1** First test version.
