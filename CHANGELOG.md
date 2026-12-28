# Cyberbane changelog

The major changes in each version, newest first. Your progress always carries over.

The expansions keep their own: [Nomad Expansion changelog](https://github.com/tfthushaar/CyberBane-MADMAX/blob/main/CHANGELOG.md) · [Corpo Expansion changelog](https://github.com/tfthushaar/CyberBane-CORPOCUNT/blob/main/CHANGELOG.md)

**Jump to:** [3.2](#32) · [3.1](#31) · [3.10](#310) · [3.0](#30) · [2.9](#29) · [2.8](#28) · [2.7](#27) · [2.6](#26) · [2.5](#25) · [2.4](#24) · [2.0 to 2.3](#20-to-23) · [1.x](#1x) · [0.1](#01)

## 3.2

### 3.2.0 (in progress, not released yet)
**New**
- **Rivals come in stages (experimental):** Word gets round that a Rival is asking about you. Then they tell you how
  they mean to come, and close in to wait for their moment: you stepping out of a shop or a car, finishing a job,
  walking onto their gang's streets, or night falling in their district. With no moment in three game hours, they
  come anyway. The Hub and the top line show how far they've got.
- **They have a plan (experimental):** A Rival with a name to defend is likelier to call you out to a place. A
  Grudge-Bearer leaves a calling card near you, and whoever goes to look meets them. A shaken Rival, or one with
  bodyguards, sends their people in first.
- **They know where you are:** When they come, they walk straight at you from out of sight instead of searching the
  district first, so the facedown is no longer lost to a long search.
- **The entrance (experimental):** As they walk up you see their name, gang, rank and your history, with a moment of
  slow time (setting: **Slow time as a Rival walks up**). Rivals who come unannounced skip the facedown and come in
  shooting, with a battle cry.
- **Slip them, or lie low:** Drive out of the district while they're on your trail and you lose them for a while,
  once. Staying home holds them off, but each game hour adds one more of their people to the meeting, up to two.
- **What's at stake:** A Rival's file in the Hub says what killing them pays and the rank they reach if they get
  away or put you down.
- **After the meeting:** Once the fight is over, one note says how it ended (they got away, you lost them, you let
  them live, they put you down, they died) and what it changed for them.
- **One meeting a day:** A Rival who met you or put you down doesn't come looking for you again that game day.
- **The street knows they're coming (experimental):** While a Rival is on your trail, their gang's people say so to
  your face, a friendly gang warns you, and once they're close passers-by mention somebody asking about you.
- **They remember (experimental):** A Rival opens a facedown with the scar you gave them, the friend of yours they put
  down, or the district where you lost them.
- **Hurt and talking:** Badly hurt mid-fight, a Rival shrugs it off out loud or loses their nerve, once a fight.
- **Where and when they choose:** Rivals call you out more by day on their own streets and less at night, and send
  their people first where their people are.
- **Overconfident:** A Rival who has killed you twice running brings half the bodyguards.
- **A turned Rival talks:** A Rival their gang threw out after you shamed them now texts you tips.
- **Rival files:** Home ground, and when they last crossed paths with you.
- **Street news:** Asking what's going on can turn up your stare-downs, one-on-one wins, trophies and the Rivals you
  ran out of town.
- **Ranks in your gang (experimental):** Join a gang and you start as a prospect. Duties, their enemies' Rivals put
  down, their people saved and streets they take raise you to soldier, lieutenant and right hand, each by a text from
  them, and a gathering in your honour for a new lieutenant. Their people greet you by rank.
- **Their one rule (experimental):** Each gang keeps one rule from its code: their district's people, a surrender, or
  no deals with their enemies. Break it and you're warned; again within a week and you're out. Dues are taken once a
  week, less at each rank and nothing at right hand.
- **Their enemies come first:** While you're one of them, their enemies' Rivals come for you before anybody else's.
- **Turning on them (experimental):** Kill one of theirs in cold blood in front of people and you're warned. Twice, or
  one of their Rivals, and you're a traitor: out, hated, and their Rivals come for you first for a week.
- **The right hand's word:** As right hand, when two of theirs fight over the chair, tell any of their people who
  leads, and it's settled without a shot.
- **On the Hub:** Your rank on your gang's card and on its ladder, and the crew who came from that gang rise with you.
- **The law (experimental):** NCPD keeps its own view of you on the Gangs screen. Every Rival you bring down and every
  cyberpsycho you put down alive raises it. At Friendly or better, officers say they owe you, NCPD pays a bounty on
  every Rival you bring down, and once a day an officer tells you where a Rival is lying low. Crimes are still crimes:
  the police hunt you as before.
- **Your crew on the map (experimental):** A district your crew takes now lists "Your crew" among its gangs on the
  world map (needs TweakXL).
- **Guide:** New pages on how a Rival comes for you, how to stay ahead of one, life in the gang, and the law.

**Changed**
- **The facedown:** 30 seconds to answer instead of 15, the "talk to them or draw" hint every time, and longer for
  them to walk up before it turns into a fight.
- **Whispers fit the moment:** What people say as you pass now fits who says it and what they can see. No night lines
  in daylight or downpour lines in a drizzle, no "big name" talk while you're masked, no residents' lines from
  gangers, no "call the cops" from the police, and district lines that hold anywhere in the district. Talk of a fight
  just over no longer assumes guns.
- **A lost boss isn't all they say:** A gang whose boss you killed still brings it up most, but says other things too,
  and lets it go once it's at peace with you.
- **Street fights end like fights:** A side down to its last one or two breaks and runs, and the other side takes the
  street. The side you stand with never runs. Off with combat morale.

**Fixed**
- Street news began in lowercase ("Heard about you. you put down...") and lowered your crew's names.
- A Rival from the gang you belong to could still be sent after you, and a Rival already lined up still came after
  you paid their gang off or stood with them.
- A district taken over twice still listed its first gang on the world map.

**For mod authors:** API level 10 (`Cyberbane.Api10`): `OfferSkipTime` and `WithdrawSkipTime` (Skip Time for something
of yours the player came early for), and `ConvoyStateLine` (a convoy of yours in the player's words, for your job line).

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**For translators:** new lines: every `Cyberbane-Approach-` line, `Cyberbane-Hunt-HUNTEDONYOURTRAIL`,
`Cyberbane-Hunt-HUNTEDCLOSE`, `Cyberbane-Settings-RivalEntranceSlow` and `Cyberbane-Settings-RivalEntranceSlow-Desc`,
`Cyberbane-Whispers-Coming*`, `-WestbrookWrongSide`, `-CityCenterSuits`, `-BusyDayForThatOne`,
`Cyberbane-RivalMoments-Open*` and `-Hurt*`, `Cyberbane-RivalTimeline-TurnTextTips`, `Cyberbane-Hud-RivalHomeGround`,
`Cyberbane-Hud-RivalLastCrossed`, `Cyberbane-Guide-RivalComing*`, `Cyberbane-Guide-RivalAhead*` and
`Cyberbane-Guide-Name-Tips`, `Cyberbane-StreetEvents-RoutWon`, every `Cyberbane-GangRank-` line and
`Cyberbane-Guide-InTheGang*`, every `Cyberbane-Law-` line, `Cyberbane-Guide-TheLaw*` and `Cyberbane-Api-ConvoyLine*`.
Changed in English: `Cyberbane-Guide-Events-Tips`, `Cyberbane-Settings-RivalSurprise-Desc`, `Cyberbane-TalkMore-Heard`
(its `{0}` is now a whole sentence with a capital letter), and eleven whispers reworded to fit any time and place
(rain, a fight just over, Kabuki, Westbrook, City Center, Santo Domingo, Dogtown, the netrunner line). Some keys keep
their old names (`KeepItDownThisIsJapantown` now says Westbrook): go by the English, not the key. `python
tools/translate.py update` marks them all.

## 3.1

### 3.1.1 (28 December 2026)
**New**
- **A truce with the side you stood with (experimental):** Take a side in a street fight and that gang leaves you be
  for a game day. It sends nobody, its Rivals hold off, and its people on the street let you pass. Kill one of theirs
  and the truce is over. The Hub shows TRUCE on the gang.

**Fixed**
- **Trophies you can really use:** Taking a Rival's gorilla arms gave you an item you could never see or equip. Chrome
  arms only gangers wear (gorilla arms, mantis blades, monowire, projectile launchers) now come as your own kind, in the
  damage they dealt, at a quality fit for your level. When they carried nothing you could take, you're told so.
- **Nobody walks up mid-conversation (experimental):** Rivals, crews, bounty hunters, wannabes and gang clashes wait
  while you're talking, shopping or looting, and give you a moment after a conversation, a menu, a load or a job. The
  Hub says when they're waiting on you.
- **A fight you took a side in stays that fight (experimental):** While you fight beside the side you chose, and for
  three minutes after, nobody else is sent at you, and those kills don't set their gang's crews on you. Corp response
  teams wait for it too, with Corpo 1.0.13.
- **Couriers that can't get to you say why (experimental):** Waiting at the start of a courier, freight run or convoy,
  you're told what keeps its cars away: no road near, too many people about, or you're standing where they'd be seen
  coming. Wait a couple of minutes more and it comes from further off instead.
- **Takeover pins stay:** A district your crew took stays pinned on the map while you hold it, and goes when you lose
  it.
- **Join my crew with Night City Allies (experimental):** The choice is only offered in a running game, and a problem
  with it now leaves the choice out instead of upsetting the menu.

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**For translators:** new lines: `Cyberbane-Truce-Begins`, `Cyberbane-Truce-Broken`, `Cyberbane-HubWeb-TRUCE`,
`Cyberbane-RivalMoments-NothingWorthTaking`, `Cyberbane-SafeAreas-YouAreTalkingToSomeone`,
`Cyberbane-SafeAreas-YouHaveAMomentToYourself`, `Cyberbane-SafeAreas-YouAreInSomebodySFight`,
`Cyberbane-Api-ConvoyNoRoom`, `Cyberbane-Api-ConvoyNoRoad` and `Cyberbane-Api-ConvoyInSight`. Changed in English, same
key: `Cyberbane-Settings-Trophies-Desc`.

**Updating:** extract over 3.1.0. Progress carries over. Corpo 1.0.13 goes with it (it works with older Cyberbane too).
Nomad 1.0.9 is unchanged and works with it.

### 3.1.0 (26 December 2026)
**New**
- **Pay a gang to call off its Rival (experimental):** Talk to someone from a gang that's friendly with you or allied,
  pick "Let's talk business" and ask them to make one of their Rivals stop. Pay their price and that Rival is square
  with you for good.

**Fixed**
- **Translations load on Codeware 1.23.0:** With the new Codeware every line showed in English. They load again, on
  1.23.0 and on older versions.
- **Texts show what was sent (experimental):** Cyberbane's texts could all read "This is long message, from someone
  important". Every line now shows its own words.
- **Calling it even ends it:** A Rival you call it even with stays in Night City, square with you, and never comes
  looking again. Rivals still "resting" from an earlier call become square with you within a day.
- **Your squads stay on your side (experimental):** After a war fight or a turf defence, your squads could wear the
  colours of a gang that hates you and turn on you as they walked off. They now come in the colours of a gang that
  doesn't, or as Afterlife solos with Phantom Liberty, and stay friendly until they're gone. Your crew walking home
  stays friendly the same way.
- **Corp and Nomad crew jobs are back:** "Give it to my crew" on a Corp contract, and the Nomad crew job, show again
  whenever one of your crew is free. Anyone at home or on a corner counts, and the corner breaks up when they leave.
  With "Crew jobs" off they no longer show only to say nobody can go.
- **Gang favours don't vanish:** While you have a job open, or a gang has just given you one, "Need a hand?" stays on
  the list, greyed, and says why.
- **The crew's money runner** now says the money is in your account, which is where it always went.
- **Tips about a Rival come again:** After you found a Rival at their hideout, or they named a place to meet, tips
  about them could stop for good.
- The Hub's help and the guide now say that "Name, nickname and look" also changes a crew member's look.

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**For translators:** new lines: `Cyberbane-TalkTopics-GetRivalOffMyBack`, `Cyberbane-TalkTopics-RivalAnswersToUsEb`,
`Cyberbane-TalkTopics-PayEbTellThemToLetItGo`, `Cyberbane-TalkTopics-DoneRivalLetsItGo`,
`Cyberbane-TalkTopics-NobodyOfOursIsAfterYou`, `Cyberbane-RivalLife-SquareWithYou`, `Cyberbane-Hud-SQUAREWITHYOU`,
`Cyberbane-Hud-TheyAreSquareWithYou`, `Cyberbane-Hud-TheirGangTalkedOutOfIt`, `Cyberbane-StreetTalk-NeedAHandAfterYourJob`
and `Cyberbane-StreetTalk-NeedAHandNotYet`. Replaced: `Cyberbane-CrewJobs-IllRunTheMoney`, `-RunJumped` and
`-RunDelivered` by `Cyberbane-CrewJobs-IllBringYouTheMoney`, `-RunJumpedOnTheWay` and `-RunPaidYou`, and
`Cyberbane-Hud-HelpRename` by `Cyberbane-Hud-HelpRenameAndLook`. Changed in English, same key:
`Cyberbane-Settings-CrewJobs-Desc`, `Cyberbane-Guide-CrewJobs-How`, `Cyberbane-Guide-Rivals-Do`,
`Cyberbane-Guide-Rivals-Settings` and `Cyberbane-Guide-CrewWork-Do`.

**Updating:** extract over 3.10.0. Progress carries over. Corpo 1.0.12 and Nomad 1.0.9 are unchanged and work with it.

## 3.10

### 3.10.0 (22 December 2026)
**Fixed**
- **No more crash opening the map:** Pressing M could end the game, most often near one of Cyberbane's pins or with
  another mod's markers on the map (CustomMapMarkers among them). Cyberbane now leaves every pin that isn't its own
  alone, and never looks at a pin while the map is still putting it down.
- Cyberbane's pins still sit above fast travel points on the map. Places the map only remembers now sit there too.

**Updating:** extract over 3.0.9. Progress carries over. Corpo 1.0.12 and Nomad 1.0.9 are unchanged and work with it.

## 3.0

### 3.0.9 (22 December 2026)
**New**
- **A guide in the Hub:** Press "Guide" at the top right of any Hub screen. Short pages explain everything Cyberbane does,
  how to get it started and what to do when it isn't working for you. Every page says how it works, what to do, what's
  good to know and which settings change it. It opens on the page about the screen you're on, and each page has a button
  that takes you to what it's about. The Nomad and Corpo expansions have their own chapters in it.
- **Your crew can stay on its corner:** On streets your crew holds, the ones hanging out there come over and walk with you.
  Turn off "Crew joins you on its streets", under Your crew, and they leave you be. Tell one "Come walk with me." when you
  want them along.
- **Names in any language (experimental):** Your crew, its members, their nicknames and your squads can be named in
  Chinese, Japanese, Korean, Cyrillic or with accents, typed or pasted.

**Fixed**
- **Job pins no longer hide under fast travel pins:** With TweakXL installed, a pin for something you can do is always
  drawn on top, on the map and the minimap.
- **Jobs start when you get there (experimental):** You could stand at a pin with nobody coming, and skipping time didn't
  help. People you've come to meet no longer stay away because of another job's marker down the road, a street full of
  gangers makes room for them, and if you skipped past the hour they still come. When something really is in the way, a
  message tells you what.
- **Letting somebody go is easier to find:** The help beside "Orders for" now says that's where you let a crew member go.
- **Translated text fits:** Lines in Chinese, Japanese, Korean and Cyrillic were cut to a half or a third of their room on
  the Hub, sometimes in the middle of a letter.
- "Call off the war" always asks twice. It could stay armed after you looked at another screen.
- The Hub keeps the blank lines its text was written with. On the Gangs, Rivals, History and war screens every paragraph
  ran into the next.

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**For mod authors:** extension API level 8: pages of your own in the guide, hiring somebody from a group you asked for, why
the crew has no room, and four buttons on a Hub card instead of three. See "For mod authors" in the README.

**For translators:** new lines: everything starting `Cyberbane-Guide-` (the guide: 161 lines. The ones ending `-How`, `-Do`,
`-Tips` and `-Settings` are lists with one point a line, so keep every `\n`, and words in quotes have to match your buttons
and settings), `Cyberbane-Settings-CrewWalksWithYou`, `Cyberbane-Settings-CrewWalksWithYou-Desc`,
`Cyberbane-CrewHome-AskWalkWithMe`, `Cyberbane-MapPins-CornerDescAsk`, `Cyberbane-SafeAreas-AJobIsRightHere`,
`Cyberbane-Api-HeldHere`, `Cyberbane-Api-ConvoyEarly` and `Cyberbane-Hud-HelpOrdersFor`, which replaces
`Cyberbane-Hud-HelpOrders`.

### 3.0.8 (21 December 2026)
**New**
- **Choose how close enemies appear:** "Nearest an enemy appears", under How often they come, goes from 25 to 100
  metres. 25 is the default and how it has been. Higher keeps everyone sent after you further off and they walk in from
  there, so a fight at a place you're already standing at starts a little later. Your own crew can still turn up closer.

**Fixed**
- **Fast travel terminals work again:** Looking at a terminal, a door, a vending machine or anything else you can use,
  F is the device's, not "Talk" for whoever stands beside it. Turn to the person and talk comes back.
- **Every gang war fight has a marker:** A fight you can join no longer goes without a place when you haven't found a
  fast travel point in that district. It's set elsewhere on the gang's ground, and if nowhere is known yet your crew
  keeps looking and texts you when they find it. A counterattack on your streets and a friend's call for help get their
  marker the same way.
- **Your crew comes home to small places (experimental):** In a stronghold as small as a motel room, nobody ever showed
  up while you were inside. Now they walk in from outside. The second one home also gets a spot of their own when
  there's no room beside the first.

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**For translators:** new lines `Cyberbane-Settings-SpawnFloor`, `Cyberbane-Settings-SpawnFloor-Desc` and
`Cyberbane-GangWar-PlaceFound`.

### 3.0.7 (21 December 2026)
**Fixed**
- **No more crash a few seconds after loading** on game 2.31, or on any game version with Mod Settings 0.2.24 or
  older, when Street Allegiance isn't installed. Nothing else changes, and your progress carries over.

### 3.0.6 (19 December 2026)
**New**
- **Share a district (experimental):** A gang that is friendly or allied with you may text you an offer: your crew and
  theirs run a district together. Say yes and whoever is in the way turns on you. You fight them one war at a time, with
  your friends beside you, then split the streets and the money. Every few days somebody comes to take it back: go
  yourself, send your crew, or leave your friends to it. Eleven deals, in every district except Dogtown and City Center.
  The offers are also on each gang's page in the Hub.
- **Works with Street Allegiance:** Gangs you pick there leave you alone in Cyberbane too. Nobody of theirs comes after
  you, and a war your crew had with them ends.
- **Works with Car Modification Shop and Personal Mechanics:** Mechanics keep their own conversation, with no Cyberbane
  talk prompt in the way.
- **V speaks more:** 24 more of the things you can say to people on the street are now spoken in V's own voice.

*Experimental: new, and not yet tested much in play. If it misbehaves, please report it.*

**Changed**
- **Nobody appears on top of you:** Enemies now turn up at least 25 metres away and walk in, whatever sent them. Your own
  crew turns up at least 8 metres away.
- **No parties with the enemy:** A gang your crew is at war with no longer holds recruitments, celebrations or sit-downs
  around you.
- **A crew member's weapon (experimental):** With "Their own weapon in their hands" on, they keep using the weapon you gave
  them instead of going back to their own after the first fight. If they die or leave, it always comes back to you as it
  was.
- **Easier to find:** The setting for how long messages stay up is now called "How long messages stay on screen", under
  Messages and HUD.
- **Lighter on your game:** Cyberbane does less work in crowded streets and big fights. Nothing about how it plays changes.

**Fixed**
- The History page, the morning brief and street gossip no longer show code names instead of words for some of the things
  you did.
- On setups where mod texts don't load, talk, messages and the Hub now show real words instead of codes, and a message tells
  you about it. The Mod Settings page itself can still show codes there (like Cyberbane-Settings-Enabled): that needs
  Codeware working.
- A robot you hack a second time follows and fights for you again, instead of standing still.
- "A new look next time" for a crew member no longer undoes itself when they are standing near you.
- A weapon lent to a crew member from your stash no longer stays marked as lent after they're gone.
- A war on a gang you had never fought now has people in it straight away, not only after you load a save.
- Brokers answer when you send them the same text twice.
- Your crew no longer tries to sit in a seat a modified car doesn't have.

**For translators and add-on authors**
- **A new tool does the dull part.** `translate.py` makes a file ready to translate, brings an old translation up to date
  (your work stays, new lines and changed lines are marked) and lists mistakes. See "Translating" in the README.
- An NPC of your own mod with their own conversation: give their record the tag `Vendor` and Cyberbane leaves them to it.
- New lines: everything starting with `Cyberbane-Pact-` (sharing a district), `Cyberbane-Crew-LogDuelWon`, `LogDuelLost`,
  `LogHit`, `LogHitLost`, `LogBag`, `LogTax` and `LogHarsh`; `Cyberbane-Hud-LogFavourKilled`, `LogRansomTrap`, `LogSpokeFor`,
  `LogBetrayal`, `LogGoodsSold` and `LogStronghold` (each also with `Somebody`); `Cyberbane-Hud-SetByAllegiance`,
  `SetToByAllegiance` and `AllegianceDecides`; `Cyberbane-GangWar-EndAllegiance`; `Cyberbane-HubWar-PastAllegiance` and
  `LogEndAllegiance`; `Cyberbane-StreetEvents-OffForTheWar`; `Cyberbane-SafeAreas-OnlyRightBesideYou`;
  `Cyberbane-Localization-NotLoading`. `Cyberbane-Probe` stays as it is.
- Changed: `Cyberbane-Settings-MessageHold` and `CrewWeaponInHand-Desc`. What V says for 24 options now matches the
  recording: `Cyberbane-StreetTalk-GreetEveningOfficer`, `AskQuickQuestionOfficer`, `AmbushTipWhereSLyingLow`,
  `AntagonizeShouldnTYouBeEating` and `IntimidateBackOffBadge`; `Cyberbane-StreetPay-PayEbYouDidnTSee` and
  `NobodyHearsAboutThisUnderstand`; `Cyberbane-StreetStories-AskYouSawWhere` and `PayEbYouNeverSawMe`;
  `Cyberbane-TalkTopics-AskAnyoneLookingForMe`, `PayEbForSafePassage`, `PayEbMakeTheCall` and `PayCallOffTheCrewYou`;
  `Cyberbane-TalkMore-AskWhatAmIWorth`; `Cyberbane-War-PayEbProtection` and `LieArePlanningAHitOn`;
  `Cyberbane-Allies-WatchMyBackSomeOfYours` and `PayEbAndYouTellThem`; `Cyberbane-Crew-StreetRecruit`;
  `Cyberbane-CrewJobs-SellBack` and `SellTo`; `Cyberbane-RivalLife-SetOnIsTheOneYou`; `Cyberbane-Hunted-PayEbTellThemYouDidn`;
  `Cyberbane-Stronghold-AskHowIsThePlace`.
- Six map lines (`Cyberbane-Hud-MapCrewLives`, `MapCrewWar`, `MapCounter`, `MapTaxOwed`, `MapCrewHome`, `LogShowing`) read the
  same as before; their line breaks are now written as `\n`.
- Dropped: `Cyberbane-Name`, `Cyberbane-Settings-ClaimHelp` (and `-Desc`), `Cyberbane-PhoneMessages-Ripperdoc` and
  `NoCallerID`, `Cyberbane-CrewKit-WeaponWhereTheyFell`, and eight lines only ever written to the log.

### 3.0.5 (17 December 2026)
**New**
- **Brokers wait to be asked (experimental):** A new setting under Word on the street. The local brokers keep what
  they hear about you until you text them "Anything for me?". The first time one has news, they only text to say so.
  Off by default.
- **Grudges take time (experimental):** A new Rivals setting: how many in-game hours pass before someone you spared,
  or who got away, comes back as a Rival. 0, the default, keeps it as before. Rival frequency still sets how often it
  happens at all.
- **Surprise Rivals (experimental):** A new Rivals setting: the chance that a Rival comes without warning even with
  "Rivals warn you first" on. 0 by default.
- **Nickname order:** Where a nickname sits in a name is now a line translators can change, so it can come before the
  name.

*Experimental: new, and not yet tested much in play. If one misbehaves, please report it.*

**Changed**
- **Gang business off busy corners (experimental):** Sit-downs, street fights and gang war fights, going after the boss
  included, now move off the corner when police or a crowd are standing there, so the NCPD isn't dragged in. The map
  marker moves with it.
- **Passer-by tips:** Tips from a passer-by (who is hanging out where, who is asking about you) now need someone
  actually nearby, and turning Whispers off turns them off.
- **Allied gangs leave your crew alone:** A gang that is friendly or allied with you, or one you set to leave you
  alone, no longer declares war on your crew or comes for your corners.

**Fixed**
- At an execution, the prisoner you save no longer turns on you after you shoot their captors.
- Psycho Whisperer now counts cyberpsychos you put down alive, including the game's own cyberpsycho sightings.
  Killing one afterwards takes it back.
- Enemies no longer appear inside closed buildings you can't get into.
- Convoys you wait for at their start (Corpo couriers, Nomad caravans) now make room for themselves and look further
  down the street for a hidden spot to appear, instead of sometimes never showing up.

**For translators and add-on authors**
- New lines: `Cyberbane-CrewBonds-NameWithNick` and `NameWithNickShort` (where the nickname goes in a name),
  `Cyberbane-RealPhone-BrokerHasWord`, `AnythingForMe` and `BrokerNothing`, `Cyberbane-Settings-BrokersWait`,
  `RivalGrudgeHours` and `RivalSurprise` (each with `-Desc`).
- Changed: `Cyberbane-Settings-Whispers-Desc`.

### 3.0.4 (14 December 2026)
**New**
- **Netrunning:** Got a cyberdeck? A ganger who surrenders can have their bank account drained. **(Experimental)**
  Hack an access point inside a Rival's stronghold to steal from their gang and see its guards on your map. Can be
  turned off in Mod Settings.
- **Hacked robots fight for you (experimental):** When a quickhack turns a drone or android to your side, it now
  follows you and fights with you until the hack wears off.
- **Crew nicknames:** When you rename a crew member in the Hub, you can now choose their nickname or remove it. A
  setting turns crew nicknames off completely.
- **Crew looks (experimental):** In the Hub, keep a crew member's current appearance (including one from Appearance
  Menu Mod), or give them a new one next time they show up.
- **Bonuses and profit sharing:** Give a crew member a cash bonus to raise their loyalty, or split 5, 10 or 20% of the
  crew fund among everyone once a week.
- **Crew parties:** After you take a district or win a gang war, your crew throws a party at your stronghold. Drop by
  within 3 days and they like you more.
- **Old stories:** When you sit down with a crew member, they sometimes bring up a job you did together.
- **More voice lines:** Nine more of your dialogue choices are now spoken in V's real voice, and people who back down
  now sound like they're giving in instead of begging.

*Experimental: new, and not yet tested much in play. If one misbehaves, please report it.*

**Changed**
- **Titles reworked:** Every title now gives bonuses that match its name: war titles help in gang wars, Rival-hunting
  titles pay more for Rivals, crew titles make your crew happier. Each title's card in the Hub says exactly what it
  does.
- **Konpeki Ghost is harder to earn:** finish The Heist, have Ghost (stealth) as your play style, and take down 25
  enemies without being seen. Finishing The Heist alone used to give it to everyone.
- **Shorter talk menus:** When a ganger surrenders, the options to rob, ransom or hand them over are grouped under one
  choice, "What happens to you?"
- **Districts at 99%:** the district card now explains that 99% is the maximum (local gangs always keep a small
  foothold) and that you already get every benefit.

**Fixed**
- Rivals and apex squads were nearly unkillable with slower weapons like sniper rifles (around 50 headshots). Every
  weapon now takes them down in about the same time, and headshots do more damage.
- Rivals could keep enemy abilities like invisibility and suddenly appear right next to you. They no longer have them.
- Gang fights you joined could go on forever when some fighters were stuck inside a building or on a roof. Fighters
  who stay out of it no longer keep the fight going.
- The Kingpin title now really gives the extra street tax its description promised.
- Fixed a possible crash when bodies or cars were cleaned up just as they were unloading behind you.
- A convoy, a Rival on your phone or a gang war no longer treats someone as beaten just because they were unloading as
  you drove off.
- After many bounty hunters, killing one could pay for and rank the wrong hunter. Fixed.
- Fixed a rare crash when a fight broke out near a gang that's friendly with you.
- Someone who just dropped their hands-up pose no longer walks off to an old destination after being told to stop.

**For translators and add-on authors**
- New lines: everything under `Cyberbane-Netrunning-`, `Cyberbane-CrewBonds-`, `Cyberbane-Allies-Fate`, the new
  `Cyberbane-Hud-` lines for nicknames and looks (`ANicknameForThem`, `TypeANickname`, `SaveTheNickname`, `TheirLook`,
  `KeepTheLookTheyHaveNow`, `ANewLookNextTime`, `LookKept`, `LookNewNextTime`, `LookNotHere`, `LookUnreadable`, their
  `Help` lines, `CrewTopShare`), `Cyberbane-Settings-Netrunning` and `CrewNicknames` (each with `-Desc`),
  `Cyberbane-StreetEvents-FightBothDown` and `FightCameToNothing`, `Cyberbane-TitleEngine-FinishTheHeistThenBoth`,
  `HeistDone` and `HeistNotYet`, and the title effects `Cyberbane-Titles-PerkWarlord`, `PerkSeasonSurvivor`,
  `PerkPartyCrasher`, `PerkTrophyHunter`, `PerkMade`, `PerkRivalBreaker`, `PerkMaxTacProblem` and
  `Cyberbane-CrewTitles-PerkConqueror2`, `PerkFamilyHead2`, `PerkKingmaker2`, `PerkBloodThicker2`, `PerkIronHand2`,
  `PerkOneRoof2`.
- Changed, now V's recorded words: `Cyberbane-RivalLife-CollectYouOweMeYourLife`, `Cyberbane-RivalMoments-CallItEvenILetYou`,
  `Cyberbane-CrewHome-AskYes`, `AskNo`, `Cyberbane-Mercy-PayLine`, `CarLine`, `LeaveLine`, `RefuseLine`. Also changed:
  `Cyberbane-Hud-RenameThem`.
- Gone: `Cyberbane-CrewTitles-PerkConqueror`, `PerkFamilyHead`, `PerkKingmaker`, `PerkBloodThicker`, `PerkIronHand`,
  `PerkOneRoof`, `Cyberbane-TitleEngine-FinishTheHeistOrDoBoth`, `Cyberbane-Titles-EnemiesAre10MoreLikelyTo`,
  `EnemiesAre15MoreLikelyTo`, `RewardsForKillsPay10More`, `RewardsForKillsPay15More`, `RewardsForKillsPay40More`,
  `PeopleReadYouAs10More`, `CrewsRivalsAndApexSquadsLeave`.

### 3.0.3 (13 December 2026)
**Fixed**
- The Tetratronic Rippler's Overclock no longer spreads Reboot Optics and Weapon Glitch to people on your side: a gang
  you've sided with, your crew, help sent your way, or anyone friendly to you. The same goes for the perk that spreads a
  hack to the rest of a squad.

**For translators and add-on authors**
- Rival names can be translated: a new section, `DefineNames`, has one line per name, and crews, bosses and heavies
  read their names from the same lines. Like nicknames, a translated name changes only what you read, so switching
  language renames nobody in a save.
- `AddFactionNames` for a faction that already has names adds yours to the end of its list. A second list was
  ignored before.

### 3.0.2 (12 December 2026)
**Fixed**
- People you talk to on the street always answer now, and you always get the info you paid for. With the game's
  subtitles off, their replies could be swallowed by **How much you hear** or by Messages Off. They now show on
  Cyberbane's own subtitle line every time.
- Gang war: being at the marker when the hour comes counts. If their people never show, the job is yours (a lieutenant
  who never comes out is a draw), and nobody of yours is hurt or taken. The same goes for a move of theirs against you.
- Gang war: a fight you win on screen is always credited to you. Crew members fighting beside you are no longer hurt,
  killed or "taken" on paper afterwards.
- Gang war: Second Heart bringing you back up no longer counts as losing the fight.
- Gang war: paying them off or scaring them off at a parley mid-fight, or ending up at their mercy, now settles the
  fight the way it really went.

### 3.0.1 (11 December 2026)
**New**
- **At their mercy.** Lose a fight to a gang and it isn't always the end. If they hate you, they finish you. If not,
  they put you down and name their price: eddies, one of your cars, or staying out of the district for 3 days. Say
  nothing and they help themselves to some of your cash. A gang you've spared before just gloats and leaves. You can
  also give up mid-fight with a key you pick under **Being hunted**.
- **What they call you.** Lose to a gang, give up, or keep running from their Rivals, and they give you a name. While
  it sticks, their people are harder to scare. Beat that gang and the name goes, and they give back any car they took.
  Clean, Crude or Off.
- **Crew health bars.** Your crew's health on the left of the screen in a fight. Can be turned off under **Your crew**.

**Fixed**
- Places where something happened no longer leave markers in the world and on the minimap after it's over. They stay on
  the map for a day, as before.
- Gangers called off after a parley no longer stay frozen in place, still marked on your map, if they were mid-fight
  when the deal was made.

If you ever uninstall Cyberbane, turn **At their mercy** off for a minute first so any car a gang holds comes back.

### 3.0.0 (10 December 2026)
**Fixed**
- A Rival who steps in to help ("Nobody kills you but me") no longer shoots the gang you sided with, and that gang no
  longer turns on you.
- Gangers who sided with you and got knocked down no longer follow you around for good. Same for expansion bodyguards.
- A crew member who arrives late no longer shows up next to you as a hostile ganger.
- Two crew members no longer head for the same seat in your car.
- With **Rivals warn you first** off, you really get no warning now.
- The "asking around about you" warning no longer goes missing in Phone mode.
- Your crew's "I'm coming" note when they chip in now respects **Messages Off**.
- Expansion convoys no longer count as broken just because you fell behind, and their loot no longer lands in the wrong
  place.
- **Start over** now also resets your crew's cars.

## 2.9

### 2.9.9 (9 December 2026)
**Fixed**
- A crash to desktop at the end of a gang event or war fight you fought beside a gang. Cyberbane could field the gang's
  civilians (an Aldecaldo camp mechanic, say) as its fighters. They cowered instead of fighting, and the game crashed
  when they were sent home. Now nobody Cyberbane fields, recruits or turns into a Rival is a civilian, and the game's
  follower clean-up never runs on a body whose senses never started, whatever starts it. Civilian gang templates and
  Rivals already in your save are put right when you load.
- A gang's civilians are no longer turned on you on sight, or pulled into street clashes, by a gang at war with you.

**Changed**
- Works on Cyberpunk 2077 2.51.

### 2.9.8 (9 December 2026)
**Fixed**
- A convoy from an expansion (a Corpo freight run or courier, a Nomad convoy) could be "not met at its start" while you
  were standing at its marker. It now waits at its start while you wait there, until its cars can be put down out of
  your sight, for a few minutes at most.

### 2.9.7 (8 December 2026)
**Added**
- **Recruit on the street.** Talk to a ganger of a gang that isn't against you and pick **[Recruit] I'm putting a crew
  together.** Each one answers once. The bigger your name in that district and the warmer their gang, the likelier a
  yes; a gang only neutral to you minds a little.
- **A first crew member sooner.** Until your crew has two people, brokers text you solos far more often, and before
  anyone knows your name.
- **Know what you've walked into.** Walk up to a gang event and a card tells you what it is and what you can do: hit a
  racket and the cash is yours, break up an arms deal for the crate, stop an execution and the prisoner walks.
- **Squads grow without turf too:** a couple of people a week on your name alone, and about four a week with one of your
  crew on recruiting work. The Squads page now says how they grow.
- **Crowd Gangers:** its street gangers are left to it. Cyberbane gives them no orders, doesn't hold them still when you
  talk to them, never changes how they see you and doesn't pull them into its clashes. Killing them still counts.
- **Edgerunner Expanded:** works alongside. A gang it makes friendly to you is never turned on you, and its crews and
  chasers are left to it.

**Changed**
- A racket is worth hitting: 1,500 to 2,250 eddies, plus 250 for each of theirs guarding it (it paid 350 to 700, less
  than a single bagman).
- Messages stay up long enough to read: a long one stays longer, up to about fourteen seconds.
- A Rival's stronghold goes to one of your old gig compounds before an NCPD job's corner.
- War orders say when they happen: the crew goes in within the hour of game time, so close the Hub and you'll hear how
  it went. When you lead one, it says to go to the place on your map.
- A spare copy of an implant you also have installed is marked "spare: you wear another" in the crew's chrome list.
- When a crew member asks for a day off, the message says where to answer: in their thread, or on the Hub under their
  orders. If they're out with you, the Hub says to send them home first.

**Fixed**
- A Rival whose place turned out to be on your home ground, or in a safe zone like the stairs to a ripperdoc, waited
  there forever. They now move somewhere close by and you're told, or the lead is dropped.
- Paying a gang for a Rival's whereabouts by text always gets an answer. If a free tip came in first, they tell you to
  keep your money instead of going silent.
- Bianca no longer says "somebody else closed that file" when you killed the target yourself with a quickhack or your
  car.
- The map marker over somebody you knocked out now goes away, not only over somebody you killed.
- Crew and squad members who were knocked down in a fight now go home with the rest, instead of standing back up and
  following you forever.
- A friendly gang's people lent to a war fight no longer go home two minutes into it.
- Several fixes to how a war fight ends, to stop crashes there: the squads' people leave with the rest of your crew
  rather than vanishing on the spot, nobody is asked out of a car twice at once, and the game's follower cleanup can
  never run twice.

**Translators:** new lines: Cyberbane-Whereabouts-DealKnown, -DealOff, -DealBroke, -DealNowhere, -LeadMovedOn,
-LeadGone; Cyberbane-CrewLife-AskWhereThread; Cyberbane-Hud-HelpDayOffOut, Cyberbane-Hud-SpareChrome;
Cyberbane-Crew-StreetRecruit, -StreetRecruitNo1 to No3, -StreetRecruitYes1 and Yes2, -StreetRecruitJoined,
-StreetRecruitFull; Cyberbane-HubWar-SquadGrowth; Cyberbane-StreetEvents-GuideRacket, -GuideDeal, -GuideExecution,
-GuideFugitive, -GuideFrontLine, -GuideFuneral, -GuideGathering, -GuideMeeting. Changed: Cyberbane-HubWar-OrderGiven,
Cyberbane-HubWar-OrderLed.

### 2.9.6 (6 December 2026)
**Added**
- **Set how the corporations treat you.** **How gangs see you** is now **How gangs and corps see you**, with Arasaka,
  Militech and Kang Tao on it. If Arasaka has been shooting you on sight since the heist, set it to Neutral and they
  stop. Each corporation has its own setting, and **All gangs** never changes them. A fight the story itself starts with
  them is still the game's.
- **A stance you set holds everywhere.** A gang or corporation you set to Allied, Friendly or Neutral sends nobody after
  you from the expansions either: no Corpo security team, no price on your head, and one already on you comes down. And
  nothing the expansions keep for good comes from a stance you set: the Aldecaldos name you kin, and a corporation gives
  you its partner code, only once you've earned it.
- **Apartments from other mods count as home.** When a mod marks its apartment with the game's own apartment icon on the
  map (Vault 404 does), walk up to the door once and Cyberbane learns it like one of your flats: it's home ground, and
  your crew can make it their stronghold.
- **Phantom Liberty's Dogtown hideout counts as home** too, and can be your crew's stronghold.
- **Stealthrunner:** every Hero objective it gives you (getting the person in need out alive) raises your Conduct. If
  they're killed afterwards and Stealthrunner takes the Hero back, the Conduct goes with it.
- **New street talk.** What people mutter as you walk past was rewritten to sound like real people talking.

**Fixed**
- A crash to desktop right as a gang war fight with your crew ended.
- The game could freeze when you took the lift down from the Dogtown hideout soon after loading, with a sit-down about
  to start in the lobby. Nobody arrives while you ride a lift, the street settles before anyone does once you step out,
  and no sit-down is set up on the hideout's ground any more.
- A wannabe's friends really do just watch now, unless you hurt them. When their gang was at war with you, they and the
  kid came at you the moment they arrived.
- Somebody who gave up and was then ransomed, handed over, sent off by you, or let go when a war ended now lowers their
  hands and leaves. They used to stand there with their hands up for up to a minute, and you got credit for letting them
  walk a second time.
- Somebody with their hands up is no longer walked off by a patrol moving on, a witness being warned or a wannabe's
  friends leaving. Only the end of their surrender lets them go, and they walk off once their hands are down.
- Nobody gives up twice, or from a car seat.
- A body no longer reads HANDS UP on the scanner.
- With the Hands Up mod: a ganger you hurt long ago, standing at one of the game's spots (leaning, sitting), no longer
  counts as having their hands up for you.
- Without TweakXL, Cyberbane's own map pins (which then wear the apartment icon) are never taken for a modded apartment.

**For mod authors:** API level 7 (`Cyberbane.Api7`): `EarnedStanding`, `StanceSetByHand` and `RewardFor`, and a stance
set by hand to leave V be now refuses an add-on's groups sent at V, its price on V's head and its posture layers. The
README's "For mod authors" has the details.

**Translators:** 4 new lines: Cyberbane-Settings-CorpView-Desc, Cyberbane-WorldState-YouReInALift,
Cyberbane-Stronghold-HomeDogtown, Cyberbane-StealthRunner-Hero. Changed: Cyberbane-Settings-Category-GangView,
Cyberbane-Hud-SetToUnderHowGangsSee and Cyberbane-Hud-HowTheyTreatYouIsSet (the section's new name), and most
Cyberbane-Whispers-* lines (rewritten in English; a translation keeps its own wording and works as before).

### 2.9.5 (5 December 2026)
**Added**
- Friends who joined from Night City Allies (or another mod) no longer die or turn on you, unless you switch that on under
  **Your crew**. Cyberbane's own recruits play by the old rules.
- Gangers who put their hands up through the Hands Up mod can be talked into joining your crew, like anybody who gives up
  to you.
- Gangers who give up now drop their gun and stand with their hands up, facing you, in the game's own hands-up pose. The
  idea comes from the Hands Up mod; Cyberbane uses a pose file of its own, built from the game's animation, and works
  alongside Hands Up. The pose comes in a new file, **archive\pc\mod\Cyberbane.archive**: extract the whole zip as
  always. Without it they still give up, standing where they are.
- A Rival can give up on their knees when their crew falls around them, not only when they are hurt themselves (with
  **Mercy is your choice** on).
- A gang's best (an officer, an elite, an apex fighter, a Rival who never runs) keeps the people around them from
  breaking while they stand. Take the best down first and the rest lose their nerve.

**Fixed**
- Gangers no longer come at you in the common areas of your own building, where you can't draw a weapon.
- The line at the top of the screen no longer stays up while a mission stops time. Shown briefly, it now fades on time
  whatever the game's clock is doing.
- A cyberdeck's Overclock spread (the Tetratronic Rippler) no longer hacks your own crew.
- Somebody who gave up stays out of the fight when their own crew drags them back into it.
- Somebody who gave up is no longer pulled into a street clash, or sent walking off a street you cleared.
- Drones, mechs and androids never run or give up.
- A Rival's plea as they break no longer plays when they had nowhere to run and kept fighting.
- The expansions' History lines show as text in a translated game, not as their keys.
- The home settings (**Mark where I stand as home** and the rest) have a **Home** section of their own in Mod Settings.
  They used to sit under Pacing. Check them once after updating.

**Translators:** 5 new lines: Cyberbane-Settings-Category-Home, Cyberbane-Settings-AlliesCanDie,
Cyberbane-Settings-AlliesCanDie-Desc, Cyberbane-Settings-AlliesCanTurn, Cyberbane-Settings-AlliesCanTurn-Desc. One changed:
Cyberbane-Settings-Surrender-Desc.

### 2.9.4 (4 December 2026)
**Changed**
- One place for your crew. The crew's place is gone, and your stronghold does its job: gangs at war with you raid it, and
  you reach the crew fund at any of your homes.
- War fights are proper hit squads now. They drive in or come on foot, wave after wave, and the last wave brings the
  gang's best. A raid on your stronghold is met at the building's own fast travel terminal.

**Fixed**
- War fights that never started. A pin saying "War with the Mox, now" could stay up with nobody there, however long you
  waited. Enemies now always come, and if something is holding them off you're told what.
- Your crew is still with you after you load a save.
- A netrunner you hand a pistol stays a netrunner, and taking any weapon back puts them back to how they fought before.
- The homes on the stronghold list say where they are.
- Corporations that like you have work for you, even with their usual rivals switched off.
- Crew walking home can't be turned on you, the same person no longer turns up in two places, and somebody held by a gang
  is no longer sitting in your flat.
- A Rival who joined your crew no longer texts that they're coming to finish it.
- The cut is paid out of the crew fund by your hustlers, not out of your pocket.
- Calling off a war in the middle of a fight no longer stops every later one.
- Gangs lie in wait for you again, as their setting says.
- Enemies who give up stay put until you reach them.
- A preset picked in Mod Settings is still there after you restart the game.
- A crew member's page says how their loyalty grows.
- Plus a long list of smaller fixes across the whole mod, and one possible crash in crowded fights.

**Translators:** 8 new lines, 5 changed and 10 gone: Cyberbane-Api-PricedAnswer, Cyberbane-Crew-LoyaltyHow, Cyberbane-Crew-RETIRED, Cyberbane-CrewJobs-AtHomeOnly, Cyberbane-CrewKit-TheyAreStandingSomewhere, Cyberbane-GangWar-FightHeld, Cyberbane-GangWar-UpgradeSafehouseHelp, Cyberbane-HubWar-HelpChangeKind, Cyberbane-HubWeb-AddOnPages, Cyberbane-Queue-TooBrokenForTheirBest, Cyberbane-Settings-HomeGround-Desc, Cyberbane-Stronghold-HomeBy, Cyberbane-Stronghold-PickIntro.

### 2.9.3 (3 December 2026)
**Fixed**
- Your crew stays on your side. Crew at a post or on their way home could be pulled into a fight with the gang they
  came from and turn on you, even when you only walked up to talk. They now stay out of it, and one who turned comes
  straight back.
- Friends who came over from Night City Allies stay in your crew. Every load marked them as on loan from a gang, and
  with no gang to go back to they were sent home. Anyone this already happened to is your friend again.
- Your crew can take districts. Fighting a gang on its own streets now gives your crew a foothold there, and other
  gangs move in less where your crew already stands. Before, beating a gang only opened its streets to its neighbours.
  A crew with nobody in it no longer counts as holding anything.
- Squads take on new people. They recruit on streets your crew holds, and your crew can now hold streets.
- Changing a squad's job on the Hub costs it people once, however many jobs you click through, and clicking back to
  its old job gives them back. Every click used to cost half the squad.
- Rivals you have spared more than once are more willing to work for you. Sparing them again used to make a no more
  likely.
- Gangers who put their hands up or give up can be asked to work for you.
- Enemy strongholds and your crew's own place can now be set up where you cleared a fixer's gig, as the mod always
  said. Only NCPD jobs counted before, so many players never saw a stronghold. Gigs finished before this update don't
  count.
- A place you cleared is filed under the district it is in, even when the job ends with you somewhere else. It used
  to go under whichever district you were standing in, so a stronghold could turn up on the wrong gang's streets. The
  expansions get the same answer when they ask where a place is: the Corpo Expansion's extra pay for City Center
  contracts now goes by where the contract is.
- Gangs no longer send squads made of copies of a story character: Maelstrom's had all become Dum Dum. Saves where
  that happened are put right.
- Rare+, Epic+, Legendary+ and Legendary++ chrome now counts for its grade in how chromed you look. It counted as the
  lowest grade.
- The crew place's description on the Hub says what it does: a gang at war raids it instead of your home, and you can
  reach the crew fund there.

**Translators:** three changed lines (Settings-Strongholds-Desc, HubWar-PlaceIntro, HubWar-NoPlaceYet).

**A big thank you to ModAcctV2**, one of this mod's biggest supporters, whose ideas shaped so much of the Corpo
Expansion. Bianca V, the corporations' middleman, is named in their honour. And **a huge thank you to enome1**, another
one of my biggest supporters, for inspiring and laying down the foundation for the Nomad Expansion with their ideas.

### 2.9.2 (2 December 2026)
**New**
- **V speaks in conversations.** With AudioXL, 59 of the conversation options are now said in V's own voice, 21 more
  than before: greetings, goodbyes, insults and threats now have V's real lines too.

**Fixed**
- The people you talk to answer in their own voices again. Almost every answer, and every line of V's own voice set,
  used to play nothing at all.
- Somebody who gives up now really stops fighting and stays where they are, and only counts as having given up while
  they do. Killing someone who fought back, or someone already down, no longer counts as shooting someone who gave up.
- Cyberbane no longer touches the police's own units in any way, a likely cause of a crash when a fight started a
  moment after a wanted level faded.
- A Rival waiting at their own place no longer shows a health bar before the fight starts.
- A district an expansion holds (City Center for the corporations, the Badlands for the Nomad Nations) is no longer
  written into your save as theirs, where it stayed after the expansion's hold ended and took the district from the
  gang that held it. Saves where that already happened are put right.
- Titles that change nothing in play (the expansions' titles) now say so on the Titles page.
- Three rare causes of a crash are gone: the health bar and your crew's measured damage were updated from inside the
  game's hit handling, and a crew car given by an expansion was read in a way that once crashed the Gangs page.
- When nobody can be placed near you (no way through, nowhere out of sight), Cyberbane waits a few seconds, or until you
  move, before looking again. It used to look again every second for each person, which could cost frames.

**Translators:** one new line (Cyberbane-Hud-TitleNameOnly); four changed (Settings-Voices-Desc, Settings-Surrender-Desc,
Settings-HelplessConduct-Desc, CombatSignals-YouShotSomebodyWithTheirHands).

**A big thank you to ModAcctV2**, one of this mod's biggest supporters, whose ideas shaped so much of the Corpo
Expansion. Bianca V, the corporations' middleman, is named in their honour. And **a huge thank you to enome1**, another
one of my biggest supporters, for inspiring and laying down the foundation for the Nomad Expansion with their ideas.

### 2.9.1 (2 December 2026)
**Fixed**
- Your crew and the squads' people no longer turn on you after a war fight, or once a call ends and they head home.
  Anybody on your side stays on it unless you shoot them.
- The Nomad Expansion's MetaCorp can text you again.
- A price on your head from the Corpo Expansion is announced once, not twice.
- Convoys from the expansions no longer appear on a footbridge, an overpass or a raised walkway. Their cars start on the
  road, with room to drive.

**A big thank you to ModAcctV2**, one of this mod's biggest supporters, whose ideas shaped so much of the Corpo
Expansion. Bianca V, the corporations' middleman, is named in their honour. And **a huge thank you to enome1**, another
one of my biggest supporters, for inspiring and laying down the foundation for the Nomad Expansion with their ideas.

### 2.9.0 (1 December 2026)
**New**
- **Two expansions.** The Nomad and Corpo expansions are out, as optional files beside this one. Install either, both or
  neither.
  - **CyberBane MADMAX - Nomad Expansion 1.0.0:** the Badlands, the Nomad Nations, work on the road, kin in your crew
    and road warlords.
  - **CyberBane - Corpo Expansion 1.0.0:** corporations that keep a file on you, send their own people, hire you, and
    pay you to kill for them through Bianca V.

**Fixed**
- Grabbing a downed Rival no longer starts the question a downed ganger gets. Let go of them, and talk to them where
  they lie to spare them, take them in or finish them.
- A Rival you've put down or killed can no longer answer your texts.
- A wannabe's fight is one on one again: their friends and their gang's people nearby stay out of it.
- **Join my crew** on Night City Allies companions holds up better across Night City Allies versions, and says in the
  CET log whether it's there.
- Map pins from add-ons now show their own name instead of a generic one.

**A big thank you to ModAcctV2**, one of this mod's biggest supporters, whose ideas shaped so much of the Corpo
Expansion. Bianca V, the corporations' middleman, is named in their honour. And **a huge thank you to enome1**, another
one of my biggest supporters, for inspiring and laying down the foundation for the Nomad Expansion with their ideas.

**For mod authors:** API level 6 (`Cyberbane.Api6`). See README.

## 2.8

### 2.8.9 (1 December 2026)
**New**
- **Bianca V.** Every corporation's work now comes through one middleman. She sends you their contracts, pays you when
  the job is done, passes on whatever else they have to say, and lets you know when one of them turns on you.
- **Your crew comes to you.** Walk the streets your crew holds and whoever is out on the corner comes over and stays
  with you, the same as if you'd called them. They chat as you walk, and you can stop and talk to them any time.
- **One health bar.** Like MaxTac's: it shows whoever you're fighting, and moves to the next one when you turn on them.
- **Clearer map pins.** Every Cyberbane pin now says what it is and why it's there.

**Fixed**
- War fights stay on the street instead of up on rooftops.
- Cyberbane's line and bar no longer sit on top of the game's boss bar.
- Your crew no longer gets tougher every time they come back into view.
- Someone you've talked down no longer turns on you again a second later.

**A big thank you to ModAcctV2**, one of this mod's biggest supporters, for all the support and for so many of the
ideas behind the corpo expansion that's coming next. Bianca V is named in their honour.

**Translators:** new lines for Bianca V, the crew on your corners and the map pins, and two settings have new names.

### 2.8.8 (1 December 2026)
**New**
- **Your stronghold.** Pick one of your apartments for your crew to live in. They're there when you come home, walking
  about and chatting, and they give you space when you bring someone home.
- **A stocked armoury.** Your stronghold's stash fills with top guns and cyberware every week.
- **Talk with your crew.** They speak first, open up over time, share a drink, and remember whether you're kind or
  cruel.
- **Betray a friendly gang.** Go to war on a gang that likes you. Your other friends among the gangs will trust you
  less for it.
- **Corporate kill teams.** A corporation that wants you dead sends its own people.
- **New titles.** Eight for your crew and its wars, and the street talks about what your title means.
- **More of V's voice** in conversations (with AudioXL).

**Fixed**
- You can talk to your crew anywhere, including at home and in safe places.
- Your crew keep the same faces.
- You have time to read replies before your options come back.
- The Streets page shows who really holds each district.
- Corporations keep coming after you once they want you dead.
- Smaller fixes to war fights, gang demands and the crew on your corners.

**Translators:** new lines for the stronghold, crew conversations and titles.

### 2.8.7 (30 November 2026)
**New**
- **Pay a gang to stay away.** On a gang's Hub page, pay a smaller sum every three days instead of buying peace. Their
  people leave you alone, but the gang grows stronger and the street thinks less of you.
- **Plans survive a load.** Street events, debts, contracts and safe passage you bought are still there after loading.
- **Night City Allies.** **Join my crew** now shows on every companion of yours, and says why when they can't join.

**Fixed**
- Equipped weapons and cyberware (like Rara Avis or Kinetic Frame) can no longer be given to your crew.
- Weapons you take back from your crew keep their tier.
- You're no longer stuck in combat after a chase or a Rival fight.
- Safe passage you bought now covers that gang's patrols too.
- Starting over gives back anything your crew was carrying for you.

**Translators:** new lines for paying a gang to stay away.

### 2.8.6 (29 November 2026)
**New**
- **The game's boss bar for Rivals.** A Rival you're fighting gets the long bar across the top of the screen.
- **Rivals without warning.** Turn off the new **Rivals warn you first** setting and a Rival just turns up.
- **Tougher bosses.** A gang's boss lasts about twice as long and fights like a cyberpsycho, straight at you.
- **Chrome comes out again.** Click a filled chrome slot on a crew member's page to get it back.
- **Arm chrome changes how your crew fight.** Mantis Blades or a Monowire make anyone fight with blades.
- **The crew fund.** The kitty is now the crew fund, and you can put your own money in.
- **People who like you ask to join.** Friendly gangs sometimes put one of their own forward for your crew.
- **Talk it over with your crew.** Answer their requests face to face and see how hurt everyone with you is.
- **Gangers say it out loud.** What you overhear a ganger say, you now hear in their own voice.

**Fixed**
- A crash when leaving a fight.
- Your squads and allies no longer turn on you after a fight or when you call your crew.
- Your crew no longer shoots a Rival you've put down, and you're no longer stuck in combat afterwards.
- Cyberware installed through CyberwareEx is no longer offered to your crew.
- Gang meetings no longer gather on top of a fast travel terminal.
- No bagmen right in front of you after loading, and no contracts inside story arenas.
- Texts that arrive together no longer wipe each other off.

**Translators:** "kitty" is now "crew fund" everywhere, plus new lines for the new features.

### 2.8.5 (27 November 2026)
- **Wars you fight yourself, at any hour.** Going to war on a gang opens a war that lasts until one side takes terms
  or is broken. It has a front, and both sides tire as it drags on. Give your crew an order whenever they are ready (hit
  their corners, raid a stash, go after a lieutenant, scout them, or hold) and **lead it yourself**: they wait for you at
  the place, near you on the gang's own streets, and the fight starts the moment you arrive. Or send them and join them
  if you get there first. The gang hits back every few hours (your corners, your home, one of your crew out on a job, a
  price on your second), and you hear of it ahead if your lookouts are on them, or as it starts, with minutes to get
  there. Without an order for a while, your second sends one.
- **Fights that feel like a war.** The gang comes in waves while you hold the place, their best with the last one, and
  their boss's place takes three. Your crew answers the call, and a few of your squads' own people fight at your side.
  Win and what they had on them is yours.
- **Wars can be lost.** A gang now brings what it really has to a war: its people, its money, its Rivals, its
  strongholds and its friends, and a crew that keeps winning draws hired guns. A crew of veterans no longer walks
  through a big gang, so leading the fight matters. A win takes ground from the gang you fought, never from a third
  one, and only gangs with streets of their own fight at your side.
- **Ending it.** A beaten gang asks for terms: tribute, its streets, a lieutenant handed over, or the gang working for
  you. Turn them down and the last move is storming their boss. A winning gang demands terms of you. Your people can be
  taken alive (pay, trade, or go and get them), and lieutenants you take can be sold back or turned. Every war gets a
  name and a page in History.
- **Squads.** Your Lieutenants gather people of their own, growing from the streets your crew holds: one new squad a
  day, each taking a job the crew still lacks before any doubles up. Every squad has one job (fighters, lookouts,
  hitters, hustlers, guards or medics), works with the others in a war and has work of its own between wars. A squad
  goes by its leader's name, in full when two of your people share a first name.
- **The crew as a gang.** Put somebody in charge of each district your crew holds, make a cleared gig place the crew's
  own, spend the kitty on a training room, an armoury, a second car or a safehouse, and watch the crew grow from a few
  friends into a power in the city. Veterans who leave retire alive.
- **Neighbourhoods and street clashes.** Wars take a gang's neighbourhoods one at a time, gangs clash in the street
  where their people really meet, and the gangs you beat come back at your corners by grudge.
- **Hunting while hunted.** A Rival at their place no longer stays away because somebody else is after you.
- **Skip to it.** Get somewhere early (a Rival home after dark, a street event) and you are told when at once, with a
  button on the Hub's first page to skip straight to it, or a key of your own.
- **More of Cyberbane at once.** Up to 30 of Cyberbane's people can be in the world together, up from 18, still inside
  what the game's own police bring in a chase. While the NCPD are after you it stays at 18.
- **Every gang sounds like itself.** When a gang puts its price to you, takes your money or hears you say no, it says it
  in its own voice: the Valentinos' familia, the Claws' cold business, Maelstrom's chrome, 6th Street's patrols and the
  rest. Tips about what's happening on the street read like word passed on the sly, your crew talk instead of reading
  out numbers, and the texts you see most have more than one way of being said.
- **Fewer repeated texts.** Clicking through a crew member's work on the Hub sends one text for what you settled on, not
  one for every click, two of your people with the same first name are never both just "Odette", and "you're in this
  war with us now" is said once a war.
- **Orders you can find.** An order given on the Hub gets its place the moment you're back in the game, with a pin and
  your crew saying where. A lieutenant order had no place at all, so there was nowhere to go.
- **No more fights in the Voodoo Boys' chapel.** Places the story itself makes safe, like the chapel in Pacifica, now
  count as safe: once Cyberbane has seen you inside one, nobody is sent into it, and **Keep your hands free** works
  there too.
- **Cards, crew asks by phone.** A new choice under **Where messages go**: everything as cards, except your crew asking
  for a day off, their cut or a ripperdoc, which comes to your phone to answer there. Badly hurt crew now ask you to pay
  for a ripperdoc.
- **A cleaner Hub.** The Turf and City pages are one Streets page; the Crew page has Roster, Member, War, Squads and Crew
  views; long explanations are shorter, and buttons that only repeated a view are gone.
- **Translators:** three new parts (`DefineGangWar`, `DefineGangWar2`, `DefineHubWar`), about forty Hub lines shortened,
  and the page names `Cyberbane-Hud-TURF` and `Cyberbane-Hud-THECITY` replaced by `Cyberbane-HubWar-STREETS`. The six
  squad names (`GangWar-SquadGuns` to `GangWar-SquadCutters`) are plain job names now, and a new squad's line is one
  whole sentence a kind (`GangWar-SquadFormedGuns` and the rest). A new part, `DefineGangPrice`, holds each gang's own
  words for its price (`GangPrice-<gang>-<kind>`), and many street, crew and war lines were reworded or gained
  variants; lines that bent a gang's name into a possessive ("The Tyger Claws's") were rewritten as whole sentences.

### 2.8.3 (27 November 2026)
- **No bounty hunters for a nobody.** Nobody takes a price on your head until your Street Cred says you're worth it (15,
  the same point gangs start sending their best), whoever put the price up. A new character no longer gets hunters in
  the first hours.
- **For mod authors:** API level 5 (`Cyberbane.Api5`): a bodyguard for V, people posted at a place, lines of an add-on's
  own in street talk, a question taken back and factions kept off the Gangs list. `RegisterTitle` no longer adds a
  title twice, places can be found in the Badlands' smaller districts, and other mods hear when a hunt ends. See README.

### 2.8.2 (27 November 2026)
- **The street makes up its own mind.** Each district keeps its own opinion of you. Leave its people be, put down the
  gangers and cyberpsychos who prey on them and spare the beaten, and they stop backing away and start greeting you,
  most of all on your own block and your crew's streets. Hurt one of them and that district remembers. A new title, **The
  People's Merc**, for being liked like that across the city. **The street makes up its own mind** turns it off.
- **Your call brings the whole crew.** The call key, the phone and the Hub's **Call your crew** bring everybody who is
  free, not two or three; calling one of them on their own stays on the Hub and in their thread.
- **Your crew hit as hard as their rank says.** Their extra damage was sized from a number the game never gives a
  person (their guns carry it), so only the small rank part ever reached them. Now their own damage is measured in their
  first fight, and the Crew page shows it.
- **Night City Allies companions can join your crew.** With Night City Allies installed, a companion with you gets **Join
  my crew** in its own menu. Nothing to install or set.
- **Your clothes count again with Equipment-EX.** An Equipment-EX outfit, and anything in your own slots while one is on,
  was read as wearing nothing.
- **Fighting styles you can see.** The History page shows how every style stands and what builds each. Chromed can be
  your style at last (fighting with a Sandevistan, Kerenzikov or Berserk running), arm chrome counts toward its own
  style, and a quiet takedown no longer counts twice toward Ghost.
- **Combat Evolved:** its damage multipliers count when Cyberbane sizes up how hard you hit. Keep its requirements
  (DigitalVixenCore, RedLogger) up to date: an old one stops every script mod from loading.
- **For mod authors:** API level 4 (`Cyberbane.Api4`) lets an add-on bring one of its characters into your crew; see
  README.
- **Translators:** four lines under the titles changed wording (`TitleEngine-KillingPeopleBuildsItBrutallyFaster`,
  `TitleEngine-TakingPeopleDownUnseenBuildsIt`, `TitleEngine-QuickhackKillsBuildIt`,
  `TitleEngine-FistsAndBluntWeaponsBuildIt`), and Rookie's rank line too (`CrewLife-GainsRookie`).

### 2.8.1 (27 November 2026)
- **Hunters no longer turn up on top of you.** A crew searching for you looks where the street says you are, and finds
  you by seeing or hearing you. Whoever is sent after you arrives from further off.
- **V speaks your language.** With Change V's Native Language, or the game's voices in another language, V no longer
  switches to English in Cyberbane's conversations. With Cosmopolitan Night City, the people you talk to answer in their
  own languages.
- **More voices.** V offers a war's truce, and tells nomads and corporate staff where V comes from, in V's own voice.
  Ten more of the answers you get are spoken too.
- **Your crew drive after you.** Drive off with your crew and they come along: the ones with no seat in your car, or who
  hadn't reached it when you pulled away, get a car of their own and follow you, and get out when you do. Before,
  driving off sent everybody home. **Your crew drive after you** in Mod Settings turns the second car off.
- **A crew as strong as its rank.** The extra damage your crew was given never reached their guns; now it does, and
  every rank is an even step up. A Rookie fights like anybody off the street; a Legend hits and holds out for at least
  four fifths of what you do and stands up to MaxTac. Their damage is raised only on your enemies, never on you.
- **Real numbers on the Crew page.** A member's health, armour and damage a second, set against yours, instead of
  multipliers. Chrome shows what it changes in the same numbers before it goes in.
- **For mod authors:** API level 3 (`Cyberbane.Api3`), with signals between add-ons; see README. An add-on's convoy no
  longer races along its route before you reach it.
- **Translators:** three option lines changed wording (`War-DealWhatWouldItTakeTo`, `TalkTopics-NomadOutInTheBadlandsWe`,
  `TalkTopics-CorpoIKnowHowYourBosses`).

### 2.8.0 (26 November 2026)
- **Mark your own home.** A house from another mod, like V's Mansion, can be home ground now: stand inside and turn on
  **Make where I stand a home** in Mod Settings, and nobody Cyberbane sends comes into it, the same as your apartments.
  **Forget the home I stand in** undoes it.
- **No more unkillable Rivals.** A Rival who shrugged off every bullet and quickhack can be hurt and killed again.
- **Quickhack and burn builds keep their Conduct.** Someone you knocked down, or who gave up, dying later to a burn, a
  poison or a shock that was already on them no longer costs you Conduct. **Shooting someone who gave up costs
  Conduct** turns off the cost of finishing them on purpose too.
- **Quiet during quests.** "They belong to a story" no longer pops up during the game's own conversations, and comes at
  most once a session. **Say why someone won't talk** turns these notes off.
- **Your pay, your economy.** **How much Cyberbane pays** scales every eddie Cyberbane gives you, for playing alongside
  an economy mod. Bounties start smaller early on and reach their full size by level 25.
- **Fixed:** corporate work and a corporation's contract on a gang leader paid the same amount; each pays its own again.

## 2.7

### 2.7.10 (25 November 2026)
- **No more jobs you can't reach.** A gang's stronghold sits in a place you cleared on a gig, and the game locks many of
  those buildings once the gig is done, so the Rival waited where you could never get in. Now, when you get close and
  there's no way in, the Rival moves to another place on their gang's streets, with a text and a new pin; with nowhere
  else to go, they give the stronghold up. A ransom drop, a debtor you were sent to and a Rival's calling card left
  somewhere you can't get into are moved just outside instead, and the pin moves with them.
- **"Eddies", not "eb".** Every price and payment Cyberbane shows now says eddies.

### 2.7.9 (25 November 2026)
- **News takes time to travel.** Bounties are paid a few in-game hours after the kill, eddies and text arriving
  together, and they wait in your save until they do. A gang's answer to what you did (a new Rival taking your name,
  a gang learning how you fight, a duel's result, you running from a fight, a gang warming to you) reaches you the way
  word does. **Word travels** now really is in in-game minutes, up to eight hours, and starts at three; turn it down if
  you want your news sooner.
- **Message cards go away again.** In Cards mode, cards could stay on screen until the next message replaced them.
  They now fade on time, and step aside during scenes, menus and while you sit, keeping the rest of their time for
  after.
- **The D-pad in conversations.** Scrolling a conversation's options with the D-pad no longer uses a MaxDoc or opens
  the phone.
- **Appearance Menu Mod.** People you spawn with AMM are left alone: they no longer panic at you, turn on you or get
  drawn into Cyberbane's street life.
- **Fixed:** a gang hangout setting up inside your apartment (a Scav on V's couch in H10), your crew's guard at the
  Glen standing in the closed-off space beside the lift, a stronghold's Rival and lieutenants all standing on one spot,
  retired Rivals never coming back with messages off, gangs never warming to you for crashing their rivals' business
  with messages off, a gang's grudge against finishers never counting for some gangs, the Scavengers not counting the
  Scrappers as rivals, a split-off save duplicating a Rival's last known place, and crew texts landing in the wrong chat
  after a reload.

### 2.7.8 (24 November 2026)
- **Equipment-EX 1.3.2 and WEAVE 1.6.4.** Outfits hide your chrome again with WEAVE installed. Modded jackets, coats
  and body suits cover your arms, a body suit in Equipment-EX's body slots covers your arms and legs, and a helmet or
  mask WEAVE tags as covering the face hides your face.
- **Lizzie's Braindances.** The Mox hang out at Lizzie's again with it installed.
- **Conversations in the game's own voices.** The people you talk to answer in their own voice. When they beg, back
  down or warn you off, you hear and read the game's own line. V's options are V's own recorded words wherever V has
  something in the same mood, and V says them: "Get lost.", "Any last words?", "Hangin' in there?", and with
  [AudioXL](https://www.nexusmods.com/cyberpunk2077/mods/33442) installed, 28 more of V's lines from the story: "Can we
  talk?", "Need a hand?", "Look, I don't want any trouble.", "Walk away. Do it while you still can." Options nothing of
  V's fits stay as they were, subtitles alone. Under **Voices for the moments**.
- **Fixed:** "Keep an eye out for me" charging 100eb instead of 250eb and getting a "never saw you" answer, leaning on a
  witness getting directions instead of silence, gang jobs vanishing from the map and blocking new ones for a while, two
  of your crew squeezing into the same seat of some cars,
  Cyberbane starting up behind the main menu on every launch, a gang hangout setting up in the middle of a fight, and a
  gang sending its best again straight after you beat them together with their crew.
- For translators: about 50 of V's options changed to V's own words, across `DefineStreetTalk`, `DefineTalkTopics`,
  `DefineStreetPay`, `DefineAllies`, `DefineWar`, `DefineCrew`, `DefineCrewHome`, `DefineRivalLife`, `DefineRivalMoments`
  and `DefineStreetEvents`, two business answers, and the Voices for the moments description. Some prices moved into the
  tag ("[Pay {0}eb] Just keep a lookout."). A translated option still matches V's voice: V speaks English, and your
  words show under it.

### 2.7.7 (24 November 2026)
- **Your crew, as people.** Each member has a temperament, a story of their own (where they joined, their scars, their ranks, the people they've put down), and now and then asks you for something: a better gun, a day off, a cut, or revenge on the Rival who hurt them. One of them can be your second. When one dies, the rest bury them the next evening, and notice if you came.
- **A new Crew page.** Roster, Member and Crew views. The Member view shows a member's real numbers, their weapon and chrome slots, how far they are from their next rank and what it brings. Every button says what it does when you point at it.
- **Chrome and weapons that tell the truth.** Chrome shows what it adds in numbers before you put it in, arm chrome turns them into a different kind of fighter, and a weapon you hand over says how they'll fight with it. They can also carry the weapon itself (an experimental setting).
- **Your crew's streets.** Collect the street tax from shopkeepers in person, defend your corners when the old gang comes back for them, fight in your crew's wars yourself, and find a member or two hanging out on the corners you hold.
- **Rivals and gangs.** Rivals leave calling cards and keep a history with you, a humiliated one may turn, and one who hurt your crew can come after them. Gangs have named bosses, invite you to their sit-downs, and crashing their business has consequences. Losing crews pull back and send more, and bagmen run when they see you coming.
- **Pick a side.** At a sit-down, a gang deal or a street fight, tell either side "I'm with you", or just open fire on the other side when the one you like invited you. The side you pick fights beside you as your companions until it's over: your crew won't touch them, and your stray shots won't turn them on you.
- **Work for the corporations.** Now and then a corporation that doesn't hate you texts a contract: one of its rivals' people somewhere on your map, with bodyguards. Put them down and it pays well and thinks much better of you. The one steady way to win over Arasaka, Militech or Kang Tao.
- **Sounds.** Your crew warns you of what's coming, hunters shout as they arrive, their cars honk, and loot, pins and promotions have their own sounds, under a new **Sounds** setting.
- **Fixed:** "Watch my back" never brought anybody, crew wins counted for fights they weren't in, the crew's "on my way" texts arriving late, news arriving twenty minutes after it happened, texts changing sender, sentences starting in lowercase, the crew page cutting its own text, gang meetings nobody came to, gang members standing in a default pose, allied gangs' bagmen turning on you in someone else's fight, your crew shooting a friendly gang when a stray bullet hit them, a sit-down your crew wiped out that "settled" anyway, a Rival who joined your crew still listed as a Rival who'd never met you, the phone ringing until you opened it, and the apex squad's horn that never played.
- The preset once called Nemesis is now **Blood feud**. If you used it, pick it again in Mod Settings.
- **How hard your crew has it** in Mod Settings sets how fast they climb, how hard their wars are, and whether a first fall is only a wound. **Work for the corporations** turns the contracts off.
- For translators: new sections `DefineCrewLife`, and new lines across the file. `Cyberbane-Settings-Value-Preset-Nemesis` and `Cyberbane-Hud-YourNemesisMetTimes` were renamed to `...-BloodFeud` and `...-YourOldestGrudgeMetTimes`.

### 2.7.6 (24 November 2026)
- **Crew wars.** Pick a gang and who goes, and see the odds before they leave. Win and you take their money, and their war chest and some of the district's hidden stashes go on your map.
- **Your crew takes districts.** Win enough and a district is yours, in your crew's colours, with a street tax every day.
- **Chippin' In.** In a fight with an apex squad, one of your crew may come and get you back on your feet.
- **One crew member at a time.** Call or send home just one of them, rename anyone, and read each one's texts in their own thread, with a group chat for the whole crew.
- **Fenix Rebirth support.** Getting revived counts as a death, so your killer becomes a Rival.
- **Fixed:** enemies appearing right behind you, Rivals frozen and stuck together, downed enemies vanishing before you could finish them, crew sharing a car seat, and crew wins not counting when you sent them home.
- **Easier Hub:** a clearer Crew page with fewer duplicate buttons.
- For translators: new sections `DefineCrewWar` and `DefineEpithets`. Rival nicknames can be translated.

### 2.7.5 (23 November 2026)
- **Much Better Contracts support.** Its contracts count as jobs, and nobody new is sent into a contract fight.
- **Fixed:** a car you took from a gang could be deleted with you in it.

### 2.7.4 (23 November 2026)
- **Fixed:** a crash with a translation installed.
- The Aldecaldos, the Wraiths and the corporations drive their own painted cars, and the Wraiths keep to the Badlands.
- Crew lists show more than ten, each crew member keeps their look, and you can talk to a downed Rival while crouched.

### 2.7.3 (23 November 2026)
- **Fixed:** gang meetings that never happened. Event times are now shown to the minute.
- Crews find their way to you in tight streets, and people on foot come in ahead of your car.
- A cleared stronghold leaves its stash behind.
- Loot from crews is on their bodies instead of going straight into your inventory.

### 2.7.2 (23 November 2026)
- **Fixed:** a Rival who couldn't be killed. Nothing Cyberbane sends is unkillable any more.
- **Gang homes.** Find each gang at its own bar or base.
- **The crew at home.** They guard your building, use your stash as their armoury, and you can talk to them.
- **Crew jobs, the kitty and challenges.** Send your crew on hits and bag runs, and answer gangs that challenge you.
- **Signature chrome and strongholds** for top Rivals.

### 2.7.1 (23 November 2026)
- **Home ground.** Nobody comes after you in your apartment building.
- **A moment of peace** after every fight and after a night's sleep.
- You can lose a crew before it reaches you.
- **Cyberbane can be translated.** Every line is in one file.

### 2.7.0 (23 November 2026)
- **Fixed:** a crash when loading saves, enemies that couldn't be killed, and Conduct dropping when you fight gangs.
- **Before you're known.** A quieter early game until your Street Cred reaches 20.
- Turf wars feel more like Night City: the Mox no longer end up running Watson.

## 2.6
- **2.6.8:** gang meetings happen at places you've found, Rivals stop chasing you across the city, and texts take a moment to arrive.
- **2.6.7:** gangs hold their fire while you talk to one of them, Smasher Encounters and Night City Remembers support, and a Rival's bodyguards keep out of "just you and me".
- **2.6.6:** fixed frozen Rivals, gangs bringing the police back on you and people stuck in scenery. Mod Settings is no longer required.
- **2.6.5:** gangs come for you by their grudge instead of a timetable, **How much you hear** for fewer messages, and street stories: bagmen, debt trips, ransom drops and sit-downs about something.
- **2.6.4:** Dogtown's Scrappers are a gang (Phantom Liberty), and your crew no longer leaves when you use Berserk.
- **2.6.3:** fixed crashes near Rivals and apex squads, a key to call your crew, a crew that walks with you, and words that stay on screen long enough to read.
- **2.6.2:** your crew can outgrow an apex squad, and names show in the scanner.
- **2.6.1:** enemies measured against your build, news that takes time to travel, picking a side, and gang hangouts.
- **2.6.0:** **your crew's kit**: weapons, chrome, training, sparring, work, wars, a crew name and a memorial.

## 2.5
- **2.5.7:** vendors, joytoys, fixers and ripperdocs keep their own conversations, and you can talk to Rivals mid-fight.
- **2.5.6:** a kill is yours only if you land the killing blow.
- **2.5.5:** clearer texts, choices, map pins and Hub pages.
- **2.5.1 to 2.5.4:** talk comes up for everyone it should, no scan needed, and you can talk to downed Rivals and people with their hands up.
- **2.5.0:** **a crew of your own**, with loyalty, betrayal and a weekly cut. The map remembers what happened, and the Hub is rebuilt as cards.

## 2.4
- **2.4.6:** the street tells your story: voices, the screamsheet, the morning brief, and answering back by text.
- **2.4.5:** run with a gang's crew, join a gang, ransoms, lies, informants and the sergeant's parley.
- **2.4.4:** Rivals with a story: facedowns, humiliation, comebacks from the dead, feuds, trophies and the Rivals tree.
- **2.4.3:** bounties and named hunters, corporations hiring killers, and gangs clashing in the street.
- **2.4.2:** trackers, open season, road ambushes and the Tyger Claws' assassin.
- **2.4.1:** lie low, lose them on the metro, and catch scouts and lookouts.
- **2.4.0:** war chests, backing a gang, setting gangs on each other, streets of your own and peace with terms.

## 2.0 to 2.3
- **2.3.4:** gangs at war settle things near you.
- **2.3.3:** gang gatherings and sit-downs, announced ahead.
- **2.3.2:** every gang has its own code and adapts to how you fight. Crews have sergeants, and anyone can surrender.
- **2.3.1:** the street reads you: witnesses, night and rain, district moods, your car and gun, wannabes and your lifepath.
- **2.3.0:** crash fixes.
- **2.2.0:** sit-downs are real fights, and gang life happens more often.
- **2.1.0:** talk to the street's own people.
- **2.0.0:** a living street: bagmen, favours, sit-downs, surrender and "nobody kills you but me".

## 1.x
- **1.9:** talk to people, with conversations, informants and Rivals' hiding places for sale. Rivals with a life: mercy, catchphrases, kin, calling out and bodyguards. Clothes and masks count, factions can be switched off, Rivals team up, and cyberpsycho breaks.
- **1.8:** smarter enemies, netrunners in crews, earned nicknames, and ambushing a Rival.
- **1.7:** hunters really search for you, apex squads fight as four, turf that lasts, titles that do something, and the Hub in the game menu.
- **1.6:** hunt your Rivals down, turf wars, and game version 2.31 support.
- **1.5:** warnings, scouts and cat and mouse, loot and bounties, and a hunt line on the HUD.
- **1.4:** messages in your phone, replying to gangs, weak spots, map markers, and masks that keep people calm.
- **1.3:** clothes hide your chrome, masks hide who you are, and every enemy gets a health bar.
- **1.2:** how you look right now matters, and arrivals come on a visible clock.
- **1.1:** apex squads fight like MaxTac, Rivals climb the ranks, gangs have leaders, and nobody comes into safe areas.
- **1.0:** the first full release. Enemies have nerve, and jobs build your reputation.

## 0.1
- **0.1.0 (25 October 2026):** the first public release on [Nexus Mods](https://www.nexusmods.com/cyberpunk2077/mods/35847): Renown and Dread, Rivals, hit squads, crowds that react, gangs that turn on you, titles and the Hub.
- **0.1.1 to 0.1.19:** early fixes. Witnesses have to see you, stealth takedowns count, and word spreads from where it happened.
