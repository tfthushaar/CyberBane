// Cyberbane - English, the language every other one falls back to
//
// Every line Cyberbane shows the player is in this one file: one class, one method per part of the mod. The code asks for
// a line by its key (CBT and CBTf, in Localization/Text.reds). Log lines are not here: they are for bug reports.
//
// The easy way: tools/translate.py (github.com/tfthushaar/CyberBane), run from the game folder with Python 3.8+.
//   python translate.py new de-de     makes your file, every line ready to translate, steps 1 to 3 below done
//   python translate.py check <your file>   lists what the game would show wrong
//   python translate.py update <your file>  after an update: keeps your work, marks the new and changed lines
// When your translation loads, the game's log says how much of it is translated and what is still in English.
//
// To translate Cyberbane:
//   1. Copy this file into a folder of your own beside Cyberbane's, for example r6/scripts/Cyberbane_de/English.reds,
//      and rename the copy (German.reds). Your own folder, so updating Cyberbane never overwrites your work.
//   2. In your copy, replace CBLocalizationEnUs with CyberbaneText_ and your language with its dash as an underscore:
//      CyberbaneText_de_de, CyberbaneText_fr_fr, CyberbaneText_es_es, CyberbaneText_pt_br, CyberbaneText_ru_ru,
//      CyberbaneText_zh_cn and so on, the codes the game uses for its interface languages. Cyberbane finds your package by
//      that name.
//   3. Replace the module line just below with one of your own, for example: module CyberbaneDe
//      Keep the import line as it is.
//   4. Translate the second text in each this.Text(...) line and leave the first one, the key, exactly as it is.
//      Numbered slots like {0} and {1} are filled in by the game (a gang, a place, a number): put them wherever your
//      language needs them, in any order. A line you have not translated yet can be deleted, and the English shows
//      there instead. Keep every method, even an empty one.
//   5. A line spoken to V can have a female and a male form: this.Text(key, "female", "male").
//   6. Comments above a line say what fills its slots.
//   7. Keep these as they are, because Cyberbane reads them: a talk choice's tag in square brackets and the space after
//      it ("[Greet] ", translate the word inside if you like), straight double quotes round a nickname (\"Wall\"),
//      the three spaces before a bracket in a Hub line ("   ("), \n line breaks, and a leading space where a line has one.
//      Notes start with a small letter, because the game puts "Cyberbane: " in front of them.
// When Cyberbane adds or changes lines, they show in English until your file has them; each release's changelog says
// which parts of this file changed.

module Cyberbane.Localization

import Codeware.Localization.*

public class CBLocalizationEnUs extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.DefineSettings();
    this.DefineHomeGround();
    this.DefineGangHomes();
    this.DefineCrewHome();
    this.DefineCrewHQ();
    this.DefineCrewHeart();
    this.DefineCrewJobs();
    this.DefineCrewWar();
    this.DefinePacts();
    this.DefineGangWar();
    this.DefineGangWar2();
    this.DefineHubWar();
    this.DefineGangPrice();
    this.DefineEpithets();
    this.DefineNames();
    this.DefineRivalPlaces();
    this.DefineCyberbaneAPI();
    this.DefineSmasherEncounters();
    this.DefineCyberbaneRuntime();
    this.DefineCyberbaneSystem();
    this.DefineSafeAreas();
    this.DefineStealthState();
    this.DefineStoryHold();
    this.DefineWorldState();
    this.DefineDistricts();
    this.DefineGangCodes();
    this.DefineTitles();
    this.DefineTraits();
    this.DefineGigBonus();
    this.DefinePeace();
    this.DefineTribute();
    this.DefineProtection();
    this.DefineWar();
    this.DefineDeedEngine();
    this.DefineEncounter();
    this.DefineGangRivalries();
    this.DefineLedger();
    this.DefineReputation();
    this.DefineRumorEngine();
    this.DefineStreetBook();
    this.DefineStreetRead();
    this.DefineTerritory();
    this.DefineTitleEngine();
    this.DefineTitleNaming();
    this.DefineGangVoice();
    this.DefineGrapevine();
    this.DefineTelling();
    this.DefineWhispers();
    this.DefineAllies();
    this.DefineCombatFlee();
    this.DefineCrew();
    this.DefineCrewBanner();
    this.DefineCrewKit();
    this.DefineDirector();
    this.DefineStreetIntel();
    this.DefineStreetPay();
    this.DefineStreetTalk();
    this.DefineTalkTopics();
    this.DefineWitnesses();
    this.DefineBirths();
    this.DefineDeathLedger();
    this.DefineHierarchy();
    this.DefineRivalLife();
    this.DefineRivalMoments();
    this.DefineRivalSystem();
    this.DefineWhereabouts();
    this.DefineCombatSignals();
    this.DefineConcealment();
    this.DefineBounty();
    this.DefineClashes();
    this.DefineClearedStreets();
    this.DefineFactionApex();
    this.DefineHangouts();
    this.DefineHitSquad();
    this.DefineHunt();
    this.DefineHuntGrows();
    this.DefineHunted();
    this.DefineLivingStreet();
    this.DefineLoot();
    this.DefineQueue();
    this.DefineRivalEncounter();
    this.DefineSpawner();
    this.DefineStreetEvents();
    this.DefineStreetStories();
    this.DefineWannabe();
    this.DefineBossBar();
    this.DefineHubTab();
    this.DefineHubWeb();
    this.DefineHud();
    this.DefineHud2();
    this.DefineHud3();
    this.DefineMapPins();
    this.DefineNotify();
    this.DefinePhoneMessages();
    this.DefineRealPhone();
    this.DefineRivalPin();
    this.DefineScannerName();
    this.DefineTracking();
    this.DefineCrewLife();
    this.DefineMercy();
    this.DefineCrewBars();
    this.DefineGuide();
  }

  // ---- The Mod Settings page. ------------------------------------------------------------------------------
  protected func DefineSettings() -> Void {
    // Keep this line in every language, translated or not: Cyberbane asks the game for it to learn whether mod texts
    // load on this setup at all.
    this.Text("Cyberbane-Probe", "ok");
    // A notice, once a session, on a game whose mod texts do not load (Codeware's localization is not running).
    this.Text("Cyberbane-Localization-NotLoading", "your game is not loading mods' texts the usual way, so Cyberbane looks up its own. Mod Settings will still show keys like Cyberbane-Settings-Enabled until that is fixed: update Codeware and RED4ext for your game version. The log says more.");
    // ---- Settings: categories -------------------------------------------
    this.Text("Cyberbane-Settings-Category-General", "General");
    this.Text("Cyberbane-Settings-Category-Pacing", "How often they come");
    this.Text("Cyberbane-Settings-Category-Crews", "Crews and apex squads");
    this.Text("Cyberbane-Settings-Category-Reputation", "Reputation and money");
    this.Text("Cyberbane-Settings-Category-Civilians", "Crowds and morale");
    this.Text("Cyberbane-Settings-Category-Talk", "Street talk");
    this.Text("Cyberbane-Settings-StreetTalk", "Talk to people");
    this.Text("Cyberbane-Settings-StreetTalk-Desc", "Look at somebody up close with your hands empty and a Talk prompt comes up; press F and the game's own choice list opens: Greet, questions, deals, Dismiss, Antagonize, Intimidate and more. Scroll and press F to choose. How they answer, and what it does to your standing, depends on whether they know you, how much they and their gang fear and respect you, and how you work.");
    this.Text("Cyberbane-Settings-TalkShakedowns", "Shake-downs pay");
    this.Text("Cyberbane-Settings-TalkShakedowns-Desc", "Whether a ganger you intimidate may pay you to go away, once a day per gang. It costs you Conduct. Off, they only give up a Rival's hiding place or leave.");
    this.Text("Cyberbane-Settings-TalkExplain", "Say why someone won't talk");
    this.Text("Cyberbane-Settings-TalkExplain-Desc", "When you stand in front of somebody who won't talk to you for a reason you can't see, a short message says why. Off, nothing is said.");
    this.Text("Cyberbane-Settings-TalkFirst", "Ask first");
    this.Text("Cyberbane-Settings-TalkFirst-Desc", "On: looking at somebody up close brings up a single Talk prompt, and F opens the lines, the way the game's own conversations start. Off: the lines come up straight away.");
    this.Text("Cyberbane-Settings-TalkStopWalkers", "Passers-by stop to talk");
    this.Text("Cyberbane-Settings-TalkStopWalkers-Desc", "Somebody walking past stops when you start talking to them, and walks on when you are done. Off, they keep walking and the conversation ends when they are out of reach.");
    this.Text("Cyberbane-Settings-TalkLiars", "Some people lie");
    this.Text("Cyberbane-Settings-TalkLiars-Desc", "Now and then somebody sells you a story instead of a Rival's hiding place. The street lets you know afterwards. Off, everybody who tells you something tells the truth.");
    this.Text("Cyberbane-Settings-TalkHaggle", "Haggling");
    this.Text("Cyberbane-Settings-TalkHaggle-Desc", "When somebody names a price, in the street or by text, you can tell them it is too much, once. They may come down, stand firm, or ask for more. Off, the price is the price.");
    this.Text("Cyberbane-Settings-TalkPhoneDeals", "Leads are a deal by text");
    this.Text("Cyberbane-Settings-TalkPhoneDeals-Desc", "Asking around for a Rival on the Hub puts the word out, and somebody texts you a price you answer in the thread. Off, the Hub's button pays and hands you the place at once. Needs messages going to the phone.");
    this.Text("Cyberbane-Settings-StreetIntel", "Make people talk");
    this.Text("Cyberbane-Settings-StreetIntel-Desc", "Hold a ganger in a grab for a few seconds, crouch over one you put down, or scan one, and they may give up a Rival's hiding place, a Rival's fatal flaw, or who is coming for you. A Rival's body can carry word of another.");
    this.Text("Cyberbane-Settings-TalkBubbles", "Show who has something to say");
    this.Text("Cyberbane-Settings-TalkBubbles-Desc", "The game's talk icon over up to two people nearby who know where a Rival is lying low.");
    this.Text("Cyberbane-Settings-Informants", "Informants");
    this.Text("Cyberbane-Settings-Informants-Desc", "A Rival you spare twice may owe you, and a ganger you frighten enough can be turned. Either texts you a few tips over the next days. Now and then the last one is a set-up.");
    this.Text("Cyberbane-Settings-RivalFlaws", "Fatal flaws");
    this.Text("Cyberbane-Settings-RivalFlaws-Desc", "Some senior Rivals have one fatal flaw: a blade, something heavy, a bare fist, a quickhack or explosives kills them outright. Their people can tell you which.");
    this.Text("Cyberbane-Settings-MercyChoice", "Mercy is your choice");
    this.Text("Cyberbane-Settings-MercyChoice-Desc", "A Rival you put down alive is spared only when you walk off (or put your weapon away from a distance), or tell them so where they lie; finish them and they die. You can also make them give up another Rival, or run them out of Night City. Off, a Rival left breathing is spared as soon as the fight ends.");
    this.Text("Cyberbane-Settings-SendWord", "Calling out");
    this.Text("Cyberbane-Settings-SendWord-Desc", "Call a Rival out from their page on the Hub, and now and then a Rival calls you out instead of coming. They name a place and wait there with their people. Finishing it there pays more.");
    this.Text("Cyberbane-Settings-Category-Street", "Gang life");
    this.Text("Cyberbane-Settings-Bagmen", "Bagmen");
    this.Text("Cyberbane-Settings-Bagmen-Desc", "Now and then a gang's bagman walks the week's take across its turf near you, with one lookout. Put the bagman down and the eddies are yours; the gang takes the loss and won't like you for it.");
    this.Text("Cyberbane-Settings-Favours", "Favours");
    this.Text("Cyberbane-Settings-CorpWork", "Work for the corporations");
    this.Text("Cyberbane-Settings-CorpWork-Desc", "Now and then a corporation that doesn't hate you texts you a contract: one of its rivals' people at a place on your map, with two bodyguards. Put the target down, yourself or with your crew, and the corporation pays well and thinks much better of you. The one steady way to win a corporation over. The one you work for most calls most often.");
    this.Text("Cyberbane-Settings-Favours-Desc", "Ask a ganger who doesn't hate you whether they need anything done: run off a rival gang's lookout (they fight: put them down or make them run), or have a word with somebody who owes them money (scare them into paying with Intimidate or Antagonize; hurting them ends the favour). They pay, warm to you, and sometimes pass on a lead.");
    this.Text("Cyberbane-Settings-SitDowns", "Sit-downs");
    this.Text("Cyberbane-Settings-SitDowns-Desc", "Word reaches you that two gangs at war are meeting at a place and an hour. Crash it and both gangs lose strength and fear you more.");
    this.Text("Cyberbane-Settings-SitDownSize", "People per gang at a sit-down");
    this.Text("Cyberbane-Settings-SitDownSize-Desc", "How many of each gang turn up to a sit-down. Two gangs meet, so the sit-down has twice this many people. If too many of Cyberbane's people are already out, fewer turn up.");
    this.Text("Cyberbane-Settings-SitDownApex", "Apex fighters per gang at a sit-down");
    this.Text("Cyberbane-Settings-SitDownApex-Desc", "How many of each gang's people at a sit-down are its best, as tough and as well equipped as its apex squad: a heavy, a shooter, a blade and a netrunner, in that order. They stand their ground and drop apex loot. The rest are rank and file. Never more than the people per gang.");
    this.Text("Cyberbane-Settings-WhileOut", "While you were out");
    this.Text("Cyberbane-Settings-WhileOut-Desc", "A little after you load, one line about the latest thing that changed the street.");
    this.Text("Cyberbane-Settings-Surrender", "Gangers surrender");
    this.Text("Cyberbane-Settings-ClearedStreets", "Cleared streets stay clear (experimental)");
    this.Text("Cyberbane-Settings-ClearedStreets-Desc", "Wipe a gang out of a spot (six or more of theirs dead in one fight, none of them left standing there) and for three in-game days their people keep away from it: anybody of theirs who turns up there walks off, and the game takes them away once you can't see them, the way it does with somebody who runs. Story characters, vendors and anybody already fighting are never touched. Off by default.");
    this.Text("Cyberbane-Settings-Surrender-Desc", "Some beaten gangers give up instead of running: they drop their gun and stand where they are with their hands up, and your scanner says so. A Rival may drop to their knees instead, with Mercy is your choice on. They count as giving up only while they stay out of the fight; one who fights again or goes down no longer does. The Mox and the Scavengers give up often, Barghest never. Let them go and their gang thinks better of you; grab them and they talk; kill one who gave up and the street hears about it, and their gang takes it hard.");
    this.Text("Cyberbane-Settings-Category-Gangs", "Gangs");
    this.Text("Cyberbane-Settings-Category-Rivals", "Rivals");
    this.Text("Cyberbane-Settings-Category-RivalsYou", "Rivals and you");
    this.Text("Cyberbane-Settings-Category-MyCrew", "Your crew");
    this.Text("Cyberbane-Settings-Voices", "Voices for the moments");
    this.Text("Cyberbane-Settings-Sounds", "Sounds");
    this.Text("Cyberbane-Settings-Sounds-Desc", "The game's own sounds at Cyberbane's moments: a warning when an apex squad is on its way, their car's horn as it pulls up, a new pin on your map, loot worth having, your crew climbing a rank. Each one waits a while before it plays again, and nothing plays during a scene. Off, and only voices are left, under Voices for the moments.");
    this.Text("Cyberbane-Settings-CrewPace", "How hard your crew has it");
    this.Text("Cyberbane-Settings-CrewPace-Desc", "Easy: they climb the ranks faster, their wars are easier, and the first time one of them goes down in a fight they are only hurt. Hard: they climb slower and their wars are harder. Standard is in between.");
    this.Text("Cyberbane-Settings-Value-CrewPace-Easy", "Easy");
    this.Text("Cyberbane-Settings-Value-CrewPace-Standard", "Standard");
    this.Text("Cyberbane-Settings-Value-CrewPace-Hard", "Hard");
    this.Text("Cyberbane-Settings-CrewWeaponInHand", "Their own weapon in their hands (experimental)");
    this.Text("Cyberbane-Settings-CrewWeaponInHand-Desc", "A weapon you give one of your crew is the weapon they carry into a fight, rather than the way they fight and the damage it brings. They may still switch to a sidearm now and then. Yours comes back to you as it was if they die or leave. Off by default.");
    this.Text("Cyberbane-Settings-Voices-Desc", "People speak in their own game voices at Cyberbane's moments: a Rival's people as they find you, somebody giving up, a crew's sergeant calling a halt. In a conversation they answer in their own voice whenever it has a line for the answer, and with AudioXL installed V says V's own recorded words wherever V has them. Only the game's own recordings. Off, and those moments are subtitles alone.");
    this.Text("Cyberbane-Settings-MorningBrief", "Morning brief");
    this.Text("Cyberbane-Settings-MorningBrief-Desc", "At dawn each in-game day a broker texts you: what happened overnight, who is after you, and what is coming. Quiet when messages are off.");
    this.Text("Cyberbane-Settings-PanicInDark", "Panic in the dark");
    this.Text("Cyberbane-Settings-PanicInDark-Desc", "Pick off a crew without being seen and the rest grow afraid: they call out for whoever stopped answering, and after the second, somebody may run. Off, and a crew keeps its nerve however quietly you work.");
    this.Text("Cyberbane-Settings-MyCrew", "Your crew");
    this.Text("Cyberbane-Settings-MyCrew-Desc", "People can end up working for you: a Rival you spared before and beat down again, a ganger you frightened badly enough, a solo a broker offers, or one lent by a Friendly or Allied gang. Call them from the phone or the Hub when somebody comes for you. Off, and nobody offers, nobody joins, and nobody comes.");
    this.Text("Cyberbane-Settings-CrewComeOnOwn", "Come on their own");
    this.Text("Cyberbane-Settings-CrewComeOnOwn-Desc", "The most loyal of your crew turn up unasked when an ambush springs on you. Off, and they only come when you call.");
    this.Text("Cyberbane-Settings-ChippinIn", "Chippin' In (chance per apex fight)");
    this.Text("Cyberbane-Settings-ChippinIn-Desc", "When a gang's apex squad comes for you, one of your crew who is home or working (earning, recruiting, running money, watching the house; never training, at war or out on a job) may be listening. Take a blow that would kill you and they drop what they're doing: you go down, you're covered until they reach you, and they get you back on your feet and fight beside you. Once per fight. Never with Fenix Rebirth installed, which has its own way back. A Second Heart that is ready always goes first. 0 turns it off.");
    this.Text("Cyberbane-Settings-CrewOnJobs", "Your crew on jobs");
    this.Text("Cyberbane-Settings-CrewOnJobs-Desc", "Where your crew comes when you call. Gigs and side jobs: everywhere except the main story's own missions. Never: not near any job on the map. Everywhere but the story: any job, but never into the story itself. A cutscene or a safe place like your apartment always keeps them out.");
    this.Text("Cyberbane-Settings-Category-Home", "Home");
    this.Text("Cyberbane-Settings-AlliesCanDie", "Friends from other mods can die");
    this.Text("Cyberbane-Settings-AlliesCanDie-Desc", "Off: a friend who joined from Night City Allies (or another mod) only goes down in a fight, however Your crew can die is set.");
    this.Text("Cyberbane-Settings-AlliesCanTurn", "Friends from other mods can turn on you");
    this.Text("Cyberbane-Settings-AlliesCanTurn-Desc", "Off: a friend who joined from Night City Allies (or another mod) never turns on you or sells you out, however loyal they are.");
    this.Text("Cyberbane-Settings-CrewCanDie", "Your crew can die");
    this.Text("Cyberbane-Settings-CrewOwnCars", "Your crew drive after you");
    this.Text("Cyberbane-Settings-CrewOwnCars-Desc", "On, the ones with no seat in your car get a car of their own and follow you in it, and get out when you do. Off, they stay behind when your car is full.");
    this.Text("Cyberbane-Settings-CrewCanDie-Desc", "On, your crew can be killed like anybody else, and the ones who fall go on the memorial. Off, the game protects them the way it protects its own companions: hurt badly enough, they go down instead of dying, get back up a little later, and are out for a few hours once the fight is over.");
    this.Text("Cyberbane-Settings-CrewCallKey", "Call your crew (key)");
    this.Text("Cyberbane-Settings-CrewCallKey-Desc", "A key that calls your crew, or sends them home when they are with you. Not set at first: pick a key nothing else uses. It only works out in the game, never in a menu. The phone (My crew, Need you. Now.) and Call your crew on the Hub's Crew page do the same.");
    this.Text("Cyberbane-Settings-CrewBetrayal", "Betrayal");
    this.Text("Cyberbane-Settings-CrewBetrayal-Desc", "Somebody whose loyalty you let run low may sell you to the people hunting you, or come when called and turn on you in the fight, and live on as a Rival. The crew page and their texts always warn you first. Off, and nobody ever betrays you.");
    this.Text("Cyberbane-Settings-CrewFrightJoin", "Frightened into joining");
    this.Text("Cyberbane-Settings-CrewFrightJoin-Desc", "A ganger already afraid of you always joins your crew when you Intimidate them, if there is room. This slider sets how often one who only gives in to Intimidate joins too, instead of passing you tips. At 0, only the already afraid join.");
    this.Text("Cyberbane-Settings-CrewCutMult", "The weekly cut");
    this.Text("Cyberbane-Settings-CrewCutMult-Desc", "What your crew asks for each week, against the usual. At 0 they work for nothing and never ask.");
    this.Text("Cyberbane-Settings-StreetCredFollows", "Street Cred follows the legend");
    this.Text("Cyberbane-Settings-StreetCredFollows-Desc", "The biggest things you do (a Rival killed, open season survived, a bounty hunter beaten, the top of the hunters' ladder) give a little of the game's own Street Cred, so its vendors and gigs follow your name. Off, and Cyberbane leaves Street Cred to the game.");
    this.Text("Cyberbane-Settings-RunWithCrew", "Run with a crew");
    this.Text("Cyberbane-Settings-RunWithCrew-Desc", "With a gang Friendly to you or better, ask one of its people to watch your back: two of them (three if they are Allied) come and follow you, the way the game's own companions do, and fight whoever fights you. They go home after an in-game hour, when you leave their turf for long, drive off, go to a job, or shoot one of them. Once a day. Off, and nobody comes with you.");
    this.Text("Cyberbane-Settings-OneOfTheirs", "One of theirs");
    this.Text("Cyberbane-Settings-OneOfTheirs-Desc", "A gang that is Allied with you may offer to make you one of its own. Say yes to any of its people and you count as wearing their colours everywhere, their enemies know you as one of them, their people greet you, and once a week they ask a favour that costs standing if you ignore it. You can leave whenever you like, at a cost. Off, and nobody makes the offer.");
    this.Text("Cyberbane-Settings-Ransom", "Ransom");
    this.Text("Cyberbane-Settings-Ransom-Desc", "Talk to a ganger who has given up: hold them for their gang's money, which they pay or come to take back by force, or hand them to a gang at war with theirs. Needs Gangers surrender on. Off, and you can only let them go.");
    this.Text("Cyberbane-Settings-Netrunning", "Netrunning");
    this.Text("Cyberbane-Settings-Netrunning-Desc", "With a cyberdeck in: empty the account of a ganger who has given up (talk to them; it costs some Conduct and their gang hears of it), take a cut of a stronghold's money by breaching its network from inside (an access point, or one of its people by Remote Breach), and have a drone or android you set friendly follow you until the hack wears off. Off, the game's own hacks work as they always do.");
    this.Text("Cyberbane-Settings-TalkLies", "Feed the street a lie");
    this.Text("Cyberbane-Settings-TalkLies-Desc", "Tell a talkative passer-by or a frightened ganger that you have left town, and whoever is after you starts looking in the wrong place and cools off for a while. A bad liar, or a listener who lies for a living, sells you out instead. Off, and the line is not offered.");
    this.Text("Cyberbane-Settings-RivalChrome", "Rivals get chrome");
    this.Text("Cyberbane-Settings-RivalChrome-Desc", "Every time a Rival climbs (a rank, an escape, being spared, putting you down) they can come back with an implant that answers how you hurt them: shot, subdermal armour; cut, dermal plating; hacked, a firewall; outrun, reinforced tendons; burned, smoke-filter optics. Stats and the game's own abilities only; it shows on their page and in the scanner. Off, and Rivals only have their traits.");
    this.Text("Cyberbane-Settings-Facedown", "The facedown");
    this.Text("Cyberbane-Settings-Facedown-Desc", "When a Rival gets close before anybody has fired, everyone stops: talk to them to stare them down, draw first, walk away, or ask for a fight one on one. A Rival who owes you or is afraid of you can be talked out of it altogether. Off, and Rivals just open fire.");
    this.Text("Cyberbane-Settings-NobodyButMe", "Nobody kills you but me");
    this.Text("Cyberbane-Settings-NobodyButMe-Desc", "Outnumbered by one gang, a Rival of another gang with a claim on you (they beat you, got away from you, or you let them go) can turn up to fight at your side, then leaves with a promise to finish it with you later. About once a day at most.");
    this.Text("Cyberbane-Settings-BackFromDead", "Back from the dead");
    this.Text("Cyberbane-Settings-BackFromDead-Desc", "Rarely, a Rival you killed comes back weeks later, rebuilt by a back-alley ripperdoc, with heavier chrome and a new name. Never one you finished with a finisher or their fatal flaw. Off, and the dead stay dead.");
    this.Text("Cyberbane-Settings-RivalFeuds", "Rivals at war, and their bonds");
    this.Text("Cyberbane-Settings-RivalFeuds-Desc", "Rivals of gangs at war hunt each other between your fights, and one can kill the other off screen; you can set one on another when you spare them. Two Rivals of a gang can be bound as mentor and protégé, lovers or partners: kill one and the other answers it. Off, and Rivals only ever go after you, never each other.");
    this.Text("Cyberbane-Settings-Trophies", "Trophies");
    this.Text("Cyberbane-Settings-Trophies-Desc", "Kill a named Rival of rank two or more and the weapon they carried goes into your inventory, once each. Chrome arms only gangers wear come as your own kind of them. Off, and only the usual loot.");
    this.Text("Cyberbane-Settings-Category-SafeAreas", "Safe areas and jobs");
    this.Text("Cyberbane-Settings-Preset-Desc", "Subtle, Default or Dramatic sets how loud and how often everything is, in one go, overwriting what is there. Blood feud puts your Rivals first, Turf war the gangs and their streets, and Quiet life keeps the street and talk with hardly anybody hunting you. Custom leaves your own numbers as they are.");
    this.Text("Cyberbane-Settings-RenownGain-Desc", "How fast your name spreads.");
    this.Text("Cyberbane-Settings-DreadGain-Desc", "How fast you become frightening. Dread is the score that makes people back off.");
    this.Text("Cyberbane-Settings-Decay-Desc", "How fast reputation fades when you stop earning it. Zero never fades.");
    this.Text("Cyberbane-Settings-RumorSpread-Desc", "How far word about you carries between districts. Lower keeps your name local.");
    this.Text("Cyberbane-Settings-StreetCredFloor-Desc", "Counts the Street Cred you already have as reputation already earned.");
    this.Text("Cyberbane-Settings-CivReactions-Desc", "Whether civilians look over, step aside, freeze or run when you come near.");
    this.Text("Cyberbane-Settings-CivIntensity-Desc", "How strongly civilians react to you. Low: they look over. Middle: they flinch and step aside. High: the people closest to you freeze or run.");
    this.Text("Cyberbane-Settings-MaxReactingCiv-Desc", "How many civilians may react at the same time.");
    this.Text("Cyberbane-Settings-PanicDriving-Desc", "Whether drivers pull away in a hurry when a frightening V is near.");
    this.Text("Cyberbane-Settings-GangReactions-Desc", "Whether gang members read your standing with them and act on it.");
    this.Text("Cyberbane-Settings-HostileOnSight-Desc", "Whether a gang at vendetta draws the moment they recognise you.");
    this.Text("Cyberbane-Settings-Warnings-Desc", "Whether a hostile gang gives you one spoken warning before turning on you.");
    this.Text("Cyberbane-Settings-CyberpsychoRivals-Desc", "A cyberpsycho you take alive may come back as a rival, with their own name and strength.");
    this.Text("Cyberbane-Settings-FactionDisguises-Desc", "Whether wearing a gang's or a corporation's own gear makes them slower to place you. The more of it you wear, the better it works.");
    this.Text("Cyberbane-Settings-ClothingCounts", "Clothes and masks count");
    this.Text("Cyberbane-Settings-ClothingCounts-Desc", "On: clothes cover chrome, a mask hides who you are, a gang's gear fools that gang, and what you wear changes how dangerous you look. Off: wear anything, nothing you have on is read and all your chrome shows.");
    this.Text("Cyberbane-Settings-TurfOnMap", "Turf on the map");
    this.Text("Cyberbane-Settings-TurfOnMap-Desc", "Whether the game's map lists the gang that has taken a district. Turn off if another mod draws its own territory on the map.");
    this.Text("Cyberbane-Settings-Tribute-Desc", "Whether a gang that fears you sends eddies to stay on your good side.");
    this.Text("Cyberbane-Settings-TributeMult-Desc", "How much that tribute pays.");
    this.Text("Cyberbane-Settings-HitSquads-Desc", "Whether gangs send people after you. This also controls apex squads.");
    this.Text("Cyberbane-Settings-HitSquadFreq-Desc", "How soon a gang with a grudge comes for you. Each gang waits by how it stands with you, how hurt and how broken it is, and how far off you are; this stretches or shortens all of it.");
    this.Text("Cyberbane-Settings-Morale-Desc", "Whether enemies can lose their nerve and run. How likely depends on how hurt and alone they are, their rank, what they just saw, and how much their gang fears you.");
    this.Text("Cyberbane-Settings-MoraleIntensity-Desc", "How easily enemies break. Zero means nobody runs.");
    this.Text("Cyberbane-Settings-MaxBreakFraction-Desc", "The most of one group that may run, so a room never routs together.");
    this.Text("Cyberbane-Settings-VendorPricing-Desc", "Whether your reputation changes what vendors charge you.");
    this.Text("Cyberbane-Settings-MaxDiscount-Desc", "The largest discount your reputation can earn you, as a percentage.");
    this.Text("Cyberbane-Settings-GigBonus-Desc", "Whether fixers pay the famous more on job payouts.");
    this.Text("Cyberbane-Settings-GigBonusMult-Desc", "How big that payout bonus is.");
    this.Text("Cyberbane-Settings-Rivals-Desc", "Whether enemies who get away from you, or who you spare, come back as named Rivals.");
    this.Text("Cyberbane-Settings-MaxRivals-Desc", "How many Rivals you carry at once. At the limit nobody new takes against you, and the ones you have close in faster.");
    this.Text("Cyberbane-Settings-DeathsRemembered-Desc", "Whether whoever kills you can come back as a Rival.");
    this.Text("Cyberbane-Settings-RivalHideouts-Desc", "Gangs and the street sometimes text you where a Rival was last seen. Go there on foot and they may be waiting, not expecting you.");
    this.Text("Cyberbane-Settings-RivalSurprise-Desc", "With Rivals warn you first on: the chance that a Rival comes without a word anyway, rolled each time one comes for you. They come in shooting, with no facedown.");
    this.Text("Cyberbane-Settings-RivalEntranceSlow", "Slow time as a Rival walks up");
    this.Text("Cyberbane-Settings-RivalEntranceSlow-Desc", "About a second of slow time when a Rival who came for you walks up. Never in a fight, a scene, a car or on top of your own slow time. Off, and time runs on.");
    this.Text("Cyberbane-Settings-RivalGrudgeHours-Desc", "Hours before somebody you spared, or who got away, comes back as a Rival. 0: soon after the fight. Each takes between half and one and a half times this. Rival frequency sets how often it happens at all.");
    this.Text("Cyberbane-Settings-BrokersWait-Desc", "On: the local brokers keep what they hear about you until you text them. The first time one has word, they only text to say so; answer \"Anything for me?\" in their thread. Needs texts in the phone.");
    this.Text("Cyberbane-Settings-RivalsWarnFirst-Desc", "On: a Rival texts you before they come for you, and the line at the top of the screen counts down to them. Off: they turn up without a word. A lookout you paid, or your crew's lookouts, can still see them coming.");
    this.Text("Cyberbane-Settings-RivalTeamUps-Desc", "Now and then, a Rival who comes for you brings other Rivals of the same gang, more often when the one leading runs a crew. Each fights, falls, runs or is spared on their own. Off, Rivals always come one at a time.");
    this.Text("Cyberbane-Settings-RivalTeamSize-Desc", "How many Rivals one team-up can be, counting the one leading it.");
    this.Text("Cyberbane-Settings-PsychoBreaks-Desc", "A top-rank Rival who keeps losing to you may push their chrome too far and come back a cyberpsycho: relentless, harder to put down, but never unkillable.");
    this.Text("Cyberbane-Settings-RivalFreq-Desc", "How soon a Rival comes looking again. Each waits by how much they hold against you; this stretches or shortens all of it.");
    this.Text("Cyberbane-Settings-Whispers-Desc", "Whether you overhear people talking about you as you pass, and the tips passers-by give (who is hanging out where, who is asking about you). Off: none of it, and the asking-about tips come by text.");
    this.Text("Cyberbane-Settings-WhisperCooldown-Desc", "The gap between overheard lines.");
    this.Text("Cyberbane-Settings-CarsOnFoot-Desc", "Lets gangs, Rivals and apex squads drive to you while you are on foot, pull up and get out. Off, they only drive while you are driving and otherwise walk in out of sight. Turning it off takes effect at once.");
    this.Text("Cyberbane-Settings-Toasts-Desc", "Whether Cyberbane says anything on screen at all: phone, cards, notices and overheard lines. Off changes nothing about the way the mod plays. The answer to a button you press on the Hub or here still shows. Two things have settings of their own: the line at the top of the screen (Hunt line on the HUD, under General) and the health bar under it (Health bar in fights, under Messages and HUD).");
    this.Text("Cyberbane-Settings-MessageHold-Desc", "How long Cyberbane's words stay on screen, as a percentage: messages, the phone's pop-ups, what you overhear, and every line of a conversation, including what people tell you. Longer lines stay longer on their own; this stretches them all. A message waits for the one before it to finish, so none is cut short.");
    this.Text("Cyberbane-Settings-EncounterGap-Desc", "How long the city leaves you alone after a fight before anybody new is picked to come for you, in real minutes of play. Menus and loading screens don't count. With Everybody rests after a fight off, Rivals, crews and apex squads each rest on their own.");
    this.Text("Cyberbane-Settings-RestTogether", "Everybody rests after a fight");
    this.Text("Cyberbane-Settings-RestTogether-Desc", "On: after any fight with Cyberbane's people, Rivals, crews and apex squads all wait out the minutes above before the next one is picked, and nobody new is lined up while a fight is on. Off: each of the three keeps its own rest, so a Rival, then a crew, then an apex squad can come one after another.");
    this.Text("Cyberbane-Settings-SleepPeace", "Quiet after a night at home (game hours)");
    this.Text("Cyberbane-Settings-SleepPeace-Desc", "Sleep in one of your own beds and nobody is sent after you for this many in-game hours afterwards. Anybody already on their way still comes. 0 turns it off.");
    this.Text("Cyberbane-Settings-HomeGround", "Home ground");
    this.Text("Cyberbane-Settings-HomeGround-Desc", "The building around each of your apartments, with its lobby, corridors and car park: about a hundred metres around the apartment, at any height. Cyberbane learns each one the first time you are inside it or sleep there. Quiet: nobody Cyberbane sends comes for you there, people already looking for you won't find you there, and no bagmen, gang events or street fights start there. A fight that followed you in carries on, and a gang at war with your crew raiding your stronghold comes for it while the raid lasts. Quiet except a vendetta: the same, except a gang at Vendetta may still come for you there. Open: home ground is like anywhere else.");
    this.Text("Cyberbane-Settings-MarkHome", "Make where I stand a home");
    this.Text("Cyberbane-Settings-MarkHome-Desc", "Stand in a home Cyberbane doesn't know about, like a house from another mod, and turn this on: the building around you becomes home ground, the same as your apartments. Turn it off before you mark another place.");
    this.Text("Cyberbane-Settings-ForgetHome", "Forget the home I stand in");
    this.Text("Cyberbane-Settings-ForgetHome-Desc", "Stand in a place Cyberbane treats as your home and turn this on, and it stops being home ground. One of your own apartments is learned again the next time you are inside it.");
    this.Text("Cyberbane-Settings-TurfWars-Desc", "Hurting a gang weakens it, most of all on its own streets. A broken gang loses its districts to its enemies next door, and they stay taken until somebody takes them back. Off keeps every gang on its own streets.");
    this.Text("Cyberbane-Settings-VendettaApexSquad-Desc", "Every crew a gang sends is led by its apex squad: a heavy, a shooter, a blade and a netrunner. Off sends the crew alone.");
    this.Text("Cyberbane-Settings-ApexArrivalSound-Desc", "Plays the game's own MaxTac descent horn when a gang sends its apex squad.");
    this.Text("Cyberbane-Settings-ApexBossBar-Desc", "A health bar at the top of the screen for the Rival, apex fighter or bounty hunter you are fighting: whoever you hit last, or whoever is hurting you. Hit someone else and it moves to them. The line of text above it is a setting of its own: Hunt line on the HUD, under General.");
    this.Text("Cyberbane-Settings-RivalGameBossBar-Desc", "The bar is the game's own boss bar, the long one across the top of the screen. Off: Cyberbane draws a smaller bar of its own. Either way only with the health bar on.");
    this.Text("Cyberbane-Settings-VendettaSquads-Desc", "A gang at vendetta simply comes for you rather than rolling dice. The Hub shows how long until they arrive.");
    this.Text("Cyberbane-Settings-VendettaSquadSize-Desc", "How many a vendetta sends at full menace. Lower it if the frame rate dips when a crew arrives.");
    this.Text("Cyberbane-Settings-VehicleArrivals-Desc", "Rivals, crews and apex squads drive to you whenever a car can be sent, and give chase if you are driving. If a car cannot get through, they come on foot.");
    this.Text("Cyberbane-Settings-ApexStrength-Desc", "How dangerous a gang's apex squad is, as a percentage of a full boss build. 100 matches the game's own set piece enforcers; 55 is hard but fair. They are also measured against you: each takes a few seconds of your best weapon's fire to put down, longer the higher this is, hits hard enough to get through your armour, and scales with your level the way Adam Smasher does, a share of his strength each (more the higher this is). No single hit takes more than a set part of their health. Rivals have their own slider, under Rivals.");
    this.Text("Cyberbane-Settings-RivalStrength-Desc", "How dangerous a Rival is, as a percentage of a full boss build. A new Rival gets part of it and grows into the rest with every escape, mercy and kill, and running a crew adds a little. 55 is hard but fair. Your menace and the game's difficulty scale it further.");
    this.Text("Cyberbane-Settings-LootDrops-Desc", "Rivals, apex squads and a gang's best leave you something extra when you put them down, straight into your inventory, on top of what is on their bodies: the higher they ranked, the better it is. The rank and file carry only what the game gives them, on their bodies.");
    this.Text("Cyberbane-Settings-Scouts-Desc", "A gang that cannot find you sends one scout ahead of the crew. Put the scout down, pay them to keep quiet (with Pay the street on, under Street talk), or stay out of their sight until they lose you, and the crew never comes.");
    this.Text("Cyberbane-Settings-DistrictLine-Desc", "Where you stand in the district you are in, shown on the hunt line while nobody is after you. Always: it stays up. Briefly: it shows when you arrive somewhere and when your standing there changes, then clears. Off: never shown.");
    this.Text("Cyberbane-Settings-DistrictLineSeconds-Desc", "How long the district line stays up, when it is set to Briefly.");
    this.Text("Cyberbane-Settings-HudLine-Desc", "The line of text at the top of the screen. Everything: the full story, all the time. Hunts only: only while somebody is on their way or out looking. Off: hidden. The health bar under it is a setting of its own: Health bar in fights, under Messages and HUD.");
    this.Text("Cyberbane-Settings-ShowCountdowns-Desc", "Show exact times on the Hub and the HUD line. Off says soon, any moment or later instead.");
    this.Text("Cyberbane-Settings-Bounties-Desc", "Putting down a Rival, a crew or an apex squad earns you eddies, paid by a gang at war with theirs a few in-game hours later, once word has reached them. This is a reward to you, not the price on your head (that is A price on your head, under Being hunted).");
    this.Text("Cyberbane-Settings-MoneyMult", "How much Cyberbane pays");
    this.Text("Cyberbane-Settings-MoneyMult-Desc", "Scales the money Cyberbane gives you: bounties, contracts, jobs, tribute, sales and the cash its people carry. Lower it if you play with an economy mod. Money already in your crew fund is not changed.");
    this.Text("Cyberbane-Settings-ApexTraits-Desc", "Each apex gets two traits of its own, so no two fight the same way. Stands down on its own when New Game Plus is installed.");
    this.Text("Cyberbane-Settings-TwrCompat-Desc", "Auto or On: They Will Remember or Night City Remembers decides who is hostile to you, and Cyberbane follows it: every gang it has hostile is hostile here, hostility on sight is left to it, and nobody it has hostile offers you a word. They Will Remember also takes over crews and disguises. Night City Remembers sends nobody after you, so Cyberbane's crews still come. Off: Cyberbane decides; turn hostility off in the other mod's own settings so the two do not disagree.");
    this.Text("Cyberbane-Settings-LogLevel-Desc", "How much Cyberbane writes to its log. Only worth raising for a bug report.");
    this.Text("Cyberbane-Settings-FreezeReputation-Desc", "Stops your reputation changing. Everything already earned keeps working.");
    this.Text("Cyberbane-Settings-HudScale-Desc", "Size of Cyberbane's own screens and bars, on top of the scaling it already does for your resolution.");
    this.Text("Cyberbane-Settings-ResetAll-Desc", "Clears everything Cyberbane recorded on this save: scores, factions, districts, Rivals, titles and log. Turn it on and hit Apply. It stays on in this menu afterwards and does nothing more; to reset again, turn it off, Apply, then on and Apply. Older saves of this playthrough are reset too when they load; Undo the last Start over on the Hub's History page takes that back, and a save from before it then loads as it was.");
    this.Text("Cyberbane-Settings-SeparateSave-Desc", "For two characters whose Cyberbane records got mixed up, so one is followed by what the other did. Load the character that should not have them, turn this on and hit Apply: that save gets records of its own and keeps everything it earned, and Rivals made from the other character's deaths go. Use it on each of that character's saves. Like the reset, off and on again to use it again.");
    this.Text("Cyberbane-Settings-SafeZoneSpawns", "Allow spawns in safe areas");
    this.Text("Cyberbane-Settings-QuestAreas", "Stay out of quest areas");
    this.Text("Cyberbane-Settings-StoryWaits", "Wait for conversations and the story");
    this.Text("Cyberbane-Settings-StoryWaits-Desc", "Nobody is sent after you while you talk, shop or loot, while the story limits what you can do, or while somebody from the story is with you. Turn it off if the Hub keeps saying you are talking or in a story when you are not. Off, people can walk in on a conversation or a job, even where you can't draw. Cutscenes stay protected.");
    this.Text("Cyberbane-Settings-QuestAreaRadius", "Quest area size (metres)");
    this.Text("Cyberbane-Settings-QuestAreas-Desc", "Nobody is sent after you while you are on a job (any active one, tracked or not), in a conversation or in a restricted area, and hunters already out hold back until you leave it, even once they have found you. The story's own scenes are protected whatever this is set to.");
    this.Text("Cyberbane-Settings-QuestAreaRadius-Desc", "How close to an active objective counts as being on the job. 80 covers almost every gig site.");
    this.Text("Cyberbane-Settings-SafeZoneSpawns-Desc", "Let them turn up inside apartments, bars and clinics. Off by default, because the game disarms you there.");
    this.Text("Cyberbane-Settings-SafeZoneCombat", "Let me fight in safe areas");
    this.Text("Cyberbane-Settings-SafeZoneCombat-Desc", "Keeps your hands free in a safe area so you can fight back. Use it with the setting above.");
    this.Text("Cyberbane-Settings-Category-UI", "Messages and HUD");
    this.Text("Cyberbane-Settings-HubPauseMenu", "Hub in the pause menu");
    this.Text("Cyberbane-Settings-HubPauseMenu-Desc", "Off: the Hub is the CYBERBANE tab at the top of the game menu, after Journal (with the game's radial menu, open Character and it is beside it). On: the tab goes, and the Hub is Cyberbane in the pause menu (Escape). Turn this on if you cannot find the tab.");
    this.Text("Cyberbane-Settings-Category-Factions", "Factions");
    this.Text("Cyberbane-Settings-Category-GangView", "How gangs and corps see you");
    this.Text("Cyberbane-Settings-Category-Advanced", "Advanced");
    this.Text("Cyberbane-Settings-Category-Turf", "Turf");
    this.Text("Cyberbane-Settings-Category-Hunted", "Being hunted");
    this.Text("Cyberbane-Settings-FairVolley", "A fair first volley");
    this.Text("Cyberbane-Settings-FairVolley-Desc", "For a couple of seconds after Cyberbane's people first find you, their aim is off, so the opening shots aren't the end of the fight.");
    this.Text("Cyberbane-Settings-LieLow", "Lie low");
    this.Text("Cyberbane-Settings-LieLow-Desc", "While they're still searching for you, changing clothes or slipping into another district out of sight can make them lose the trail. It works before they get to you too: once a gang has sent people, changing how you look, putting on a mask, leaving the district, riding the metro or going home each break the trail. One change and they come in looking in the wrong place; two or more and they may lose you before they set off. Not a gang at Vendetta, one that has a tracker on you, or one whose streets you are standing on: they know where you are. The Hub's gang page says when a gang is still hot about you or cooling off.");
    this.Text("Cyberbane-Settings-Haunts", "They learn your haunts");
    this.Text("Cyberbane-Settings-Haunts-Desc", "The districts you spend most time in become known. A hunt that starts in one of them starts closer to you.");
    this.Text("Cyberbane-Settings-Trackers", "Trackers");
    this.Text("Cyberbane-Settings-Trackers-Desc", "A quickhack from one of Cyberbane's netrunners can plant a tracker on you: for half a day that gang knows where you are, and the HUD line says so. Spend a minute somewhere safe (home, a clinic, a ripperdoc's chair) to dig it out.");
    this.Text("Cyberbane-Settings-OpenSeason", "Open season");
    this.Text("Cyberbane-Settings-OpenSeason-Desc", "The top of a gang's anger. Sworn against you, with many of theirs dead and a leader to call it, a gang can declare open season: for a whole day every one of them knows your face and a crew comes every hour. Survive it, kill their leader, or pay a crippling price. Surviving leaves them afraid of you.");
    this.Text("Cyberbane-Settings-StreetClashes", "Rival gangs clash in the street");
    this.Text("Cyberbane-Settings-StreetClashes-Desc", "On a contested street, where a gang is challenging for the district or two gangs at war both work the corners, now and then a few of their people go at each other while you are around. Whoever is left standing gains a little ground. Never at a job, in a scene or somewhere safe, and only one clash every ten minutes or so. Off, and gangs only fight each other in Cyberbane's own street events.");
    this.Text("Cyberbane-Settings-PriceOnHead", "A price on your head");
    this.Text("Cyberbane-Settings-PriceOnHead-Desc", "A gang sworn against you, a Rival who has met you often, or a corporation can put a price on you. Named solos from the hunters' ladder take it, one at a time and sometimes two, about once every nine in-game hours, and text you first. Beat one ranked above you and you take their place; at the top you are the most dangerous merc in Night City. It ends when you pay it off on the Hub, kill whoever put it up (a gang's leader, when a gang did), or they stop wanting you dead. Off, and nobody puts a price on you.");
    this.Text("Cyberbane-Settings-CorpContracts", "The corporations hire killers");
    this.Text("Cyberbane-Settings-CorpContracts-Desc", "Arasaka, Militech and Kang Tao answer with money first: when they want you dead they open a contract and hire the hunters' ladder, and the contract can be bought off at a corporate price. Push one of them to a vendetta and it sends its own kill teams as well. Once you are a Legend, a corporation may also offer you a contract on a gang's leader, or warn you off. Off, and the corporations send crews like any gang.");
    this.Text("Cyberbane-Settings-Lookouts", "Lookouts in the crowd");
    this.Text("Cyberbane-Settings-Lookouts-Desc", "On a hostile gang's streets, somebody in the crowd is watching for you, and your scanner shows who. Put them down, or pay or scare them into silence (with Pay the street on, under Street talk), before they report you, and the gang never hears you were there.");
    this.Text("Cyberbane-Settings-Category-Word", "Word on the street");

    // ---- Settings: the street reads you -------------------------------
    this.Text("Cyberbane-Settings-StreetReadsMoment", "Night, rain and blood");
    this.Text("Cyberbane-Settings-StreetReadsMoment-Desc", "The street reads the moment. At night and in the rain a face is harder to place and fewer people see a kill. Badly hurt, people back away from you and gangers who feared you get bolder. Just after a fight, the crowd keeps its distance and talks about what it saw.");
    this.Text("Cyberbane-Settings-DistrictTempers", "District temperaments");
    this.Text("Cyberbane-Settings-DistrictTempers-Desc", "Each district takes things its own way. Watson talks fast and forgets fast, Heywood remembers every name and tells the Valentinos, City Center sees nothing, Pacifica and Dogtown are hard to scare. Sets how fast word moves on, how easily people frighten, how long a place remembers and how often a witness talks.");
    this.Text("Cyberbane-Settings-WitnessesCall", "Witnesses tell the gang");
    this.Text("Cyberbane-Settings-WitnessesCall-Desc", "Somebody who sees you hurt a ganger may go and tell their gang. You get a few seconds: talk to them, or put them down. If word gets out, the gang comes looking for you in that district without sending a scout first. They never call the police.");
    this.Text("Cyberbane-Settings-Wannabes", "Wannabes");
    this.Text("Cyberbane-Settings-Wannabes-Desc", "Once your name means something, a kid out to make theirs can square up to you, fists only. Beat them, walk away or lose, and the street hears how it went. Never in a safe area or near a job.");
    this.Text("Cyberbane-Settings-PlacesRemember", "Places remember");
    this.Text("Cyberbane-Settings-PlacesRemember-Desc", "Where something big happened (a room full of bodies, a boss put down) the street remembers for a few days: people there talk about it, the gang that lost people there is jumpy, and it is slow to send anybody back. How long depends on the district.");
    this.Text("Cyberbane-Settings-BraindanceGoesRound", "The braindance goes round");
    this.Text("Cyberbane-Settings-BraindanceGoesRound-Desc", "When you do something huge in front of people, somebody recorded it, and it is on every BD stall in the city at once instead of spreading a district at a time.");
    this.Text("Cyberbane-Settings-PayTheStreet", "Pay the street");
    this.Text("Cyberbane-Settings-PayTheStreet-Desc", "Two more things to say in street talk. Pay somebody off the street to keep watch, and for a few hours in that district you get more warning of anybody coming for you, and a text when they show. And a witness running to a gang, a gang's lookout in the crowd, or a scout who hasn't called it in yet can be paid to forget they saw you.");
    this.Text("Cyberbane-Settings-KnownByCarAndGun", "Known by your car and gun");
    this.Text("Cyberbane-Settings-KnownByCarAndGun-Desc", "Keep turning up to fights in the same car, or keep using the same gun, and the gangs come to know it. Once they do, a mask will not hide you in that car or with that gun in your hands. The Hub's gang page says what they know.");
    this.Text("Cyberbane-Settings-BossesSeeThrough", "Bosses see through disguises");
    this.Text("Cyberbane-Settings-BossesSeeThrough-Desc", "A gang's officers and elites take a closer look. Stay near one for a few seconds with a mask or their colours on and they may see who you are.");
    this.Text("Cyberbane-Settings-GangCodes", "Gang codes");
    this.Text("Cyberbane-Settings-GangCodes-Desc", "Each gang lives by its own code: what it respects, what it never forgives, how it fights and how it makes peace. The Valentinos value mercy and never forget a shot surrender, the Claws are business, the Animals respect fists, Barghest never break, the Mox protect Jig-Jig Street and never send their best, killing Scavengers pleases everybody. The Hub's gang page tells you each gang's code as you learn it. Off, every gang behaves alike.");
    this.Text("Cyberbane-Settings-GangsAdapt", "Gangs adapt to how you fight");
    this.Text("Cyberbane-Settings-GangsAdapt-Desc", "Each gang notices how you hurt its people. Keep shooting them and they come in armour; keep fighting up close and they come tougher; keep hacking them and they run fresh ICE; keep taking them quietly and their hunters keep their eyes open. They text you when they change, and it fades when you change how you fight. How they look never changes.");
    this.Text("Cyberbane-Settings-Gatherings", "Gatherings");
    this.Text("Cyberbane-Settings-Gatherings-Desc", "Gangs gather near you at a set time, and the street tells you where and when: a funeral after a Rival or a boss of theirs dies, a celebration after they take a district, an initiation, a recruiting drive. Crash one and they feel it (a funeral is never forgiven); let it happen and they come out stronger. At a funeral you can pay your respects instead.");
    this.Text("Cyberbane-Settings-DealsAndRackets", "Arms deals and rackets");
    this.Text("Cyberbane-Settings-DealsAndRackets-Desc", "A gang buying guns from another, or collecting its take, near you at a set time. Crash a deal and the crate is yours; hit a racket and the cash is. Leave them be and the gang grows stronger.");
    this.Text("Cyberbane-Settings-WarChest", "War chests and manpower");
    this.Text("Cyberbane-Settings-WarChest-Desc", "Every gang has money and people. Its streets earn it eddies; crews, apex squads, tribute and the rewards it pays out for kills cost it. Rob its bagmen and hit its rackets and it sends fewer people; massacre its crews and its ranks empty for days. The Hub's gang page says if a gang is flush, counting every eddie, or broke.");
    this.Text("Cyberbane-Settings-BackAGang", "Back a gang");
    this.Text("Cyberbane-Settings-BackAGang-Desc", "Tell one of a gang that likes you that their war is yours. Hurting their enemies where they fight counts double with them, and every week they pay you a cut for each district they hold. Their enemies like you less. You can change sides once a week.");
    this.Text("Cyberbane-Settings-CommonEnemy", "A common enemy");
    this.Text("Cyberbane-Settings-CommonEnemy-Desc", "Rarely, two gangs at war that both fear and hate you call a truce for a day and send their crews together. Only once you're Infamous.");
    this.Text("Cyberbane-Settings-OwnStreets", "Streets that answer to you");
    this.Text("Cyberbane-Settings-OwnStreets-Desc", "The endgame of the turf war: as a Legend, a district where your name is everything and every gang is broken answers to you. The gangs keep their corners, but nobody comes after you there and they pay you every week to pass through. A district becomes yours only when your crew takes it.");
    this.Text("Cyberbane-Settings-TalkIncite", "Set gangs on each other");
    this.Text("Cyberbane-Settings-TalkIncite-Desc", "In street talk, tell a ganger their enemies are planning a hit on them. Believed, both gangs lose a little ground and the next street fight near you is between them. Not believed, they take offence.");
    this.Text("Cyberbane-Settings-GangFights", "Fights between gangs");
    this.Text("Cyberbane-Settings-GangFights-Desc", "Gangs at war settle things near you, and the street tells you where and when: an execution of one of a rival gang's people, a street fight that decides who holds the ground, a hunt for somebody who crossed them. Step in, pick a side, or let it play out. They come up less often than gatherings.");
    this.Text("Cyberbane-Settings-PowerStruggles", "Power struggles");
    this.Text("Cyberbane-Settings-PowerStruggles-Desc", "When a gang's leader falls and two of their lieutenants want the chair, both text you for help. Kill one and the other takes the chair and owes you; kill both and the gang tears itself apart. Sparing one decides nothing.");
    this.Text("Cyberbane-Settings-GangLifeOften", "How often gangs get together");
    this.Text("Cyberbane-Settings-GangLifeOften-Desc", "How often gatherings, deals and rackets come up. At 1.0, about one every thirty-five minutes of play when there's a gang around; sit-downs keep their own pace.");
    this.Text("Cyberbane-Settings-LifepathHeadStart", "A head start from your lifepath");
    this.Text("Cyberbane-Settings-LifepathHeadStart-Desc", "When Cyberbane starts a playthrough (a new game, or Start over) your past counts: a Nomad starts known and liked by the Aldecaldos and disliked by the Wraiths, a Street Kid known to the Valentinos and Heywood, a Corpo known to Arasaka and not kindly. A playthrough Cyberbane already knows is never changed.");

    // ---- Settings: general ----------------------------------------------
    this.Text("Cyberbane-Settings-Enabled", "Enabled");
    this.Text("Cyberbane-Settings-Enabled-Desc", "Turns Cyberbane on or off. Off stops every reaction and reverts temporary changes; your reputation is kept.");
    this.Text("Cyberbane-Settings-Preset", "Preset");
    this.Text("Cyberbane-Settings-MessageDelivery", "Where messages go");
    this.Text("Cyberbane-Settings-MessageAmount", "How much you hear");
    this.Text("Cyberbane-Settings-MessageSize", "Message size");
    this.Text("Cyberbane-Settings-MessageSize-Desc", "How big the message cards under your health bar, and Cyberbane's own subtitle line, are drawn. 100 is the usual size.");
    this.Text("Cyberbane-Settings-MessageAmount-Desc", "How often the street's chatter reaches you: word going round about you and lines overheard in passing. Less chatter spaces them out, Rarely spaces them out further. Warnings, demands, offers, your crew and answers to what you did always come through.");
    this.Text("Cyberbane-Settings-PhoneSound", "Message tone");
    this.Text("Cyberbane-Settings-MapMarkers", "Mark them on the map");
    this.Text("Cyberbane-Settings-MapMarkers-Desc", "Who carries a Cyberbane marker on your map and minimap: gold for a Rival, purple for an apex squad, white for everybody else (a crew, a bagman, somebody a favour is about). Everyone: all of them. Named only: Rivals, apex squads, and the people a favour or a bagman is about. Off leaves you to find them.");
    this.Text("Cyberbane-Settings-MapRemembers", "The map remembers");
    this.Text("Cyberbane-Settings-MapRemembers-Desc", "For a day after something big happens, a pin marks the spot: where a Rival fell, a gathering you crashed, a district that changed hands, one of your crew you lost. A gang's home and a Rival's stronghold stay pinned for as long as they last. Hover a pin for who and when. With TweakXL installed, every Cyberbane pin also gets its own CYBERBANE box in the map's custom filters. Off when Mark them on the map is off.");
    this.Text("Cyberbane-MapFilter", "Cyberbane");
    this.Text("Cyberbane-Settings-PhoneSound-Desc", "Plays the phone's own text message tone when a message arrives.");
    this.Text("Cyberbane-Settings-MessageDelivery-Desc", "Phone puts everyone who gets in touch into your phone as a contact. Cards draws them on the left instead and keeps Cyberbane out of the phone. Cards, crew asks by phone is Cards, except when one of your crew asks for a day off, their cut or a ripperdoc: that comes to your phone, to answer there. Notices is the old centre screen line. Off is silence, and changes nothing about the way the mod plays.");

    // ---- Settings: reputation -------------------------------------------
    this.Text("Cyberbane-Settings-RenownGain", "Renown gain");
    this.Text("Cyberbane-Settings-DreadGain", "Dread gain");
    this.Text("Cyberbane-Settings-Decay", "Decay rate");
    this.Text("Cyberbane-Settings-RumorSpread", "Rumor spread");
    this.Text("Cyberbane-Settings-StreetCredFloor", "Street Cred reputation floor");
    this.Text("Cyberbane-Settings-StreetCredCap", "Low Street Cred holds your name back");
    this.Text("Cyberbane-Settings-StreetCredCap-Desc", "Your Renown can't rise above what your Street Cred allows, and drops with it if another mod lowers it. Nothing you did is lost: your name comes back as your Street Cred does. Off by default.");

    // ---- Settings: civilians --------------------------------------------
    this.Text("Cyberbane-Settings-CivReactions", "Civilian reactions");
    this.Text("Cyberbane-Settings-CivIntensity", "Civilian intensity");
    this.Text("Cyberbane-Settings-MaxReactingCiv", "Max reacting civilians");
    this.Text("Cyberbane-Settings-PanicDriving", "Panic driving");

    // ---- Settings: gangs ------------------------------------------------
    this.Text("Cyberbane-Settings-GangReactions", "Gang reactions");
    this.Text("Cyberbane-Settings-HostileOnSight", "Hostile on sight");
    this.Text("Cyberbane-Settings-Warnings", "Warnings");
    this.Text("Cyberbane-Settings-FactionDisguises", "Faction-colour disguises");
    this.Text("Cyberbane-Settings-Tribute", "Tribute");
    this.Text("Cyberbane-Settings-TributeMult", "Tribute amount");
    this.Text("Cyberbane-Settings-HitSquads", "Hit squads");
    this.Text("Cyberbane-Settings-HitSquadFreq", "How eager gangs are");
    this.Text("Cyberbane-Settings-SpawnFloor", "Nearest an enemy appears (metres)");
    this.Text("Cyberbane-Settings-SpawnFloor-Desc", "Nobody sent against you appears closer than this; they walk in from further out. Higher keeps them further off, and a fight at a place you're already standing at starts a little later while they walk up. Your own crew still come closer.");
    this.Text("Cyberbane-Settings-EarlyGrace", "Before you're known");
    this.Text("Cyberbane-Settings-EarlyGrace-Desc", "Until your Street Cred reaches 20, around the time of the Heist, the street has barely heard of you. Your name grows more slowly, gangs and Rivals take longer to come for you, fewer people swear to get even, and no gang sends its best before Street Cred 15. It all eases off as your Street Cred climbs. Off, the street treats you as known from your first day.");
    this.Text("Cyberbane-Settings-ApexOn", "Apex squads");
    this.Text("Cyberbane-Settings-ApexOn-Desc", "Whether a gang that has earned it sends its best after you. Off, nobody ever sends an apex squad.");

    // ---- Settings: factions -------------------------------------
    this.Text("Cyberbane-Settings-FactionOn-TygerClaws", "Tyger Claws");
    this.Text("Cyberbane-Settings-FactionOn-Maelstrom", "Maelstrom");
    this.Text("Cyberbane-Settings-FactionOn-Valentinos", "Valentinos");
    this.Text("Cyberbane-Settings-FactionOn-SixthStreet", "6th Street");
    this.Text("Cyberbane-Settings-FactionOn-Animals", "Animals");
    this.Text("Cyberbane-Settings-FactionOn-VoodooBoys", "Voodoo Boys");
    this.Text("Cyberbane-Settings-FactionOn-Scavengers", "Scavengers");
    this.Text("Cyberbane-Settings-FactionOn-Mox", "The Mox");
    this.Text("Cyberbane-Settings-FactionOn-Wraiths", "Wraiths");
    this.Text("Cyberbane-Settings-FactionOn-Aldecaldos", "Aldecaldos");
    this.Text("Cyberbane-Settings-FactionOn-Barghest", "Barghest");
    this.Text("Cyberbane-Settings-FactionOn-Scrappers", "Scrappers (Dogtown, Phantom Liberty)");
    this.Text("Cyberbane-Settings-FactionOn-Arasaka", "Arasaka");
    this.Text("Cyberbane-Settings-FactionOn-Militech", "Militech");
    this.Text("Cyberbane-Settings-FactionOn-KangTao", "Kang Tao");
    this.Text("Cyberbane-Settings-FactionOn-NCPD", "NCPD and MaxTac");
    this.Text("Cyberbane-Settings-FactionOn-Desc", "On: Cyberbane keeps a book on them and they act on it. Off: Cyberbane leaves them alone entirely. They never turn on you on sight because of Cyberbane, send nobody after you, make no Rivals and never text you. What you do to them still counts towards your reputation. Hostility set by the game or by another mod, such as They Will Remember, is not Cyberbane's to switch off.");
    this.Text("Cyberbane-Settings-GangViewAll", "All gangs");
    this.Text("Cyberbane-Settings-GangViewAll-Desc", "How every gang treats you. Earned in play is whatever you have earned with them. Choose anything else and every gang acts that way, whatever you do. Vendetta: every one of their people knows your face and attacks on sight, and they send crews and apex squads after you. Hostile: they know who you are and send crews when you give them a reason. A mask or their colours still hides you. How eager gangs are still sets how soon they come. Neutral: they leave you be. Friendly and Allied: lower prices on their turf, and a warning when their enemies come for you. Set a gang below to give it its own. What you earn keeps counting and comes back with Earned in play. Applies to every save.");
    this.Text("Cyberbane-Settings-CorpView-Desc", "How this corporation treats you. Earned in play is whatever you have earned with them. Choose anything else and they act that way, whatever you do: on Neutral their people stop shooting on sight. The All gangs setting never applies to them. What you earn keeps counting and comes back with Earned in play. A fight the story itself starts with them is the game's, and stays.");
    this.Text("Cyberbane-Settings-GangView-Desc", "How this gang treats you. Same as All gangs follows the first setting on this page. Earned in play is whatever you have earned with them. Choose anything else and they act that way, whatever you do. What you earn keeps counting and comes back with Earned in play.");
    this.Text("Cyberbane-Settings-FactionOn-NCPD-Desc", "On: the police read your standing with them. Off: Cyberbane leaves the police alone entirely. Cyberbane never turns a cop on you on sight either way: the law has heat and stars for that. Wanted levels, and hostility set by another mod such as They Will Remember, are not Cyberbane's to switch off.");

    // ---- Settings: morale -----------------------------------------------
    this.Text("Cyberbane-Settings-Morale", "Combat morale");
    this.Text("Cyberbane-Settings-MoraleIntensity", "Morale intensity");
    this.Text("Cyberbane-Settings-MaxBreakFraction", "Most of a group that can run");

    // ---- Settings: police -----------------------------------------------

    // ---- Settings: economy ----------------------------------------------
    this.Text("Cyberbane-Settings-VendorPricing", "Vendor pricing");
    this.Text("Cyberbane-Settings-MaxDiscount", "Max discount (%)");
    this.Text("Cyberbane-Settings-GigBonus", "Gig reward bonus");
    this.Text("Cyberbane-Settings-GigBonusMult", "Gig bonus amount");

    // ---- Settings: rivals -----------------------------------------------
    this.Text("Cyberbane-Settings-Rivals", "Rivals");
    this.Text("Cyberbane-Settings-MaxRivals", "Max active Rivals");
    this.Text("Cyberbane-Settings-DeathsRemembered", "Night City remembers your deaths");
    this.Text("Cyberbane-Settings-RivalHideouts", "Tips on where Rivals are");
    this.Text("Cyberbane-Settings-RivalTeamUps", "Rivals team up");
    this.Text("Cyberbane-Settings-RivalSurprise", "Chance a Rival comes unannounced");
    this.Text("Cyberbane-Settings-RivalGrudgeHours", "Grudges take time (hours)");
    this.Text("Cyberbane-Settings-BrokersWait", "Brokers wait to be asked");
    this.Text("Cyberbane-Settings-RivalsWarnFirst", "Rivals warn you first");
    this.Text("Cyberbane-Settings-AtTheirMercy", "At their mercy");
    this.Text("Cyberbane-Settings-AtTheirMercy-Desc", "On: when people sent after you land the blow that would kill you, you go down instead and they decide. A gang that hates you most (a vendetta, or standing at its worst) finishes it. Most name a price: eddies, one of your cars, or staying out of the district for three days. A gang you have spared before, or one that likes you, only makes its point and leaves. Say nothing and they go through your pockets. What they take comes back when you beat that gang. Never with Fenix Rebirth installed or a Second Heart ready. Turning this off gives back every car they hold; do that before you uninstall.");
    this.Text("Cyberbane-Settings-GiveUpKey", "Give up (key)");
    this.Text("Cyberbane-Settings-GiveUpKey-Desc", "A key that gives you up to the gang fighting you. They hold their fire and name their price, unless they hate you too much to take it. Not set at first: pick a key nothing else uses. Only out in the game, never in a menu.");
    this.Text("Cyberbane-Settings-ShameNames", "What they call you");
    this.Text("Cyberbane-Settings-ShameNames-Desc", "Lose to a gang, give up to them, or keep running from their Rivals, and they give you a name. While they have one for you, they are less scared of you: their people break and back down less often. Beat that gang once and the name is gone. Crude: coarser names. Off: no names, no effect.");
    this.Text("Cyberbane-Settings-Value-ShameNames-Off", "Off");
    this.Text("Cyberbane-Settings-Value-ShameNames-Clean", "Clean");
    this.Text("Cyberbane-Settings-Value-ShameNames-Crude", "Crude");
    this.Text("Cyberbane-Settings-CrewHealthBars", "Crew health bars");
    this.Text("Cyberbane-Settings-CrewNicknames", "Crew nicknames");
    this.Text("Cyberbane-Settings-CrewNicknames-Desc", "Nicknames on your crew's names: the one the street gives them at Veteran, a Rival's own, or one you give them from Rename. Off takes every one of them away.");
    this.Text("Cyberbane-Settings-CrewHealthBars-Desc", "Your crew's health on the left of the screen while you fight beside them, or while one of them is hurt or down.");
    this.Text("Cyberbane-Settings-RivalTeamSize", "Rivals per team-up");
    this.Text("Cyberbane-Settings-PsychoBreaks", "Cyberpsychotic breaks");
    this.Text("Cyberbane-Settings-RivalFreq", "How eager Rivals are");

    // ---- Settings: interface --------------------------------------------
    this.Text("Cyberbane-Settings-Whispers", "Whispers");
    this.Text("Cyberbane-Settings-WhisperCooldown", "Whisper cooldown (s)");
    this.Text("Cyberbane-Settings-Toasts", "Show messages");
    this.Text("Cyberbane-Settings-CarsOnFoot", "Cars arrive on foot too");
    this.Text("Cyberbane-Settings-CarsPerArrival", "Cars per arrival");
    this.Text("Cyberbane-Settings-CarsPerArrival-Desc", "How many cars one crew or apex squad can arrive in. A group too big for one car comes in several, one after another, each picked to seat as many as it can; past this many, the rest walk in.");

    // ---- Settings: compatibility ----------------------------------------
    this.Text("Cyberbane-Settings-TwrCompat", "They Will Remember / Night City Remembers");
    this.Text("Cyberbane-Settings-VehicleArrivals", "Arrive by car");
    this.Text("Cyberbane-Settings-CarAmbushes", "Gangs lie in wait");
    this.Text("Cyberbane-Settings-CarAmbushes-Desc", "A gang sworn against you can park a car up the road and pull out as you drive past, more often where you're known to go; the Wraiths do it on Badlands roads whatever their grudge. On foot with a job tracked far away, a crew may wait for you near it instead, outside the job itself. A lookout you paid to keep watch warns you.");
    this.Text("Cyberbane-Settings-LootDrops", "Loot from the people sent after you");
    this.Text("Cyberbane-Settings-Bounties", "Rewards for kills");
    this.Text("Cyberbane-Settings-Scouts", "Scouts before crews");
    this.Text("Cyberbane-Settings-ShowCountdowns", "Show countdowns");
    this.Text("Cyberbane-Settings-HudLine", "Hunt line on the HUD");
    this.Text("Cyberbane-Settings-DistrictLine", "District line");
    this.Text("Cyberbane-Settings-DistrictLineSeconds", "District line, seconds");
    this.Text("Cyberbane-Settings-ApexStrength", "Apex strength");
    this.Text("Cyberbane-Settings-RivalStrength", "Rival strength");
    this.Text("Cyberbane-Settings-ApexTraits", "Apex traits");
    this.Text("Cyberbane-Settings-ApexBossBar", "Health bar in fights");
    this.Text("Cyberbane-Settings-RivalGameBossBar", "Use the game's boss bar");
    this.Text("Cyberbane-Settings-ApexArrivalSound", "Apex squad arrival horn");
    this.Text("Cyberbane-Settings-VendettaApexSquad", "Crews bring the apex squad");
    this.Text("Cyberbane-Settings-TurfWars", "Turf wars");
    this.Text("Cyberbane-Settings-TitlePerks", "Title effects");
    this.Text("Cyberbane-Settings-TitlePerks-Desc", "Whether the title you go by does anything. Off makes every title just a name.");
    this.Text("Cyberbane-Settings-TurfPatrols", "Turf patrols (experimental)");
    this.Text("Cyberbane-Settings-TurfPatrols-Desc", "Off by default. In a district that has changed hands, a few of the new owners walk a beat round their corner while you are around: mixed people, paid out of their war chest. If you are at war with them and they recognise you they attack; hurt one and they all turn on you. A beat walked without trouble tightens their hold on the street.");
    this.Text("Cyberbane-Settings-EnemyOfEnemy", "Enemy of my enemy");
    this.Text("Cyberbane-Settings-EnemyOfEnemy-Desc", "How much a gang warms to you when you kill its enemies, as a share of what the victims' gang loses. Zero means it never does. A gang you have hurt lately gives you nothing.");
    this.Text("Cyberbane-Settings-UnseenDread", "How frightening unseen work is");
    this.Text("Cyberbane-Settings-UnseenDread-Desc", "How much a killing nobody witnessed still adds to how frightening you are. Zero counts only what people saw.");
    this.Text("Cyberbane-Settings-BrutalConduct", "Melee kills cost Conduct");
    this.Text("Cyberbane-Settings-BrutalConduct-Desc", "Whether killing with a blade, bare hands or a takedown counts against your Conduct. Witnessed kills only.");
    this.Text("Cyberbane-Settings-HelplessConduct", "Shooting someone who gave up costs Conduct");
    this.Text("Cyberbane-Settings-HelplessConduct-Desc", "Whether killing somebody who gave up counts against your Conduct. Only your killing blow on somebody still out of the fight counts: never one who fought again or was already down, and never a burn, a poison or a shock you started before they gave up. Their gang and the street hear about it either way.");
    this.Text("Cyberbane-Settings-EncounterGap", "Minutes between encounters");
    this.Text("Cyberbane-Settings-MessageHold", "How long messages stay on screen");
    this.Text("Cyberbane-Settings-WordTravel", "Word travels (in-game minutes)");
    this.Text("Cyberbane-Settings-WordTravel-Desc", "How long news of what you did (a body, a dead Rival, a crew changing hands, a gang's answer to it) takes to get round where it happened, in in-game minutes. From further away it takes longer, a district at a time, and nothing reaches you in the middle of a fight. The same story is only told once while it gets around. 0 sends it as soon as the fight is over.");
    this.Text("Cyberbane-Settings-InboxGap", "Gap between messages (seconds)");
    this.Text("Cyberbane-Settings-InboxGap-Desc", "The least time between two pieces of news arriving. Anything waiting arrives later, in order. 0 lets them through as soon as they are due.");
    this.Text("Cyberbane-Settings-CyberpsychoRivals", "Spared cyberpsychos come back");
    this.Text("Cyberbane-Settings-VendettaSquads", "Vendetta hit squads");
    this.Text("Cyberbane-Settings-VendettaSquadSize", "Vendetta squad size");

    // ---- Settings: debug ------------------------------------------------
    this.Text("Cyberbane-Settings-LogLevel", "Log level");
    this.Text("Cyberbane-Settings-FreezeReputation", "Freeze reputation");
    this.Text("Cyberbane-Settings-ResetAll", "Reset all Cyberbane data");
    this.Text("Cyberbane-Settings-SeparateSave", "This save is another character");
    this.Text("Cyberbane-Settings-HudScale", "Interface size");

    // ---- Settings: what each dropdown can be set to ----------------------------------------------------
    this.Text("Cyberbane-Settings-Value-Preset-Subtle", "Subtle");
    this.Text("Cyberbane-Settings-Value-Preset-Default", "Default");
    this.Text("Cyberbane-Settings-Value-Preset-Dramatic", "Dramatic");
    this.Text("Cyberbane-Settings-Value-Preset-Custom", "Custom");
    this.Text("Cyberbane-Settings-Value-Preset-BloodFeud", "Blood feud");
    this.Text("Cyberbane-Settings-Value-Preset-TurfWar", "Turf war");
    this.Text("Cyberbane-Settings-Value-Preset-QuietLife", "Quiet life");
    this.Text("Cyberbane-Settings-Value-MessageDelivery-Phone", "Phone");
    this.Text("Cyberbane-Settings-Value-MessageDelivery-Cards", "Cards");
    this.Text("Cyberbane-Settings-Value-MessageDelivery-Notices", "Notices");
    this.Text("Cyberbane-Settings-Value-MessageDelivery-Off", "Off");
    this.Text("Cyberbane-Settings-Value-MessageDelivery-CardsCrewPhone", "Cards, crew asks by phone");
    this.Text("Cyberbane-Settings-SecondRunsWars", "Your second runs the wars");
    this.Text("Cyberbane-Settings-SecondRunsWars-Desc", "When you give no order for a few hours in one of your crew's wars, your second-in-command sends one: their corners if the crew is strong enough, a scout, or a hold. Off, the crew waits for you.");
    this.Text("Cyberbane-Settings-SkipTimeKey", "Skip time (key)");
    this.Text("Cyberbane-Settings-SkipTimeKey-Desc", "When something you came for happens at a set hour (a Rival home after dark, a street event, a fight in your crew's war), Cyberbane tells you when and offers to skip straight to it. This key does the skip; the button on the Hub's first page does the same. Not set at first: pick a key nothing else uses. It works only where the game itself lets you skip time.");
    this.Text("Cyberbane-Settings-Value-MessageAmount-Everything", "Everything");
    this.Text("Cyberbane-Settings-Value-MessageAmount-LessChatter", "Less chatter");
    this.Text("Cyberbane-Settings-Value-MessageAmount-Rarely", "Rarely");
    this.Text("Cyberbane-Settings-Value-HudLine-Everything", "Everything");
    this.Text("Cyberbane-Settings-Value-HudLine-HuntsOnly", "Hunts only");
    this.Text("Cyberbane-Settings-Value-HudLine-Off", "Off");
    this.Text("Cyberbane-Settings-Value-MarkerScope-Off", "Off");
    this.Text("Cyberbane-Settings-Value-MarkerScope-NamedOnly", "Named only");
    this.Text("Cyberbane-Settings-Value-MarkerScope-Everyone", "Everyone");
    this.Text("Cyberbane-Settings-Value-HomeGround-Open", "Open");
    this.Text("Cyberbane-Settings-Value-HomeGround-Quiet", "Quiet");
    this.Text("Cyberbane-Settings-Value-HomeGround-QuietButVendetta", "Quiet except a vendetta");
    this.Text("Cyberbane-Settings-Value-CrewOnJobs-Never", "Never");
    this.Text("Cyberbane-Settings-Value-CrewOnJobs-GigsAndSideJobs", "Gigs and side jobs");
    this.Text("Cyberbane-Settings-Value-CrewOnJobs-EverywhereButStory", "Everywhere but the story");
    this.Text("Cyberbane-Settings-Value-DistrictLine-Always", "Always");
    this.Text("Cyberbane-Settings-Value-DistrictLine-Briefly", "Briefly");
    this.Text("Cyberbane-Settings-Value-DistrictLine-Off", "Off");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Earned", "Earned in play");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Allied", "Allied");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Friendly", "Friendly");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Neutral", "Neutral");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Hostile", "Hostile");
    this.Text("Cyberbane-Settings-Value-GangViewAll-Vendetta", "Vendetta");
    this.Text("Cyberbane-Settings-Value-GangView-AllGangs", "Same as All gangs");
    this.Text("Cyberbane-Settings-Value-GangView-Earned", "Earned in play");
    this.Text("Cyberbane-Settings-Value-GangView-Allied", "Allied");
    this.Text("Cyberbane-Settings-Value-GangView-Friendly", "Friendly");
    this.Text("Cyberbane-Settings-Value-GangView-Neutral", "Neutral");
    this.Text("Cyberbane-Settings-Value-GangView-Hostile", "Hostile");
    this.Text("Cyberbane-Settings-Value-GangView-Vendetta", "Vendetta");
    this.Text("Cyberbane-Settings-Value-TwrCompat-Auto", "Auto");
    this.Text("Cyberbane-Settings-Value-TwrCompat-On", "On");
    this.Text("Cyberbane-Settings-Value-TwrCompat-Off", "Off");
    this.Text("Cyberbane-Settings-Value-LogLevel-Off", "Off");
    this.Text("Cyberbane-Settings-Value-LogLevel-Info", "Info");
    this.Text("Cyberbane-Settings-Value-LogLevel-Verbose", "Verbose");
  }

  // ---- Home ground, a night at home, and slipping a gang's countdown. --------------------------------------
  protected func DefineHomeGround() -> Void {
    // A note when Cyberbane first learns one of V's homes. Notes start lower case: the game puts "Cyberbane: " in front.
    this.Text("Cyberbane-Home-Learned", "this building counts as your home ground now. While you are in it, Cyberbane's people leave you be (Home ground, under How often they come).");
    this.Text("Cyberbane-Home-Marked", "this place is home now: nobody Cyberbane sends comes into it.");
    this.Text("Cyberbane-Home-AlreadyHome", "this place is already one of your homes.");
    this.Text("Cyberbane-Home-BookFull", "you have as many homes as Cyberbane can keep. Forget one first.");
    this.Text("Cyberbane-Home-Forgotten", "this place is not one of your homes any more.");
    this.Text("Cyberbane-Home-NotAHome", "this is not one of your homes.");
    // After a night in V's own bed. {0} is a number of in-game hours.
    this.Text("Cyberbane-Home-Rested", "a night in your own bed. Nobody new comes looking for you for the next {0} hours.");
    // Why nobody is on their way, on the Hub ("waiting:...").
    this.Text("Cyberbane-Held-HomeGround", "you are on home ground");
    // {0} is how much longer, in real time ("40m", "2h").
    this.Text("Cyberbane-Held-SleepPeace", "you slept at home: quiet for about {0} more");
    // On the Standing page, a lane lined up but waiting out everybody's rest after another fight. {0} the lane ("A gang crew"),
  // {1} who, {2} how long.
  this.Text("Cyberbane-Hud-WaitingOutTheBreather", "{0}   {1}  waiting out the breather, {2}");
  // When a gang sends people, once a day at most. {0} is the district V is in.
    this.Text("Cyberbane-Slip-Hint", "they only know roughly where you are. Change how you look, put a mask on or get out of {0} before they get here, and they may lose you.");
    this.Text("Cyberbane-Slip-HintNoDistrict", "they only know roughly where you are. Change how you look, put a mask on or get somewhere else before they get here, and they may lose you.");
    // They lost V before they set off. {0} is the gang.
    this.Text("Cyberbane-Slip-Lost", "{0} went where you were. You weren't. They'll be a while picking up your trail again.");
    // On the Standing page, under Visible chrome, about what V is wearing. Each starts with a space: it follows another line.
    this.Text("Cyberbane-Standing-Masked", " Masked: gangs take longer to find you, and a crew on its way can lose you.");
    // {0} is the gang.
    this.Text("Cyberbane-Standing-Colours", " In {0} gear: their people are slower to pick you out.");
  }

  // ---- CyberbaneAPI ----------------------------------------------------------------------------------------
  protected func DefineCyberbaneAPI() -> Void {
    // {0} a name
    this.Text("Cyberbane-CyberbaneAPI-PutYouDownTheyWillBe", "{0} put you down. They will be looking for you.");
    // {0} a name
    this.Text("Cyberbane-CyberbaneAPI-PutYouDownAgainTheyAre", "{0} put you down again. They are getting better at it.");
  }

  // ---- SmasherEncounters -----------------------------------------------------------------------------------
  protected func DefineSmasherEncounters() -> Void {
    this.Text("Cyberbane-SmasherEncounters-AdamSmasherIsAfterYou", "Adam Smasher is after you");
  }

  // ---- CyberbaneRuntime ------------------------------------------------------------------------------------
  protected func DefineCyberbaneRuntime() -> Void {
    this.Text("Cyberbane-CyberbaneRuntime-ItHasNotBeenAskedYet", "it has not been asked yet this session");
  }

  // ---- CyberbaneSystem -------------------------------------------------------------------------------------
  protected func DefineCyberbaneSystem() -> Void {
    this.Text("Cyberbane-CyberbaneSystem-ReputationWipedNightCityHasNever", "reputation wiped. Night City has never heard of you.");
    this.Text("Cyberbane-CyberbaneSystem-ThisSaveHasItsOwnRecords", "this save has its own records now. Nothing another character did follows you here.");
    // {0} dropped
    this.Text("Cyberbane-CyberbaneSystem-ThisSaveHasItsOwnRecords-2", "this save has its own records now. {0} Rival(s) from another character's deaths are gone.");
    // {0} removed
    this.Text("Cyberbane-CyberbaneSystem-ClearedRivals", "cleared {0} rivals.");
    // {0} the name forgotten
    this.Text("Cyberbane-CyberbaneSystem-Forgot", "forgot {0}.");
    // {0} forgot
    this.Text("Cyberbane-CyberbaneSystem-ForgotRivals", "forgot {0} rivals.");
  }

  // ---- SafeAreas -------------------------------------------------------------------------------------------
  protected func DefineSafeAreas() -> Void {
    this.Text("Cyberbane-SafeAreas-WorldStillLoading", "world still loading");
    this.Text("Cyberbane-SafeAreas-YouCannotDrawHere", "you cannot draw here");
    this.Text("Cyberbane-SafeAreas-YouAreOnAJob", "you are on a job");
    this.Text("Cyberbane-SafeAreas-AJobIsRightHere", "there's a job going on right here");
    this.Text("Cyberbane-SafeAreas-ProtectedArea", "protected area");
    this.Text("Cyberbane-SafeAreas-SafeArea", "safe area");
    this.Text("Cyberbane-SafeAreas-NoGroundToStandOn", "no ground to stand on");
    this.Text("Cyberbane-SafeAreas-TheGameRefusedTheSpawn", "the game refused the spawn");
    this.Text("Cyberbane-SafeAreas-NoGangMemberOnFile", "no gang member on file");
    this.Text("Cyberbane-SafeAreas-NowhereOutOfYourSight", "nowhere out of your sight");
    this.Text("Cyberbane-SafeAreas-OnlyRightBesideYou", "nowhere but right beside you");
    this.Text("Cyberbane-SafeAreas-YouAreTalking", "you are in a conversation");
    this.Text("Cyberbane-SafeAreas-NoWayToYou", "no way through to you");
    this.Text("Cyberbane-SafeAreas-YouAreInsideSomebodyElseS", "you are inside somebody else's turf");
    this.Text("Cyberbane-SafeAreas-TheStoryHasTheStage", "the story has the stage");
    this.Text("Cyberbane-SafeAreas-YouAreSomewhereSafe", "you are somewhere safe");
    this.Text("Cyberbane-SafeAreas-YouAreTalkingToSomeone", "you are talking to someone");
    this.Text("Cyberbane-SafeAreas-YouHaveAMomentToYourself", "you have a moment to yourself");
    this.Text("Cyberbane-SafeAreas-YouAreInSomebodySFight", "you are in a fight you took a side in");
    this.Text("Cyberbane-SafeAreas-YouAreInAScene", "you are in a scene");
    this.Text("Cyberbane-SafeAreas-YouAreOnSomebodyElseS", "you are on somebody else's turf");
    this.Text("Cyberbane-SafeAreas-TheNCPDAreAfterYou", "the NCPD are after you");
    this.Text("Cyberbane-SafeAreas-RestrictedArea", "restricted area");
    this.Text("Cyberbane-SafeAreas-DangerousArea", "dangerous area");
    this.Text("Cyberbane-SafeAreas-OpenCity", "open city");
  }

  // ---- StealthState ----------------------------------------------------------------------------------------
  protected func DefineStealthState() -> Void {
    // {0} what is holding things back
    this.Text("Cyberbane-StealthState-HoldingOffNobodyWalksInOn", "Holding off: {0}. Nobody walks in on the story.");
    this.Text("Cyberbane-StealthState-SomebodyElseSTerritory", "somebody else's territory");
    // {0} zone
    this.Text("Cyberbane-StealthState-HoldingOffTheGameCallsThis", "Holding off: the game calls this a {0}. Nobody walks in on you there.");
    this.Text("Cyberbane-StealthState-HoldingOffWhileYouAreWorking", "Holding off while you are working quietly. They will not walk in on a stealth job.");
    this.Text("Cyberbane-StealthState-HoldingOffQuietJob", "holding off, quiet job");
    this.Text("Cyberbane-StealthState-WaitingTheirTurn", "waiting their turn");
    this.Text("Cyberbane-StealthState-HoldingOffYouAreBusy", "holding off, you are busy");
    this.Text("Cyberbane-StealthState-CannotReachYouHere", "cannot reach you here");
    this.Text("Cyberbane-StealthState-HoldingWorldIsLoading", "holding, world is loading");
    this.Text("Cyberbane-StealthState-HoldingOffStory", "holding off, story");
  }

  // ---- StoryHold -------------------------------------------------------------------------------------------
  protected func DefineStoryHold() -> Void {
    this.Text("Cyberbane-StoryHold-ASceneIsPlaying", "a scene is playing");
    this.Text("Cyberbane-StoryHold-TheStoryIsDirectingWhatYou", "the story is directing what you can do");
    this.Text("Cyberbane-StoryHold-SomebodyFromTheStoryIsWith", "somebody from the story is with you");
    this.Text("Cyberbane-StoryHold-YouAreNotYourselfRightNow", "you are not yourself right now");
    this.Text("Cyberbane-StoryHold-WhoeverWasAfterYouLostYou", "Whoever was after you lost you on the ride. They're still looking where you were.");
  }

  // ---- WorldState ------------------------------------------------------------------------------------------
  protected func DefineWorldState() -> Void {
    this.Text("Cyberbane-WorldState-TheWorldIsStillLoading", "The world is still loading.");
    this.Text("Cyberbane-WorldState-YouReDown", "You're down.");
    this.Text("Cyberbane-WorldState-TheGameIsPaused", "The game is paused.");
    this.Text("Cyberbane-WorldState-YouReInPhotoMode", "You're in photo mode.");
    this.Text("Cyberbane-WorldState-AMenuIsOpen", "A menu is open.");
    this.Text("Cyberbane-WorldState-YouReBusyWithSomethingSitting", "You're busy with something (sitting, a grab, a machine).");
    this.Text("Cyberbane-WorldState-YouReInTheMiddleOf", "You're in the middle of a scene.");
    this.Text("Cyberbane-WorldState-YouReInALift", "You're in a lift.");
  }

  // ---- Districts -------------------------------------------------------------------------------------------
  protected func DefineDistricts() -> Void {
    this.Text("Cyberbane-Districts-WatsonTalksFastAndForgetsFast", "Watson talks fast and forgets fast.");
    this.Text("Cyberbane-Districts-WestbrookScaresEasilyAndKeepsIt", "Westbrook scares easily and keeps it to itself.");
    this.Text("Cyberbane-Districts-CityCenterSeesNothingAndSays", "City Center sees nothing and says less.");
    this.Text("Cyberbane-Districts-HeywoodRemembersEveryNameAndTells", "Heywood remembers every name, and tells the Valentinos.");
    this.Text("Cyberbane-Districts-SantoDomingoHasSeenWorseAnd", "Santo Domingo has seen worse, and looks after its own.");
    this.Text("Cyberbane-Districts-PacificaHasSeenEverything", "Pacifica has seen everything.");
    this.Text("Cyberbane-Districts-DogtownIsAWarZoneAnd", "Dogtown is a war zone, and Barghest hears everything.");
    this.Text("Cyberbane-Districts-OutInTheBadlandsWordTravels", "Out in the Badlands word travels slowly and is never lost.");
  }

  // ---- GangCodes -------------------------------------------------------------------------------------------
  protected func DefineGangCodes() -> Void {
    // {0} respect
    this.Text("Cyberbane-GangCodes-TheirCodeTheyRespect", "Their code: they respect {0}.");
    // {0} what the gang never forgives
    this.Text("Cyberbane-GangCodes-NeverForgive", "Never forgive {0}. ");
    // {0} how the gang fights
    this.Text("Cyberbane-GangCodes-Fight", "Fight {0}. ");
    // {0} what makes peace with the gang. A gang whose grudge keeps to some districts, on its Hub page once V has killed one of
    // theirs (the Wraiths).
    this.Text("Cyberbane-Whereabouts-OutPast", "out past {0}");
    // V's line when an add-on's priced answer costs more than V has (CyberbaneAPI.AskPriced). Why nobody of Cyberbane's
    // is coming: a Much Better Contracts contract is running and V is fighting.
    this.Text("Cyberbane-Compat-AContractSFight", "a contract's fight is on");
    this.Text("Cyberbane-Api-CannotPay", "Don't have that on me.");
    this.Text("Cyberbane-Faction-NounGang", "gang");
    this.Text("Cyberbane-Faction-NounClan", "clan");
    this.Text("Cyberbane-Faction-NounRaffen", "raffen");
    this.Text("Cyberbane-Faction-NounCorporation", "corporation");
    this.Text("Cyberbane-Faction-NounLaw", "law");
    this.Text("Cyberbane-Faction-NounArmy", "army");
    this.Text("Cyberbane-Faction-CardClan", "Clan");
    this.Text("Cyberbane-Faction-CardRaffen", "Raffen");
    this.Text("Cyberbane-GangCodes-OnlyTheDesert", "They only come for you out in the desert, or where the city meets it.");
    // {0} what makes peace with the gang (one of the short lines below)
    this.Text("Cyberbane-GangCodes-Peace", "Peace: {0}.");
    this.Text("Cyberbane-GangCodes-HonourFamilyAndAFairFight", "honour, family and a fair fight, and mercy most of all");
    this.Text("Cyberbane-GangCodes-BusinessAndFace", "business and face");
    this.Text("Cyberbane-GangCodes-ChromeTheMoreOnShowThe", "chrome, the more on show the better");
    this.Text("Cyberbane-GangCodes-TheNeighbourhoodAndItsPeople", "the neighbourhood and its people");
    this.Text("Cyberbane-GangCodes-StrengthFistsOverGuns", "strength: fists over guns");
    this.Text("Cyberbane-GangCodes-Information", "information");
    this.Text("Cyberbane-GangCodes-LookingAfterTheirOwn", "looking after their own");
    this.Text("Cyberbane-GangCodes-NothingAndNobodyMissesThem", "nothing, and nobody misses them");
    this.Text("Cyberbane-GangCodes-TheRoad", "the road");
    this.Text("Cyberbane-GangCodes-FamilyAFavourRepaidAHarm", "family: a favour repaid, a harm remembered");
    this.Text("Cyberbane-GangCodes-Discipline", "discipline");
    this.Text("Cyberbane-GangCodes-AGoodHaulAndAChance", "a good haul, and a chance to walk away");
    this.Text("Cyberbane-GangCodes-AShotSurrenderDouble", "a shot surrender (double)");
    this.Text("Cyberbane-GangCodes-AnInsult", "an insult");
    this.Text("Cyberbane-GangCodes-HiddenChrome", "hidden chrome");
    this.Text("Cyberbane-GangCodes-HurtingSantoDomingoSPeople", "hurting Santo Domingo's people");
    this.Text("Cyberbane-GangCodes-ACowardWithAGun", "a coward with a gun");
    this.Text("Cyberbane-GangCodes-AnyoneTheyCanTTrace", "anyone they can't trace");
    this.Text("Cyberbane-GangCodes-HurtingJigJigStreetSPeople", "hurting Jig-Jig Street's people");
    this.Text("Cyberbane-GangCodes-MuchTheyRunAndNeverCome", "much: they run, and never come back as Rivals");
    this.Text("Cyberbane-GangCodes-AnyoneOnTheirRoad", "anyone on their road");
    this.Text("Cyberbane-GangCodes-HarmToFamilyTwiceAsLong", "harm to family, twice as long");
    this.Text("Cyberbane-GangCodes-AnythingButOnlyInDogtown", "anything, but only in Dogtown");
    this.Text("Cyberbane-GangCodes-AShotSurrenderButOnlyIn", "a shot surrender, but only in Dogtown");
    this.Text("Cyberbane-GangCodes-TogetherAndKinTakeAFallen", "together, and kin take a fallen Rival's place");
    this.Text("Cyberbane-GangCodes-FastAndTheyDRatherPay", "fast, and they'd rather pay than lose");
    this.Text("Cyberbane-GangCodes-ForYourChrome", "for your chrome");
    this.Text("Cyberbane-GangCodes-LikeSoldiers", "like soldiers");
    this.Text("Cyberbane-GangCodes-JuicedAndBarelyAfraid", "juiced, and barely afraid");
    this.Text("Cyberbane-GangCodes-ThroughTheNetFewInPerson", "through the Net, few in person");
    this.Text("Cyberbane-GangCodes-InSmallCrewsNeverTheirBest", "in small crews, never their best");
    this.Text("Cyberbane-GangCodes-WhenYouReHurtTheyBreak", "when you're hurt; they break when you're not");
    this.Text("Cyberbane-GangCodes-OnTheRoad", "on the road");
    this.Text("Cyberbane-GangCodes-AsOneFamily", "as one family");
    this.Text("Cyberbane-GangCodes-InNumbersNeverBreakingOrSurrendering", "in numbers, never breaking or surrendering");
    this.Text("Cyberbane-GangCodes-InTheRuinsTheyKnowAnd", "in the ruins they know, and break when it turns");
    this.Text("Cyberbane-GangCodes-SpareTheirsItCountsMoreThan", "spare theirs, it counts more than eddies");
    this.Text("Cyberbane-GangCodes-PayTheyReCheapest", "pay, they're cheapest");
    this.Text("Cyberbane-GangCodes-Pay", "pay");
    this.Text("Cyberbane-GangCodes-PayAndLeaveTheirNeighbourhoodAlone", "pay, and leave their neighbourhood alone");
    this.Text("Cyberbane-GangCodes-LeaveTheirPeopleAloneSpareThe", "leave their people alone, spare the ones who give up");
    this.Text("Cyberbane-GangCodes-CheapAndNobodyElseMinds", "cheap, and nobody else minds");
    this.Text("Cyberbane-GangCodes-PayAndStayOffTheirRoad", "pay, and stay off their road");
    this.Text("Cyberbane-GangCodes-SpareTheFamily", "spare the family");
    this.Text("Cyberbane-GangCodes-PayALotOrStayOut", "pay a lot, or stay out of Dogtown");
    this.Text("Cyberbane-GangCodes-CheapAndSpareTheOnesWho", "cheap, and spare the ones who give up");
  }

  // ---- Titles ----------------------------------------------------------------------------------------------
  protected func DefineTitles() -> Void {
    this.Text("Cyberbane-Titles-Cyberbane", "Cyberbane");
    this.Text("Cyberbane-Titles-LivingLegend", "Living Legend");
    this.Text("Cyberbane-Titles-AFactionSNightmare", "A Faction's Nightmare");
    this.Text("Cyberbane-Titles-FriendOfAFaction", "Friend of a Faction");
    this.Text("Cyberbane-Titles-ButcherOfTheDistrict", "Butcher of the District");
    this.Text("Cyberbane-Titles-GhostOfTheDistrict", "Ghost of the District");
    this.Text("Cyberbane-Titles-RivalBreaker", "Rival-Breaker");
    this.Text("Cyberbane-Titles-TheDistrictSProblem", "The District's Problem");
    this.Text("Cyberbane-Titles-ChromeSaint", "Chrome Saint");
    this.Text("Cyberbane-Titles-GlitchInTheSystem", "Glitch in the System");
    this.Text("Cyberbane-Titles-FistOfNightCity", "Fist of Night City");
    this.Text("Cyberbane-Titles-PsychoWhisperer", "Psycho Whisperer");
    this.Text("Cyberbane-Titles-PsychoHunter", "Psycho Hunter");
    this.Text("Cyberbane-Titles-Untouchable", "Untouchable");
    this.Text("Cyberbane-Titles-RedTide", "Red Tide");
    this.Text("Cyberbane-Titles-MaxTacSProblem", "MaxTac's Problem");
    this.Text("Cyberbane-Titles-TheMerciful", "The Merciful");
    this.Text("Cyberbane-Titles-KonpekiGhost", "Konpeki Ghost");
    this.Text("Cyberbane-Titles-FearedLandlord", "Feared Landlord");
    this.Text("Cyberbane-Titles-TheMercFromTheDistrict", "The Merc from the District");
    this.Text("Cyberbane-Titles-NumberOne", "Number One");
    this.Text("Cyberbane-Titles-Warlord", "Warlord");
    this.Text("Cyberbane-Titles-OpenSeasonSurvivor", "Open Season Survivor");
    this.Text("Cyberbane-Titles-PartyCrasher", "Party Crasher");
    this.Text("Cyberbane-Titles-TrophyHunter", "Trophy Hunter");
    this.Text("Cyberbane-Titles-Made", "Made");
    this.Text("Cyberbane-Titles-RewardsForKillsPay25More", "Rewards for kills pay 25% more, and people read you as 10% more frightening.");
    this.Text("Cyberbane-Titles-PerkWarlord", "Your crew counts for 10% more in a gang war, and your kills hurt a gang's hold on its streets 10% more.");
    this.Text("Cyberbane-Titles-PerkSeasonSurvivor", "Hunters give up on you 15% sooner, and enemies are 10% more likely to break.");
    this.Text("Cyberbane-Titles-PerkPartyCrasher", "Your kills hurt a gang's hold on its streets 15% more, and crews leave 10% more loot.");
    this.Text("Cyberbane-Titles-PerkTrophyHunter", "Bounties on Rivals pay 25% more, and your name grows 10% faster.");
    this.Text("Cyberbane-Titles-PerkMade", "People read you as 10% more frightening, and paying a gang off costs 15% less.");
    this.Text("Cyberbane-Titles-EnemiesAre25MoreLikelyTo", "Enemies are 25% more likely to break and people read you as 15% more frightening. Rewards for kills pay 25% more. Crews send one extra.");
    this.Text("Cyberbane-Titles-YouEarnAnExtra10On", "You earn an extra 10% on every job and vendors charge 5% less. 10% more people recognise you.");
    this.Text("Cyberbane-Titles-EnemiesAre20MoreLikelyTo", "Enemies are 20% more likely to break. Paying a gang off costs 25% more.");
    this.Text("Cyberbane-Titles-PayingAGangOffCosts30", "Paying a gang off costs 30% less, and each kill costs you 25% less standing with that gang.");
    this.Text("Cyberbane-Titles-PerkRivalBreaker", "Bounties on Rivals pay 50% more, and enemies are 10% more likely to break.");
    this.Text("Cyberbane-Titles-PerkMaxTacProblem", "Bounties on apex squads pay 50% more, and crews, Rivals and apex squads leave 15% more loot.");
    this.Text("Cyberbane-Titles-YourKillsHurtAGangS", "Your kills hurt a gang's hold on its streets 30% more. Each kill costs you 25% more standing.");
    this.Text("Cyberbane-Titles-HuntersFindYou20LessEasily", "Hunters find you 20% less easily, and 10% fewer people recognise you.");
    this.Text("Cyberbane-Titles-VendorsCharge6LessToKeep", "Vendors charge 6% less to keep you happy. 5% more people recognise you.");
    this.Text("Cyberbane-Titles-PeopleReadYouAs15More", "People read you as 15% more frightening, and enemies are 10% more likely to break.");
    this.Text("Cyberbane-Titles-HuntersGiveUpOnYou25", "Hunters give up on you 25% sooner.");
    this.Text("Cyberbane-Titles-EnemiesAre15MoreLikelyTo-2", "Enemies are 15% more likely to break, and kills earn you 10% more Renown.");
    this.Text("Cyberbane-Titles-SparingPeopleEarns50MoreGoodwill", "Sparing people earns 50% more goodwill with their gang.");
    this.Text("Cyberbane-Titles-RewardsForKillsPay20More", "Rewards for kills pay 20% more.");
    this.Text("Cyberbane-Titles-HuntersFindYou15LessEasily", "Hunters find you 15% less easily and give up on you 15% sooner.");
    this.Text("Cyberbane-Titles-EnemiesAre20MoreLikelyTo-2", "Enemies are 20% more likely to break. 10% more people recognise you.");
    this.Text("Cyberbane-Titles-SparingPeopleEarnsTwiceTheGoodwill", "Sparing people earns twice the goodwill and paying a gang off costs 20% less. People find you 25% less frightening.");
    this.Text("Cyberbane-Titles-HuntersFindYou25LessEasily", "Hunters find you 25% less easily and 15% fewer people recognise you. Kills earn you 10% less Renown.");
    this.Text("Cyberbane-Titles-TributePays50More", "Tribute pays 50% more.");
    this.Text("Cyberbane-Titles-YouEarnAnExtra5On", "You earn an extra 5% on every job and vendors charge 2% less.");
  }

  // ---- Traits ----------------------------------------------------------------------------------------------
  protected func DefineTraits() -> Void {
    this.Text("Cyberbane-Traits-Tough", "Tough");
    this.Text("Cyberbane-Traits-Armored", "Armored");
    this.Text("Cyberbane-Traits-Deadeye", "Deadeye");
    this.Text("Cyberbane-Traits-Quick", "Quick");
    this.Text("Cyberbane-Traits-PackLeader", "Pack Leader");
    this.Text("Cyberbane-Traits-GrudgeBearer", "Grudge-Bearer");
    this.Text("Cyberbane-Traits-HardToScare", "Hard to Scare");
    this.Text("Cyberbane-Traits-ChromedOut", "Chromed-Out");
    this.Text("Cyberbane-Traits-Scarred", "Scarred");
    this.Text("Cyberbane-Traits-Confident", "Confident");
    this.Text("Cyberbane-Traits-Humiliated", "Humiliated");
    this.Text("Cyberbane-Traits-Shaken", "Shaken");
    this.Text("Cyberbane-Traits-OldWound", "Old Wound");
    this.Text("Cyberbane-Traits-Reckless", "Reckless");
    this.Text("Cyberbane-Traits-Cyberpsycho", "Cyberpsycho");
  }

  // ---- GigBonus --------------------------------------------------------------------------------------------
  protected func DefineGigBonus() -> Void {
    // {0} bonus
    this.Text("Cyberbane-GigBonus-ThrewAnExtraEbOnThat", "Threw an extra {0} eddies on that one. Your name is worth something now.");
    // {0} eddies
    this.Text("Cyberbane-GigBonus-Extra2", "There's an extra {0} eddies in there. Clients pay more when your name's on the job.");
    this.Text("Cyberbane-GigBonus-Extra3", "{0} eddies on top, for the reputation. Don't let it go to your head.");
    this.Text("Cyberbane-GigBonus-Extra4", "Client was happy. Happy enough to add {0} eddies. Word gets around, and so does money.");
  }

  // ---- Peace -----------------------------------------------------------------------------------------------
  protected func DefinePeace() -> Void {
    this.Text("Cyberbane-Peace-NightCityRemembers", "Night City Remembers");
    this.Text("Cyberbane-Peace-TheyWillRemember", "They Will Remember");
    this.Text("Cyberbane-Peace-NCR", "NCR");
    this.Text("Cyberbane-Peace-TWR", "TWR");
    this.Text("Cyberbane-Peace-ItsAttitudeClassIsNotIn", "its attitude class is not in this build");
    this.Text("Cyberbane-Peace-Nothing", "nothing");
    // {0} an extra piece with its own spacing, often empty, {1} technical, for the log, {2} technical, for the log, {3} technical, for the log
    this.Text("Cyberbane-Peace-TakesAndAnswers", "{0}{1} takes {2} and answers {3}");
    // {0} seen
    this.Text("Cyberbane-Peace-ItsFunctionsAreNotTheShape", "its functions are not the shape Cyberbane asks, one gang's number in and yes or no out ({0})");
    this.Text("Cyberbane-Peace-ItHasNoneOfTheFunctions", "it has none of the functions Cyberbane knows to ask (IsFactionHostileByIndex)");
    this.Text("Cyberbane-Peace-ItsAttitudeSystemIsNotRunning", "its attitude system is not running");
    this.Text("Cyberbane-Peace-ItWouldNotTakeTheQuestion", "it would not take the question");
    // {0} cost
    this.Text("Cyberbane-Peace-ThereSHardlyAnyOfUs", "There's hardly any of us left. {0} eddies to bury our dead, and it's over.");
    // {0} cost
    this.Text("Cyberbane-Peace-YouMadeYourPointEbAnd", "You made your point. {0} eddies and nobody of ours comes near you again.");
    // {0} cost
    this.Text("Cyberbane-Peace-WeReDoneFightingYouEb", "We're done fighting you. {0} eddies and we let it go.");
    // {0} cost
    this.Text("Cyberbane-Peace-OrPayEbAndItStops", "Or pay {0} eddies and it stops.");
    // {0} cost
    this.Text("Cyberbane-Peace-EbAndWeCallItOff", "{0} eddies and we call it off. Your choice.");
    // {0} cost
    this.Text("Cyberbane-Peace-UnlessEbReachesUsFirst", "Unless {0} eddies reaches us first.");
    // {0} cost
    this.Text("Cyberbane-Peace-YouAreStillWalkingAroundEb", "You're still walking around. {0} eddies and we let you keep doing it.");
    // {0} cost
    this.Text("Cyberbane-Peace-OurPriceHasNotChangedEb", "Our price hasn't changed. {0} eddies and we call every one of ours off you.");
    // {0} cost
    this.Text("Cyberbane-Peace-EbThatIsWhatItCosts", "{0} eddies. That's what it costs to stop being our problem.");
    // {0} cost
    this.Text("Cyberbane-Peace-WeHaveNotForgottenYouEb", "We haven't forgotten you. {0} eddies and we will.");
    // {0} cost
    this.Text("Cyberbane-Peace-EbSettlesWhatIsBetweenUs", "{0} eddies settles what's between us. Think it over.");
    // {0} cost
    this.Text("Cyberbane-Peace-YouCanKeepLookingOverYour", "You can keep looking over your shoulder, or you can pay {0} eddies.");
    // {0} cost
    this.Text("Cyberbane-Peace-EbAndWeForgetAboutYou", "{0} eddies and we forget about you. Come back when you have it.");
    this.Text("Cyberbane-Peace-Vendetta", "vendetta");
    this.Text("Cyberbane-Peace-Hostility", "hostility");
    // {0} cost, {1} what they put in or carry
    this.Text("Cyberbane-Peace-EbReceivedTheIsOverDo", "{0} eddies received. The {1} is over. Do not make us revisit it.");
  }

  // ---- Tribute ---------------------------------------------------------------------------------------------
  protected func DefineTribute() -> Void {
    // {0} amount
    this.Text("Cyberbane-Tribute-EbNoStringsWeWouldRather", "{0} eddies. No strings. We would rather pay you than fight you, and there's more where that came from.");
    // {0} amount
    this.Text("Cyberbane-Tribute-EbAsAgreedWeWouldRather", "{0} eddies, as agreed. We would rather pay you than fight you.");
  }

  // ---- Protection money (Economy/Protection.reds) ----------------------------------------------------------
  protected func DefineProtection() -> Void {
    // Texts from the gang. {0} eddies each time, {1} how many days between payments
    this.Text("Cyberbane-Protection-Deal1", "{0} eddies every {1} days, same as everybody else on our streets. Pay it and our people leave you be.");
    // {0} eddies each time, {1} how many days between payments
    this.Text("Cyberbane-Protection-Deal2", "Smart. {0} every {1} days and nobody of ours lays a finger on you. Miss one and we'll know.");
    // {0} eddies taken
    this.Text("Cyberbane-Protection-Collected1", "Collection day. {0} eddies, like always.");
    // {0} eddies taken, {1} how many days until the next
    this.Text("Cyberbane-Protection-Collected2", "Took our {0}. See you in {1} days.");
    // {0} eddies taken
    this.Text("Cyberbane-Protection-Collected3", "{0} eddies. Keep your head down and we'll keep ours.");
    // {0} the district or "a few blocks over"
    this.Text("Cyberbane-Protection-Work1", "You're short this time. Somebody in {0} owes us. Get it out of them and we're square.");
    // {0} the district or "a few blocks over"
    this.Text("Cyberbane-Protection-Work2", "No money? Then you work it off. There's a debt waiting in {0}. Marked it for you.");
    this.Text("Cyberbane-Protection-Worked1", "Heard you got it done. We're square till next time.");
    this.Text("Cyberbane-Protection-Worked2", "Job's done, so this one's covered. Have the money ready next time.");
    this.Text("Cyberbane-Protection-Broken1", "No money, no deal. Our people know your face again.");
    this.Text("Cyberbane-Protection-Broken2", "You let us down. Nobody does that twice. Watch yourself.");
    this.Text("Cyberbane-Protection-Killed1", "Your money doesn't cover killing one of ours. Deal's off.");
    this.Text("Cyberbane-Protection-Killed2", "Paying us doesn't buy you the right to put our people in the ground. We're done.");
    this.Text("Cyberbane-Protection-Stopped1", "Your call. Don't come crying when our people find you.");
    this.Text("Cyberbane-Protection-Stopped2", "Stopped paying? Bold. We'll see how long that lasts.");
    // The Hub, a gang's page. {0} eddies each time, {1} how many days between payments
    this.Text("Cyberbane-Protection-HubPaying", "You pay them {0} eddies every {1} days to keep their people off you.");
    this.Text("Cyberbane-Protection-HubWorking", "You came up short, so they want a debt collected instead.");
    // {0} how many days
    this.Text("Cyberbane-Protection-HubNextIn", "The next payment is due in about {0} days.");
    this.Text("Cyberbane-Protection-HubNextSoon", "The next payment is due within a day.");
    // {0} eddies each time, {1} how many days between payments
    this.Text("Cyberbane-Protection-HubOffer", "Or pay them {0} eddies every {1} days to keep their people off you, without settling anything.");
    // {0} eddies each time, {1} how many days between payments
    this.Text("Cyberbane-Protection-HubPay", "Pay {0} eddies every {1} days");
    // {0} eddies now
    this.Text("Cyberbane-Protection-HubPayConfirm", "Click again to pay {0} eddies now");
    this.Text("Cyberbane-Protection-HubAsked", "Paying (click to take it back)");
    this.Text("Cyberbane-Protection-HubStop", "Stop paying them");
    this.Text("Cyberbane-Protection-HubStopConfirm", "Click again to stop paying");
    this.Text("Cyberbane-Protection-HubStopping", "Stopping (click to take it back)");
    this.Text("Cyberbane-Protection-HubHelpPay", "Their crews, their Rivals and their people on the street leave you alone while you pay. The money makes them stronger and the street thinks less of you.");
    this.Text("Cyberbane-Protection-HubHelpStop", "They come after you again once you stop.");
    // History. {0} the gang (lower case where the language has it), {1} eddies
    this.Text("Cyberbane-Protection-LogPaid", "You paid {0} {1} eddies to keep their people off you.");
    // {0} eddies
    this.Text("Cyberbane-Protection-LogPaidSomebody", "You paid {0} eddies to keep a gang off you.");
    // {0} the gang, first letter capitalised
    this.Text("Cyberbane-Protection-LogBroken", "{0} called off your deal: you didn't pay.");
    this.Text("Cyberbane-Protection-LogBrokenSomebody", "A gang called off your deal: you didn't pay.");
  }

  // ---- War -------------------------------------------------------------------------------------------------
  protected func DefineWar() -> Void {
    this.Text("Cyberbane-War-Broke", "broke");
    this.Text("Cyberbane-War-Flush", "flush");
    this.Text("Cyberbane-War-CountingEveryEddie", "counting every eddie");
    this.Text("Cyberbane-War-NobodyLeftToSend", ", nobody left to send");
    this.Text("Cyberbane-War-RanksThin", ", ranks thin");
    this.Text("Cyberbane-War-AndYouBackThem", ", and you back them");
    this.Text("Cyberbane-War-YouBackThem", "you back them");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-War-InATruceWithAgainstYou", ", in a truce with {0} against you");
    this.Text("Cyberbane-War-District", "district");
    this.Text("Cyberbane-War-Districts", "districts");
    // {0} cut, {1} streets, {2} plural
    this.Text("Cyberbane-War-YourCutForTheWeekEb", "Your cut for the week: {0} eddies. {1} {2} ours, thanks to you.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-War-NobodyRunsAnyMoreButYou", "{0} answers to you now: every gang there is broken. Nobody comes after you on those streets, and the gangs pay to pass through.");
    // {0} toll
    this.Text("Cyberbane-War-TheGangsPaidTheirWayThrough", "The broken gangs paid to pass through the streets that answer to you: {0} eddies this week.");
    // {0} the gang ("the Mox"), capital first letter, {1} the gang ("the Mox")
    this.Text("Cyberbane-War-AndHaveStoppedKillingEachOther", "{0} and {1} have stopped killing each other. They're coming for you together.");
    this.Text("Cyberbane-War-YouDidWhatWeAskedWe", "You did what we asked. We're square. For now.");
    this.Text("Cyberbane-War-YouDidnTPayThatS", "You didn't pay. That's bad for business. Yours.");
    // {0} amount
    this.Text("Cyberbane-War-YouWorkJapantownYouPayThe", "You work Japantown, you pay the Claws. {0} eddies, to any of ours on the street, in the next two days. Don't make us come asking.");
    // {0} an amount of eddies
    this.Text("Cyberbane-War-PayEbProtection", "[Pay {0} eddies: protection] Here you go.");
    this.Text("Cyberbane-War-SideWithThemYourWarIs", "[Side with them] All right, I'm in.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-War-LieArePlanningAHitOn", "[Lie about {0}] Got something concrete you'll wanna hear.");
    this.Text("Cyberbane-War-DealWhatWouldItTakeTo", "[Deal] Look, we can settle this without anyone gettin' hurt.");
    this.Text("Cyberbane-War-NotNow", "Not now.");
    this.Text("Cyberbane-War-YouRePaidUpDonT", "You're paid up. Don't worry about it.");
    this.Text("Cyberbane-War-ThatSShortComeBackWith", "That's short. Come back with all of it.");
    this.Text("Cyberbane-War-PleasureDoingBusinessJapantownSSafe", "Pleasure doing business. Japantown's safe for you this week.");
    this.Text("Cyberbane-War-SmartNobodyOfOursBothersA", "Smart. Nobody of ours bothers a paying customer.");
    this.Text("Cyberbane-War-ThenYouReWithUsHurt", "Then you're with us. Hurt our enemies and you'll get your cut.");
    this.Text("Cyberbane-War-GoodEveryStreetWeTakeYou", "Good. Every street we take, you get a piece.");
    this.Text("Cyberbane-War-WelcomeToTheWarChoomOur", "Welcome to the war, choom. Our enemies are yours now.");
    this.Text("Cyberbane-War-WhoNeverHeardOfThem", "Who? Never heard of them.");
    this.Text("Cyberbane-War-TheyReWhatThenWeHit", "They're what? Then we hit them first.");
    this.Text("Cyberbane-War-IKnewItIKnewThey", "I knew it. I knew they'd try something. Thanks, merc.");
    this.Text("Cyberbane-War-EverybodySGoingToHearAbout", "Everybody's going to hear about this.");
    this.Text("Cyberbane-War-NiceTryYouWantUsFighting", "Nice try. You want us fighting so you can pick at the bones.");
    this.Text("Cyberbane-War-YouThinkIMStupid", "You think I'm stupid?");
    this.Text("Cyberbane-War-ThereSNothingToEnd", "There's nothing to end.");
    // {0} quote
    this.Text("Cyberbane-War-EbSendItAndWeRe", "{0} eddies. Send it and we're done.");
    // {0} quote, {1} the gang ("the Mox")
    this.Text("Cyberbane-War-EddiesOfThemOrDoUs", "Eddies, {0} of them. Or do us a favour: break up whatever {1} have going next near here. Do that and we're square.");
  }

  // ---- DeedEngine ------------------------------------------------------------------------------------------
  protected func DefineDeedEngine() -> Void {
    // {0} a title of V's
    this.Text("Cyberbane-DeedEngine-HeardThemCallingYouToday", "Heard them calling you {0} today.");
    this.Text("Cyberbane-DeedEngine-ArasakaBlamesYou", "Arasaka has your name down for what happened at Konpeki Plaza. They're hostile to you now, and it will take a while to blow over.");
    this.Text("Cyberbane-DeedEngine-YourNameCameUpAgainToday", "Your name came up again today. It is getting around.");
  }

  // ---- Encounter -------------------------------------------------------------------------------------------
  protected func DefineEncounter() -> Void {
    this.Text("Cyberbane-Encounter-HeardWhatYouLeftBehindPeople", "Heard what you left behind. People are going to be repeating that one.");
    this.Text("Cyberbane-Encounter-LeftBehind2", "Whatever you did back there, people won't stop talking about it.");
    this.Text("Cyberbane-Encounter-LeftBehind3", "Folks are already telling that story wrong. Doesn't matter. They're telling it.");
    this.Text("Cyberbane-Encounter-LeftBehind4", "Saw the aftermath. So did half the block.");
  }

  // ---- GangRivalries ---------------------------------------------------------------------------------------
  protected func DefineGangRivalries() -> Void {
    // {0} the enemy gang
    this.Text("Cyberbane-GangRivalries-YouHaveDoneMoreToThan", "You have done more to {0} than half our own crew. Our streets are yours. Prices too.");
    this.Text("Cyberbane-GangRivalries-YouHaveEarnedItOurStreets", "You have earned it. Our streets are yours. Prices too.");
    // {0} the enemy gang
    this.Text("Cyberbane-GangRivalries-WordIsYouHaveBeenMaking", "Word is you have been making life hard for {0}. You are welcome on our streets.");
    this.Text("Cyberbane-GangRivalries-YouAreAllRightByUs", "You are all right by us. You are welcome on our streets.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-GangRivalries-HeadsUpJustSentPeopleYour", "Heads up. {0} just sent people your way. Watch the road.");
    // {0} a gang, starting the sentence
    this.Text("Cyberbane-GangRivalries-HeadsUp2", "{0} just sent a crew after you. Thought you should know.");
    this.Text("Cyberbane-GangRivalries-HeadsUp3", "Watch yourself. {0} are coming your way, and they're not coming to talk.");
  }

  // ---- Ledger ----------------------------------------------------------------------------------------------
  protected func DefineLedger() -> Void {
    this.Text("Cyberbane-Ledger-WeHeardHowYouShootOur", "We heard how you shoot. Our people are wearing plate now.");
    this.Text("Cyberbane-Ledger-YouLikeYourGunsWeBought", "You like your guns. We bought armour. Let's see who wins.");
    this.Text("Cyberbane-Ledger-EveryOneOfOursIsPlated", "Every one of ours is plated up for you, merc.");
    this.Text("Cyberbane-Ledger-YouLikeItUpCloseWe", "You like it up close? We're sending people who can take a hit.");
    this.Text("Cyberbane-Ledger-HeardYouFightWithYourHands", "Heard you fight with your hands. Ours are tougher now.");
    this.Text("Cyberbane-Ledger-NextTimeYouGetCloseYou", "Next time you get close, you'll find out we got harder.");
    this.Text("Cyberbane-Ledger-OurPeopleAreRunningFreshICE", "Our people are running fresh ICE. Your hacks won't land like they used to.");
    this.Text("Cyberbane-Ledger-WePaidANetrunnerToLock", "We paid a netrunner to lock us down. Try your tricks now.");
    this.Text("Cyberbane-Ledger-TheyReBringingICEForYou", "They're bringing ICE for you, merc.");
    this.Text("Cyberbane-Ledger-YouAndYourGrenadesWeWear", "You and your grenades. We wear heavier now.");
    this.Text("Cyberbane-Ledger-BlowUsUpAgainSeeHow", "Blow us up again. See how many of us stay down.");
    this.Text("Cyberbane-Ledger-WeLearnedFromEveryBlastCome", "We learned from every blast. Come try another.");
    this.Text("Cyberbane-Ledger-SneakingWonTWorkTwiceEvery", "Sneaking won't work twice. Every one of ours keeps their eyes open now.");
    this.Text("Cyberbane-Ledger-YouLikeTheShadowsWeVe", "You like the shadows? We've got people watching every one.");
    this.Text("Cyberbane-Ledger-NoMoreBodiesWithNobodySeeing", "No more bodies with nobody seeing. We're looking for you now.");
  }

  // ---- Reputation ------------------------------------------------------------------------------------------
  protected func DefineReputation() -> Void {
    this.Text("Cyberbane-Reputation-YouAreDeadToUsEvery", "You're dead to us. Every one of ours who sees you will try.");
    this.Text("Cyberbane-Reputation-DeadToUs2", "That's it. Every one of ours has your face now, and orders to use it.");
  }

  // ---- RumorEngine -----------------------------------------------------------------------------------------
  protected func DefineRumorEngine() -> Void {
    // {0} where
    this.Text("Cyberbane-RumorEngine-In", " in {0}");
    // {0} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-RumorEngine-SomebodyHadARecorderRunningWhat", "Somebody had a recorder running. What you did{0} is on every BD stall from Kabuki to Pacifica.");
    this.Text("Cyberbane-RumorEngine-ItSABraindanceNowKids", "It's a braindance now. Kids in Japantown are playing your night on repeat.");
    this.Text("Cyberbane-RumorEngine-EveryScrollerInTheCityHas", "Every scroller in the city has the footage. Your face, frame by frame.");
  }

  // ---- StreetBook ------------------------------------------------------------------------------------------
  protected func DefineStreetBook() -> Void {
    this.Text("Cyberbane-StreetBook-PeopleHaveStartedNoticingWhatYou", "People have started noticing what you drive. Turn up in it again and a mask won't help.");
    this.Text("Cyberbane-StreetBook-ThatGunOfYoursHasA", "That gun of yours has a reputation now. Use it with your face covered and they'll still know it's you.");
    // {0} the car's name, from the game, {1} the weapon's name, from the game
    this.Text("Cyberbane-StreetBook-TheyKnowYourAndYourA", "They know your {0} and your {1}. A mask won't hide you with either.");
    // {0} the car's name, from the game
    this.Text("Cyberbane-StreetBook-TheyKnowYourAMaskWon", "They know your {0}. A mask won't hide you in it.");
    // {0} the weapon's name, from the game
    this.Text("Cyberbane-StreetBook-TheyKnowYourAMaskWon-2", "They know your {0}. A mask won't hide you with it in your hands.");
    this.Text("Cyberbane-StreetBook-TheyKnowTheCarYouDrive", "They know the car you drive. A mask won't hide you in it.");
    this.Text("Cyberbane-StreetBook-TheyKnowYourGunAMask", "They know your gun. A mask won't hide you with it in your hands.");
  }

  // ---- StreetRead ------------------------------------------------------------------------------------------
  protected func DefineStreetRead() -> Void {
    this.Text("Cyberbane-StreetRead-Butcher", "butcher");
    this.Text("Cyberbane-StreetRead-Ghost", "ghost");
    this.Text("Cyberbane-StreetRead-Professional", "professional");
    this.Text("Cyberbane-StreetRead-ChromedUpMerc", "chromed-up merc");
    this.Text("Cyberbane-StreetRead-Netrunner", "netrunner");
    this.Text("Cyberbane-StreetRead-Brawler", "brawler");
  }

  // ---- Territory -------------------------------------------------------------------------------------------
  protected func DefineTerritory() -> Void {
    this.Text("Cyberbane-Territory-Broken", "broken");
    this.Text("Cyberbane-Territory-Bleeding", "bleeding");
    this.Text("Cyberbane-Territory-Hurting", "hurting");
    this.Text("Cyberbane-Territory-Strong", "strong");
    // {0} cap
    this.Text("Cyberbane-Territory-AreBrokenHalfTheirCornersAre", "{0} are broken. Half their corners are empty, and everybody knows who emptied them.");
    // {0} cap
    this.Text("Cyberbane-Territory-AreBleedingTheirCornersHaveBeen", "{0} are bleeding. Their corners have been thin since you started on them.");
    this.Text("Cyberbane-Territory-CONTESTED", "CONTESTED - ");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Territory-HELDBY", "HELD BY {0} - ");
    // {0} the gang ("the Mox"), capital first letter, {1} the gang that was hit, {2} place
    this.Text("Cyberbane-Territory-HitInLastNightTheyWant", "{0} hit {1} in {2} last night. They want it back.");
    // {0} the gang that won, capital first letter, {1} place, {2} the gang that lost
    this.Text("Cyberbane-Territory-HaveTakenBackFrom", "{0} have taken {1} back from {2}.");
    // {0} the gang that won, capital first letter, {1} the gang that lost, {2} place
    this.Text("Cyberbane-Territory-HavePushedOutOfItS", "{0} have pushed {1} out of {2}. It's their streets now.");
    // {0} place, {1} the gang that lost, capital first letter
    this.Text("Cyberbane-Territory-IsOursNowCouldNotHold", "{0} is ours now. {1} could not hold it after what you did to them. We remember who to thank.");
    // {0} the gang that won, capital first letter, {1} place, {2} the gang that lost
    this.Text("Cyberbane-Territory-MovedIntoTheMomentCouldNot", "{0} moved into {1} the moment {2} could not hold it. Everybody knows who broke them.");
  }

  // ---- TitleEngine -----------------------------------------------------------------------------------------
  protected func DefineTitleEngine() -> Void {
    // {0} a title of V's
    this.Text("Cyberbane-TitleEngine-PeopleAreCallingYouNow", "People are calling you {0} now.");
    this.Text("Cyberbane-TitleEngine-ReachTheTopOfTheHunters", "Reach the top of the hunters' ladder.");
    this.Text("Cyberbane-TitleEngine-MakeADistrictYourOwnA", "Make a district your own: a Legend, where every gang is broken.");
    this.Text("Cyberbane-TitleEngine-LiveThroughAGangSOpen", "Live through a gang's open season.");
    this.Text("Cyberbane-TitleEngine-CrashThreeOfTheGangsGatherings", "Crash three of the gangs' gatherings, deals or sit-downs.");
    this.Text("Cyberbane-TitleEngine-TakeATrophyOffThreeNamed", "Take a trophy off three named Rivals.");
    this.Text("Cyberbane-TitleEngine-BecomeOneOfAGangS", "Become one of a gang's own.");
    this.Text("Cyberbane-TitleEngine-ReachThisMuchRenown", "Reach this much Renown");
    this.Text("Cyberbane-TitleEngine-InstalledChromeScoreFromHowMuch", "Installed chrome score, from how much of your cyberware capacity or slots you fill and how good the implants are");
    this.Text("Cyberbane-TitleEngine-QuickhackKillsBuildIt", "Quickhack kills build it, quickhack knockouts a little.");
    this.Text("Cyberbane-TitleEngine-KillPeopleWithQuickhacks", "Kill people with quickhacks");
    this.Text("Cyberbane-TitleEngine-KillCyberpsychos", "Kill cyberpsychos");
    this.Text("Cyberbane-TitleEngine-TakeCyberpsychosDownWithoutKillingThem", "Take cyberpsychos down without killing them");
    this.Text("Cyberbane-TitleEngine-FistsAndBluntWeaponsBuildIt", "Fists, blunt weapons and Gorilla Arms build it, knockouts included.");
    this.Text("Cyberbane-TitleEngine-PutPeopleDownDeadOrBreathing", "Put people down, dead or breathing");
    this.Text("Cyberbane-TitleEngine-WinFightsOf2OrMore", "Win fights of 2 or more kills with your health never under 95%");
    // {0} a number, {1} a number, {2} a number
    this.Text("Cyberbane-TitleEngine-MassacresBodiesInOneFightOr", "Massacres: {0} bodies in one fight, or {1} within {2} seconds");
    this.Text("Cyberbane-TitleEngine-KillMaxTacOfficers", "Kill MaxTac officers");
    this.Text("Cyberbane-TitleEngine-KillRivals", "Kill Rivals");
    this.Text("Cyberbane-TitleEngine-TakePeopleDownWithoutKillingThem", "Take people down without killing them");
    // {0} the first condition and how far along it is, {1} a number
    this.Text("Cyberbane-TitleEngine-NeverKillACivilianYouHave", "{0}.\nNever kill a civilian. You have killed {1}.");
    this.Text("Cyberbane-TitleEngine-CollectTributeFromGangsAfraidOf", "Collect tribute from gangs afraid of you");
    this.Text("Cyberbane-TitleEngine-ReachThisStandingWithOneGang", "Reach this standing with one gang");
    this.Text("Cyberbane-TitleEngine-YouHaveNotFoughtOneYet", "You have not fought one yet.");
    // {0} the gang ("the Mox"), capital first letter, {1} a number, {2} a number, {3} a number
    this.Text("Cyberbane-TitleEngine-75KilledFear", "{0}: {1}/75 killed, fear {2}/{3}.");
    // {0} a number, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-TitleEngine-OneGangHasToLose75", "One gang has to lose 75 people to you and fear you at {0} or more.\n{1}");
    this.Text("Cyberbane-TitleEngine-KillingPeopleBuildsItBrutallyFaster", "Kills build it: a little each, more in an open fight or with explosives, most for brutal ones (finishers, dismemberment, blades, fists, mantis blades, monowire).");
    this.Text("Cyberbane-TitleEngine-KillsInOneDistrict", "Kills in one district");
    this.Text("Cyberbane-TitleEngine-TakingPeopleDownUnseenBuildsIt", "Unseen work builds it: kills nobody sees, and takedowns out of a fight.");
    this.Text("Cyberbane-TitleEngine-QuietNonLethalTakedownsInOne", "Quiet non-lethal takedowns in one district");
    this.Text("Cyberbane-TitleEngine-ReachThisMuchDread", "Reach this much Dread");
    this.Text("Cyberbane-TitleEngine-ReachThisMuchRenownInOne", "Reach this much Renown in one district");
    this.Text("Cyberbane-TitleEngine-KillsNobodySaw", "Kills nobody saw");
    // {0} "done" or "not yet" (the two below), {1} the fighting style it needs, {2} kills nobody saw, with a count
    this.Text("Cyberbane-TitleEngine-FinishTheHeistThenBoth", "Finish The Heist ({0}), then do both of these:\n{1}\n{2}.");
    this.Text("Cyberbane-TitleEngine-HeistDone", "done");
    this.Text("Cyberbane-TitleEngine-HeistNotYet", "not yet");
    this.Text("Cyberbane-TitleEngine-Renown", "Renown");
    this.Text("Cyberbane-TitleEngine-Dread", "Dread");
    this.Text("Cyberbane-TitleEngine-RivalsKilled", "Rivals killed");
    // {0} a number
    this.Text("Cyberbane-TitleEngine-GangsThatFearYouAtOr", "Gangs that fear you at {0} or more");
    // {0} where
    this.Text("Cyberbane-TitleEngine-BestSoFar", ", best so far {0}");
    this.Text("Cyberbane-TitleEngine-NotSettledYet", "not settled yet");
    // {0} V's style, a name, {1} how, {2} yours
    this.Text("Cyberbane-TitleEngine-MustBeYourMainFightingStyle", "{0} must be your main fighting style. {1} Yours is {2}.");
  }

  // ---- TitleNaming -----------------------------------------------------------------------------------------
  protected func DefineTitleNaming() -> Void {
    this.Text("Cyberbane-TitleNaming-Watson", "Watson");
    this.Text("Cyberbane-TitleNaming-Westbrook", "Westbrook");
    this.Text("Cyberbane-TitleNaming-CityCenter", "City Center");
    this.Text("Cyberbane-TitleNaming-Heywood", "Heywood");
    this.Text("Cyberbane-TitleNaming-SantoDomingo", "Santo Domingo");
    this.Text("Cyberbane-TitleNaming-Pacifica", "Pacifica");
    this.Text("Cyberbane-TitleNaming-Dogtown", "Dogtown");
    this.Text("Cyberbane-TitleNaming-TheBadlands", "the Badlands");
    this.Text("Cyberbane-TitleNaming-Maelstrom", "Maelstrom");
    this.Text("Cyberbane-TitleNaming-TheTygerClaws", "the Tyger Claws");
    this.Text("Cyberbane-TitleNaming-TheValentinos", "the Valentinos");
    this.Text("Cyberbane-TitleNaming-6thStreet", "6th Street");
    this.Text("Cyberbane-TitleNaming-TheAnimals", "the Animals");
    this.Text("Cyberbane-TitleNaming-TheVoodooBoys", "the Voodoo Boys");
    this.Text("Cyberbane-TitleNaming-TheScavs", "the Scavs");
    this.Text("Cyberbane-TitleNaming-TheMox", "the Mox");
    this.Text("Cyberbane-TitleNaming-Barghest", "Barghest");
    this.Text("Cyberbane-TitleNaming-TheScrappers", "the Scrappers");
    this.Text("Cyberbane-TitleNaming-TheAldecaldos", "the Aldecaldos");
    this.Text("Cyberbane-TitleNaming-TheWraiths", "the Wraiths");
    this.Text("Cyberbane-TitleNaming-Arasaka", "Arasaka");
    this.Text("Cyberbane-TitleNaming-Militech", "Militech");
    this.Text("Cyberbane-TitleNaming-KangTao", "Kang Tao");
    this.Text("Cyberbane-TitleNaming-TheNCPD", "the NCPD");
    this.Text("Cyberbane-TitleNaming-MaxTac", "MaxTac");
    this.Text("Cyberbane-TitleNaming-TygerClaws", "Tyger Claws");
    this.Text("Cyberbane-TitleNaming-Valentinos", "Valentinos");
    this.Text("Cyberbane-TitleNaming-Animals", "Animals");
    this.Text("Cyberbane-TitleNaming-VoodooBoys", "Voodoo Boys");
    this.Text("Cyberbane-TitleNaming-Scavs", "Scavs");
    this.Text("Cyberbane-TitleNaming-Mox", "Mox");
    this.Text("Cyberbane-TitleNaming-Scrappers", "Scrappers");
    this.Text("Cyberbane-TitleNaming-Aldecaldos", "Aldecaldos");
    this.Text("Cyberbane-TitleNaming-Wraiths", "Wraiths");
    this.Text("Cyberbane-TitleNaming-NCPD", "NCPD");
    // {0} s
    this.Text("Cyberbane-TitleNaming-S", "{0}'s");
    // {0} a name
    this.Text("Cyberbane-TitleNaming-ButcherOf", "Butcher of {0}");
    // {0} a name
    this.Text("Cyberbane-TitleNaming-GhostOf", "Ghost of {0}");
    // {0} a name as an owner ("Rogue's"), capital first letter
    this.Text("Cyberbane-TitleNaming-Problem", "{0} Problem");
    // {0} a name
    this.Text("Cyberbane-TitleNaming-TheMercFrom", "The Merc from {0}");
    // {0} a name as an owner ("Rogue's"), capital first letter
    this.Text("Cyberbane-TitleNaming-Nightmare", "{0} Nightmare");
    // {0} a name
    this.Text("Cyberbane-TitleNaming-FriendOf", "Friend of {0}");
  }

  // ---- GangVoice -------------------------------------------------------------------------------------------
  protected func DefineGangVoice() -> Void {
    this.Text("Cyberbane-GangVoice-ThisIsValentinoBloodSStreet", "This is Valentino blood's street. Walk away, and we let you keep your face.");
    this.Text("Cyberbane-GangVoice-PorLaFamiliaIMGiving", "Por la familia, I'm giving you one chance. Turn around.");
    this.Text("Cyberbane-GangVoice-YouDisrespectThisBarrioYouDisrespect", "You disrespect this barrio, you disrespect all of us. Go.");
    this.Text("Cyberbane-GangVoice-ThisStreetPaysTheClawsYou", "This street pays the Claws. You don't. Leave.");
    this.Text("Cyberbane-GangVoice-BadForBusinessYouBeingHere", "Bad for business, you being here. Worse for you.");
    this.Text("Cyberbane-GangVoice-WalkAwayNowAndNobodyLoses", "Walk away now and nobody loses face. Stay and you lose more.");
    this.Text("Cyberbane-GangVoice-NiceChromeBeAShameIf", "Nice chrome. Be a shame if we peeled it off you.");
    this.Text("Cyberbane-GangVoice-MeatLikeYouDoesnTWalk", "Meat like you doesn't walk Maelstrom streets. Run.");
    this.Text("Cyberbane-GangVoice-KeepWalkingOrLeaveYourImplants", "Keep walking, or leave your implants on the way out.");
    this.Text("Cyberbane-GangVoice-ThisIsA6thStreetNeighbourhood", "This is a 6th Street neighbourhood. We keep it safe. Move along.");
    this.Text("Cyberbane-GangVoice-WeVeDoneToursThatD", "We've done tours that'd break you. Don't make this one.");
    this.Text("Cyberbane-GangVoice-PatrolSWatchingYouMercKeep", "Patrol's watching you, merc. Keep it peaceful or keep walking.");
    this.Text("Cyberbane-GangVoice-YouLookingForABeatingKeep", "You looking for a beating? Keep walking this way.");
    this.Text("Cyberbane-GangVoice-SmallThingLikeYouOnAnimal", "Small thing like you on Animal ground. Cute. Go.");
    this.Text("Cyberbane-GangVoice-PutTheGunDownAndI", "Put the gun down and I'll show you what strong is. Or leave.");
    this.Text("Cyberbane-GangVoice-WeAlreadyKnowEverythingAboutYou", "We already know everything about you. Leave before we use it.");
    this.Text("Cyberbane-GangVoice-YourICEIsPaperMercDon", "Your ICE is paper, merc. Don't make us prove it.");
    this.Text("Cyberbane-GangVoice-LoaAreWatchingYouSoAre", "Loa are watching you. So are we. Walk.");
    this.Text("Cyberbane-GangVoice-NobodyHurtsAnyoneOnOurStreet", "Nobody hurts anyone on our street. That includes you. Go.");
    this.Text("Cyberbane-GangVoice-WeLookAfterOurOwnHere", "We look after our own here. You're not ours.");
    this.Text("Cyberbane-GangVoice-LeaveTheGirlsAloneAndWalk", "Leave the girls alone and walk on. Last time I say it.");
    this.Text("Cyberbane-GangVoice-NicePartsWalkAwayBeforeWe", "Nice parts. Walk away before we take them.");
    this.Text("Cyberbane-GangVoice-KeepMovingUnlessYouWannaEnd", "Keep moving, unless you wanna end up in a bathtub.");
    this.Text("Cyberbane-GangVoice-EverythingOnYouHasAPrice", "Everything on you has a price. Don't make us collect.");
    this.Text("Cyberbane-GangVoice-ThisIsWraithRoadTurnYour", "This is Wraith road. Turn your car around.");
    this.Text("Cyberbane-GangVoice-OutHereNobodyHearsYouScream", "Out here nobody hears you scream. Leave.");
    this.Text("Cyberbane-GangVoice-TheDesertTakesEveryoneDonT", "The desert takes everyone. Don't hurry it.");
    this.Text("Cyberbane-GangVoice-YouReNearTheFamilyS", "You're near the family's camp. Show some respect and move on.");
    this.Text("Cyberbane-GangVoice-WeDonTWantTroubleDon", "We don't want trouble. Don't bring any.");
    this.Text("Cyberbane-GangVoice-FamilyLooksAfterFamilyYouRe", "Family looks after family. You're not family. Keep going.");
    this.Text("Cyberbane-GangVoice-RestrictedZoneLeaveTheArea", "Restricted zone. Leave the area.");
    this.Text("Cyberbane-GangVoice-ThisIsYourOnlyWarningCivilian", "This is your only warning, civilian. Turn back.");
    this.Text("Cyberbane-GangVoice-YouAreBeingTrackedComplyAnd", "You are being tracked. Comply and withdraw.");
    this.Text("Cyberbane-GangVoice-ThisPileSSpokenForFind", "This pile's spoken for. Find your own.");
    this.Text("Cyberbane-GangVoice-WalkOnChoomNothingHereWorth", "Walk on, choom. Nothing here worth bleeding for.");
    this.Text("Cyberbane-GangVoice-WePullWhatWePullDon", "We pull what we pull. Don't make us pull you apart.");
    this.Text("Cyberbane-GangVoice-NightCity", "Night City");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouHurtTheFamilyNowThe", "You hurt the family. Now the family comes for you in {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeKnowYouReInPray", "We know you're in {0}. Pray to whoever you pray to. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-HonourSaysWeTellYouFirst", "Honour says we tell you first: we're coming, {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouCostUsFaceThatS", "You cost us face. That's a debt. We're collecting in {0}. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-BusinessIsBusinessYouReBad", "Business is business. You're bad for ours. {0} {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeFoundYouInTryNot", "We found you in {0}. {1} Try not to embarrass yourself.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeWantThoseImplantsChoomComing", "We want those implants, choom. Coming to {0} to get them. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-HeardYouReInHopeYour", "Heard you're in {0}. Hope your chrome's worth it. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-YourArmsDLookBetterOn", "Your arms'd look better on one of us. {0} See you in {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-SquadSRollingOutToYou", "Squad's rolling out to {0}. You don't get to hurt our people and walk. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-TargetConfirmedIn", "Target confirmed in {0}. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-WeProtectThisCityFromPeople", "We protect this city from people like you. {0} {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouThinkYouReStrongWe", "You think you're strong? We're coming to {0} to find out. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-JuicedUpAndHeadedYourWay", "Juiced up and headed your way in {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-GonnaBreakYouInHalfMerc", "Gonna break you in half, merc. {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeTracedYouToBeforeYou", "We traced you to {0} before you knew we were looking. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YourLocationIsYourTimeIs", "Your location is {0}. Your time is short. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-TheNetToldUsWhereYou", "The Net told us where you are: {0}. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-YouHurtOneOfOursWe", "You hurt one of ours. We don't let that go. {0} {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-ComingToThisIsForHer", "Coming to {0}. This is for her. {1}");
    // {0} coming
    this.Text("Cyberbane-GangVoice-WeProtectOurOwnAndYou", "We protect our own, and you made it personal. {0}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-FreshPartsWalkingRoundWeRe", "Fresh parts walking round {0}. We're coming shopping. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-PriceOnYourOrgansJustWent", "Price on your organs just went up. {0} {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-FoundYouInHoldStill", "Found you in {0}. Hold still. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouReOnOurRoadNow", "You're on our road now, {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-EnginesAreRunning", "Engines are running. {0}. {1}");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-OutHereNobodyComesToHelp", "Out here nobody comes to help. {0} {1}.");
    // {0} coming, {1} place
    this.Text("Cyberbane-GangVoice-YouHurtFamilyTheClanDoesn", "You hurt family. The clan doesn't forget. {0} {1}.");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeDRatherNotDoThis", "We'd rather not do this. You gave us no choice. {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-FamilySComingForYouIn", "Family's coming for you in {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-HostileLocatedInUnitDeployed", "Hostile located in {0}. Unit deployed. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-EngagingTargetIn", "Engaging target in {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouWereWarnedStrikeTeamInbound", "You were warned. Strike team inbound to {0}. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-EverythingYouVeGotIsSalvage", "Everything you've got is salvage now. Coming to {0} to strip it. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-WeKnowEveryHoleInYou", "We know every hole in {0}. You don't. {1}");
    // {0} place, {1} coming
    this.Text("Cyberbane-GangVoice-YouTookFromUsWeRe", "You took from us. We're coming to take it back, {0}. {1}");
    this.Text("Cyberbane-GangVoice-NoTengoNadaParaTiWalk", "No tengo nada para ti. Walk.");
    this.Text("Cyberbane-GangVoice-YouDonTTalkToFamily", "You don't talk to family like you've earned it.");
    this.Text("Cyberbane-GangVoice-NotOneWordPendejo", "Not one word, pendejo.");
    this.Text("Cyberbane-GangVoice-YouCanTAffordMyTime", "You can't afford my time.");
    this.Text("Cyberbane-GangVoice-TalkCostsYouReBrokeTo", "Talk costs. You're broke to me.");
    this.Text("Cyberbane-GangVoice-MakeAnAppointmentNever", "Make an appointment. Never.");
    this.Text("Cyberbane-GangVoice-TalkSForMeatMove", "Talk's for meat. Move.");
    this.Text("Cyberbane-GangVoice-IDonTTalkToYou", "I don't talk to you. I take from you.");
    this.Text("Cyberbane-GangVoice-YourVoiceIsUglyShutIt", "Your voice is ugly. Shut it.");
    this.Text("Cyberbane-GangVoice-MoveAlongMerc", "Move along, merc.");
    this.Text("Cyberbane-GangVoice-NothingToDiscussKeepWalking", "Nothing to discuss. Keep walking.");
    this.Text("Cyberbane-GangVoice-YouReNotClearedToTalk", "You're not cleared to talk to me.");
    this.Text("Cyberbane-GangVoice-WordsAreForTheWeak", "Words are for the weak.");
    this.Text("Cyberbane-GangVoice-TalkToMyFists", "Talk to my fists.");
    this.Text("Cyberbane-GangVoice-NotInterestedWalk", "Not interested. Walk.");
    this.Text("Cyberbane-GangVoice-WeHaveNothingToSayTo", "We have nothing to say to you.");
    this.Text("Cyberbane-GangVoice-YouReNotWorthTheBandwidth", "You're not worth the bandwidth.");
    this.Text("Cyberbane-GangVoice-GoTheNetSWatchingYou", "Go. The Net's watching you.");
    this.Text("Cyberbane-GangVoice-NotTalkingToYouSweetie", "Not talking to you, sweetie.");
    this.Text("Cyberbane-GangVoice-YouLostTheRightToTalk", "You lost the right to talk to us.");
    this.Text("Cyberbane-GangVoice-KeepWalking", "Keep walking.");
    this.Text("Cyberbane-GangVoice-WhatYouWantADiscountOn", "What, you want a discount on your kidneys?");
    this.Text("Cyberbane-GangVoice-TalkSCheapYouReNot", "Talk's cheap. You're not.");
    this.Text("Cyberbane-GangVoice-BeatIt", "Beat it.");
    this.Text("Cyberbane-GangVoice-RoadSThisWayTakeIt", "Road's this way. Take it.");
    this.Text("Cyberbane-GangVoice-NothingToSayToYou", "Nothing to say to you.");
    this.Text("Cyberbane-GangVoice-GetLostDesertSBigEnough", "Get lost, desert's big enough.");
    this.Text("Cyberbane-GangVoice-NotNowNotToYou", "Not now. Not to you.");
    this.Text("Cyberbane-GangVoice-YouKnowWhatYouDid", "You know what you did.");
    this.Text("Cyberbane-GangVoice-FamilyDoesnTTalkToYou", "Family doesn't talk to you anymore.");
    this.Text("Cyberbane-GangVoice-MoveAlongCivilian", "Move along, civilian.");
    this.Text("Cyberbane-GangVoice-NoComment", "No comment.");
    this.Text("Cyberbane-GangVoice-ThisConversationIsOverBeforeIt", "This conversation is over before it started.");
    this.Text("Cyberbane-GangVoice-BusyThisWonTStripItself", "Busy. This won't strip itself.");
    this.Text("Cyberbane-GangVoice-GotNothingToSellYou", "Got nothing to sell you.");
    this.Text("Cyberbane-GangVoice-TalkToSomebodyWhoCares", "Talk to somebody who cares.");
    this.Text("Cyberbane-GangVoice-OurHermanoStoppedAnsweringWeLl", "Our hermano stopped answering. We'll find you another way.");
    this.Text("Cyberbane-GangVoice-YouTookOurEyesTheFamily", "You took our eyes. The family still sees.");
    this.Text("Cyberbane-GangVoice-OurManWentQuietCostlyFor", "Our man went quiet. Costly for you, later.");
    this.Text("Cyberbane-GangVoice-LostAScoutWeHaveMore", "Lost a scout. We have more money than you have luck.");
    this.Text("Cyberbane-GangVoice-SpotterSOfflineWeLlTrack", "Spotter's offline. We'll track you by your chrome.");
    this.Text("Cyberbane-GangVoice-KilledOurEyesWeLlGrow", "Killed our eyes? We'll grow new ones.");
    this.Text("Cyberbane-GangVoice-LostContactWithOurReconWe", "Lost contact with our recon. We'll regroup.");
    this.Text("Cyberbane-GangVoice-ScoutSDownDoesnTMatter", "Scout's down. Doesn't matter. We'll find you.");
    this.Text("Cyberbane-GangVoice-OurGuySNotAnsweringLucky", "Our guy's not answering. Lucky you. For now.");
    this.Text("Cyberbane-GangVoice-YouGotOurBoyNextOne", "You got our boy. Next one's bigger.");
    this.Text("Cyberbane-GangVoice-YouCutOneThreadTheWeb", "You cut one thread. The web is still here.");
    this.Text("Cyberbane-GangVoice-OurEyesWentDarkTheNet", "Our eyes went dark. The Net didn't.");
    this.Text("Cyberbane-GangVoice-SheStoppedAnsweringYouDBetter", "She stopped answering. You'd better pray she's alright.");
    this.Text("Cyberbane-GangVoice-LostOurLookoutWeLlBe", "Lost our lookout. We'll be back.");
    this.Text("Cyberbane-GangVoice-LostOurGuyWhateverThereS", "Lost our guy. Whatever, there's always another.");
    this.Text("Cyberbane-GangVoice-HeSNotAnsweringMoreParts", "He's not answering. More parts for us, then.");
    this.Text("Cyberbane-GangVoice-RiderSGoneQuietTheRoad", "Rider's gone quiet. The road remembers you.");
    this.Text("Cyberbane-GangVoice-LostOurSpotterDesertSStill", "Lost our spotter. Desert's still ours.");
    this.Text("Cyberbane-GangVoice-OurCousinSNotAnsweringIf", "Our cousin's not answering. If he's hurt, you'll answer for it.");
    this.Text("Cyberbane-GangVoice-LostOurScoutWeLlFind", "Lost our scout. We'll find you.");
    this.Text("Cyberbane-GangVoice-ReconUnitLostAdjusting", "Recon unit lost. Adjusting.");
    this.Text("Cyberbane-GangVoice-ForwardObserverDownMissionContinues", "Forward observer down. Mission continues.");
    this.Text("Cyberbane-GangVoice-OurLookoutWentQuietWeLl", "Our lookout went quiet. We'll dig you up some other way.");
    this.Text("Cyberbane-GangVoice-LostOurEyesInTheRuins", "Lost our eyes in the ruins. Plenty more where he came from.");
    this.Text("Cyberbane-GangVoice-OkayOkayIYieldOnMy", "Okay! Okay. I yield, on my mother.");
    this.Text("Cyberbane-GangVoice-BastaItSOverIM", "Basta! It's over, I'm done!");
    this.Text("Cyberbane-GangVoice-PorFavorIGiveUp", "Por favor! I give up!");
    this.Text("Cyberbane-GangVoice-EnoughILlPayYouJust", "Enough! I'll pay you, just stop!");
    this.Text("Cyberbane-GangVoice-IYieldBadBusinessThis", "I yield! Bad business, this!");
    this.Text("Cyberbane-GangVoice-StopYouWinYouWin", "Stop! You win, you win!");
    this.Text("Cyberbane-GangVoice-FineFineTakeWhateverIM", "Fine! Fine! Take whatever, I'm out!");
    this.Text("Cyberbane-GangVoice-MyChromeSFriedIM", "My chrome's fried, I'm done!");
    this.Text("Cyberbane-GangVoice-DonTScrapMeIQuit", "Don't scrap me! I quit!");
    this.Text("Cyberbane-GangVoice-IMOutHandsWhereYou", "I'm out! Hands where you can see them!");
    this.Text("Cyberbane-GangVoice-StandDownStandDownIM", "Stand down, stand down! I'm done!");
    this.Text("Cyberbane-GangVoice-SurrenderingDonTShoot", "Surrendering! Don't shoot!");
    this.Text("Cyberbane-GangVoice-OkayYouReStrongerIM", "Okay, you're stronger! I'm done!");
    this.Text("Cyberbane-GangVoice-EnoughYouWinThisOne", "Enough! You win this one!");
    this.Text("Cyberbane-GangVoice-IMDisconnectingIMOut", "I'm disconnecting! I'm out!");
    this.Text("Cyberbane-GangVoice-EnoughYouVeMadeYourPoint", "Enough! You've made your point!");
    this.Text("Cyberbane-GangVoice-StopIYield", "Stop! I yield!");
    this.Text("Cyberbane-GangVoice-OkayOkayIMDonePlease", "Okay! Okay, I'm done, please!");
    this.Text("Cyberbane-GangVoice-IGiveUpDonTHurt", "I give up! Don't hurt me!");
    this.Text("Cyberbane-GangVoice-EnoughIMOutOfThis", "Enough! I'm out of this!");
    this.Text("Cyberbane-GangVoice-DonTShootILlGo", "Don't shoot! I'll go, I'll go!");
    this.Text("Cyberbane-GangVoice-OkayTakeThePartsIM", "Okay! Take the parts, I'm out!");
    this.Text("Cyberbane-GangVoice-PleaseIMDone", "Please! I'm done!");
    this.Text("Cyberbane-GangVoice-AlrightRoadSYoursIM", "Alright! Road's yours! I'm done!");
    this.Text("Cyberbane-GangVoice-EnoughIGive", "Enough! I give!");
    this.Text("Cyberbane-GangVoice-OkayForTheFamilySSake", "Okay! For the family's sake, I'm done!");
    this.Text("Cyberbane-GangVoice-StopIYieldIYield", "Stop! I yield, I yield!");
    this.Text("Cyberbane-GangVoice-TakeItTakeTheHaulI", "Take it! Take the haul, I'm out!");
    this.Text("Cyberbane-GangVoice-OkayNotWorthDyingOverJunk", "Okay! Not worth dying over junk!");
    this.Text("Cyberbane-GangVoice-IMDoneIMWalking", "I'm done! I'm walking!");
    this.Text("Cyberbane-GangVoice-OkayOkayIMDone", "Okay! Okay! I'm done!");
    this.Text("Cyberbane-GangVoice-DonTShootIGiveUp", "Don't shoot! I give up!");
    this.Text("Cyberbane-GangVoice-EnoughItSOverIM", "Enough! It's over, I'm out!");
  }

  // ---- Grapevine -------------------------------------------------------------------------------------------
  protected func DefineGrapevine() -> Void {
    // {0} where
    this.Text("Cyberbane-Grapevine-HeardWhatYouDidToTheir", "Heard what you did to their boss. {0} is talking about it.");
    // {0} where
    this.Text("Cyberbane-Grapevine-BossOfTheirsDownCanT", "Boss of theirs, down. {0} can't shut up about it, and they're using your name.");
    // {0} where
    this.Text("Cyberbane-Grapevine-EveryBarInIsDrinkingTo", "Every bar in {0} is drinking to that boss of theirs tonight. Or to you. Depends on the bar.");
    // {0} where
    this.Text("Cyberbane-Grapevine-WordOutOfIsYouLeft", "Word out of {0} is you left a mess. People are repeating it.");
    // {0} where
    this.Text("Cyberbane-Grapevine-WhatYouLeftInTheAmbulances", "What you left in {0}? The ambulances are still counting.");
    // {0} where
    this.Text("Cyberbane-Grapevine-PeopleInAreDescribingItTo", "People in {0} are describing it to each other in detail. Your name keeps coming up.");
    // {0} where
    this.Text("Cyberbane-Grapevine-YourNameCameUpInToday", "Your name came up in {0} today. Thought you should know.");
    // {0} where
    this.Text("Cyberbane-Grapevine-TheyAreTalkingAboutYouIn", "They are talking about you in {0}. Not quietly.");
    // {0} where
    this.Text("Cyberbane-Grapevine-HeardAboutWordTravelsFasterThan", "Heard about {0}. Word travels faster than you do.");
    // {0} where
    this.Text("Cyberbane-Grapevine-SomebodyInKnowsYourNameNow", "Somebody in {0} knows your name now. Make of that what you will.");
    // {0} where
    this.Text("Cyberbane-Grapevine-YourNameSDoingTheRounds", "Your name's doing the rounds in {0}. Fixers, bartenders, the lot.");
    // {0} where
    this.Text("Cyberbane-Grapevine-BodiesTurningUpInAndNobody", "Bodies turning up in {0} and nobody can say whose work it is.");
    // {0} where
    this.Text("Cyberbane-Grapevine-SomethingIsWorkingNoNameOn", "Something is working {0}. No name on it. People are nervous.");
    // {0} where
    this.Text("Cyberbane-Grapevine-HeardHasAProblemNobodyCan", "Heard {0} has a problem nobody can describe. Know anything?");
    // {0} where
    this.Text("Cyberbane-Grapevine-WhateverHappenedInNoWitnessesWalked", "Whatever happened in {0}, no witnesses walked. Street is spooked.");
    // {0} where
    this.Text("Cyberbane-Grapevine-PeopleInAreLockingTheirDoors", "People in {0} are locking their doors and not saying why.");
    this.Text("Cyberbane-Grapevine-OutThere", "out there");
    this.Text("Cyberbane-Grapevine-AcrossTown", "across town");
    // {0} from
    this.Text("Cyberbane-Grapevine-YouAreALongWayFrom", "You are a long way from {0}. Whatever happened there followed you here anyway.");
    // {0} from
    this.Text("Cyberbane-Grapevine-WordCameInFromBeforeYou", "Word came in from {0} before you did. No name on it. Still made people careful.");
    // {0} from
    this.Text("Cyberbane-Grapevine-SomethingOutOfHasPeopleHere", "Something out of {0} has people here talking. You would not know anything about it.");
    // {0} from
    this.Text("Cyberbane-Grapevine-PeopleHereHeardAboutNobodyCan", "People here heard about {0}. Nobody can say who. Welcome to the neighbourhood.");
    // {0} from
    this.Text("Cyberbane-Grapevine-TheyKnowAboutTheBossYou", "They know about the boss you put down in {0}. That story got here before you.");
    // {0} from
    this.Text("Cyberbane-Grapevine-TheBossInEverybodyHereHas", "The boss in {0}? Everybody here has heard. Not all of them are sorry.");
    // {0} from
    this.Text("Cyberbane-Grapevine-WhatYouLeftInIsBeing", "What you left in {0} is being repeated on this side of town. Word for word.");
    // {0} from
    this.Text("Cyberbane-Grapevine-TheyVeHeardAboutHereSome", "They've heard about {0} here. Some people moved their kids indoors.");
    // {0} from
    this.Text("Cyberbane-Grapevine-YourNameIsAlreadyInCirculation", "Your name is already in circulation here. Came up from {0}.");
    // {0} from
    this.Text("Cyberbane-Grapevine-YouAreKnownOnThisSide", "You are known on this side of town now. Word travelled out of {0}.");
    // {0} from
    this.Text("Cyberbane-Grapevine-HeardAboutBeforeYouEverWalked", "Heard about {0} before you ever walked in here. People notice.");
    // {0} from
    this.Text("Cyberbane-Grapevine-TheyWereTalkingAboutHereBefore", "They were talking about {0} here before you arrived. You should know that.");
  }

  // ---- Telling ---------------------------------------------------------------------------------------------
  protected func DefineTelling() -> Void {
    this.Text("Cyberbane-Telling-TheMercEverybodySTalkingAbout", "the merc everybody's talking about");
    this.Text("Cyberbane-Telling-Merc", "merc");
    this.Text("Cyberbane-Telling-Choom", "choom");
    this.Text("Cyberbane-Telling-AroundHere", "around here");
    this.Text("Cyberbane-Telling-InTheRainInTheMiddle", "in the rain, in the middle of the night");
    this.Text("Cyberbane-Telling-InThePouringRain", "in the pouring rain");
    this.Text("Cyberbane-Telling-InTheMiddleOfTheNight", "in the middle of the night");
    this.Text("Cyberbane-Telling-Somebody", "Somebody");
    // {0} gone, {1} gone
    this.Text("Cyberbane-Telling-TalkToMe", "{0}? {1}, talk to me!");
    this.Text("Cyberbane-Telling-WhereDTheyGoAnybodySee", "Where'd they go?! Anybody see them?");
    // {0} gone
    this.Text("Cyberbane-Telling-SNotAnswering", "{0}'s not answering.");
    // {0} a number
    this.Text("Cyberbane-Telling-ThatSOfUsWhereARE", "That's {0} of us! Where ARE they?!");
    this.Text("Cyberbane-Telling-ICanTSeeThemI", "I can't see them, I can't see anything!");
    // {0} gone
    this.Text("Cyberbane-Telling-TooWeNeedToGetOut", "{0} too? We need to get out of here.");
    this.Text("Cyberbane-Telling-StayTogetherBacksToTheWall", "Stay together! Backs to the wall!");
    this.Text("Cyberbane-Telling-QuietNightNobodySSaidYour", "Quiet night. Nobody's said your name.");
    // {0} worst
    this.Text("Cyberbane-Telling-Overnight", "Overnight: {0}");
    // {0} night
    this.Text("Cyberbane-Telling-BusyNightThingsTheStreetS", "Busy night: {0} things the street's talking about.");
    this.Text("Cyberbane-Telling-OneOfYourRivalsIsOut", " One of your Rivals is out looking for you.");
    // {0} hunters
    this.Text("Cyberbane-Telling-OfYourRivalsAreOutLooking", " {0} of your Rivals are out looking.");
    // {0} price
    this.Text("Cyberbane-Telling-ThereSStillOnYourHead", " There's still {0} on your head.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Telling-AreStillInOpenSeasonOn", " {0} are still in open season on you.");
    this.Text("Cyberbane-Telling-MorningBrief", "Morning brief");
    // {0} out, {1} after, {2} what the street calls V
    this.Text("Cyberbane-Telling-StaySharp", "{0}{1} Stay sharp, {2}.");
    this.Text("Cyberbane-Telling-NIGHTCITY", "NIGHT CITY");
    this.Text("Cyberbane-Telling-AGANG", "A GANG");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Telling-MERCPUTSNAMEINTHEGROUND", "MERC PUTS {0} NAME IN THE GROUND IN {1}");
    // {0} where
    this.Text("Cyberbane-Telling-NAMEDKILLERDIESIN", "NAMED KILLER DIES IN {0}");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Telling-LOSEANAMEIN", "{0} LOSE A NAME IN {1}");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Telling-LOSETHEIRBIGFISHIN", "{0} LOSE THEIR BIG FISH IN {1}");
    // {0} where
    this.Text("Cyberbane-Telling-SITDOWNTURNSBLOODBATHIN", "SIT-DOWN TURNS BLOODBATH IN {0}");
    // {0} where, {1} the gang ("the Mox")
    this.Text("Cyberbane-Telling-CHANGESHANDSMOVEIN", "{0} CHANGES HANDS: {1} MOVE IN");
    // {0} an amount of eddies
    this.Text("Cyberbane-Telling-PRICEONMERCSHEADEDDIES", "PRICE ON MERC'S HEAD: {0} EDDIES");
    // {0} a number, {1} where
    this.Text("Cyberbane-Telling-RANKBOUNTYHUNTERFOUNDDEADIN", "RANK {0} BOUNTY HUNTER FOUND DEAD IN {1}");
    this.Text("Cyberbane-Telling-NEWNUMBERONEONTHEHUNTERS", "NEW NUMBER ONE ON THE HUNTERS' BOARD");
    // {0} a number
    this.Text("Cyberbane-Telling-MERCCLIMBSTONUMBER", "MERC CLIMBS TO NUMBER {0}");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Telling-OPENSEASONENDSMERCSTILLBREATHING", "{0} OPEN SEASON ENDS: MERC STILL BREATHING");
    // {0} where, {1} the gang ("the Mox")
    this.Text("Cyberbane-Telling-GANGWARINWALKAWAYWINNERS", "GANG WAR IN {0}: {1} WALK AWAY WINNERS");
    this.Text("Cyberbane-Telling-DEADMANWALKINGKILLERBACKFROM", "DEAD MAN WALKING: KILLER BACK FROM THE GRAVE");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Telling-STARTAKESOUTARIVALS", "{0} STAR TAKES OUT A RIVAL'S NAME");
    // {0} where
    this.Text("Cyberbane-Telling-BLOODBATHIN", "BLOODBATH IN {0}");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Telling-BESTWIPEDOUTIN", "{0} BEST WIPED OUT IN {1}");
    // {0} where
    // {0} the gang ("THE MOX"), {1} where
    this.Text("Cyberbane-Telling-MERCBEATENLEFTBREATHING", "{0} PUT A MERC DOWN IN {1}, LET THEM CRAWL HOME");
    // {0} the gang ("THE MOX"), {1} where
    this.Text("Cyberbane-Telling-MERCONKNEESTO", "MERC ON THEIR KNEES TO {0} IN {1}");
    // {0} where
    this.Text("Cyberbane-Telling-BELONGSTOONEMERCNOW", "{0} BELONGS TO ONE MERC NOW");
    // {0} you
    this.Text("Cyberbane-Telling-TheyCallYou", "They call you {0}. ");
    this.Text("Cyberbane-Telling-MostOfNightCityHasNever", "Most of Night City has never heard of you, and the ones who have are still deciding what to make of it.");
    // {0} districts, listed
    this.Text("Cyberbane-Telling-YourNameIsKnownInAnd", "Your name is known in {0}, and it was not always.");
    // {0} a number
    this.Text("Cyberbane-Telling-YouHavePutOfYourRivals", " You have put {0} of your Rivals in the ground");
    // {0} a number
    this.Text("Cyberbane-Telling-AndOfTheGangsBestWith", ", and {0} of the gangs' best with them.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Telling-HateYouMoreThanAnybodyAnd", " {0} hate you more than anybody, and they have reason to.");
    this.Text("Cyberbane-Telling-OnTheHuntersBoardYouAre", " On the hunters' board you are number one, and every solo with a gun knows it.");
    // {0} a number
    this.Text("Cyberbane-Telling-OnTheHuntersBoardYouAre-2", " On the hunters' board you are number {0}.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Telling-CallYouOneOfTheirOwn", " {0} call you one of their own.");
    this.Text("Cyberbane-Telling-ForAllOfItYouLeave", " For all of it, you leave more people breathing than most would, and the street has noticed.");
    this.Text("Cyberbane-Telling-AFewStreets", "a few streets");
    this.Text("Cyberbane-Telling-YouHaveMetOnceSince", " You have met once since.");
    // {0} a number
    this.Text("Cyberbane-Telling-YouHaveMetTimesSince", " You have met {0} times since.");
    this.Text("Cyberbane-Telling-TheyGotAwayFromYouOnce", " They got away from you once.");
    // {0} a number
    this.Text("Cyberbane-Telling-TheyHaveGotAwayFromYou", " They have got away from you {0} times.");
    this.Text("Cyberbane-Telling-YouLetThemLiveOnce", " You let them live once.");
    // {0} a number
    this.Text("Cyberbane-Telling-YouHaveLetThemLiveTimes", " You have let them live {0} times.");
    this.Text("Cyberbane-Telling-TheyHavePutYouDownOnce", " They have put you down once.");
    // {0} a number
    this.Text("Cyberbane-Telling-TheyHavePutYouDownTimes", " They have put you down {0} times.");
    this.Text("Cyberbane-Telling-YouKilledThemOnceTheyCame", " You killed them once. They came back.");
    this.Text("Cyberbane-Telling-YouHumiliatedThemWhereTheyLay", " You humiliated them where they lay, and they have not forgotten.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Telling-LastSeenIn", " Last seen in {0}.");
    // {0} place
    this.Text("Cyberbane-Telling-YouPutThemDownAndWalked", "You put them down and walked away, back in {0}.");
    this.Text("Cyberbane-Telling-YouPutThemDownAndWalked-2", "You put them down and walked away.");
    // {0} where, with its own space in front (" in Kabuki"), or nothing
    this.Text("Cyberbane-Telling-TheyRanFromYouAndLived", "They ran from you{0} and lived.");
    // {0} where, with its own space in front (" in Kabuki"), or nothing
    this.Text("Cyberbane-Telling-TheyAreTheOneWhoPut", "They are the one who put you down{0}.");
    // {0} where, with its own space in front (" in Kabuki"), or nothing
    this.Text("Cyberbane-Telling-YouKilledSomebodyOfTheirsAnd", "You killed somebody of theirs{0}, and they swore on it.");
    // {0} where, with its own space in front (" in Kabuki"), or nothing
    this.Text("Cyberbane-Telling-TheyRanWithYourCrewAnd", "They ran with your crew, and turned on you{0}. They know where you sleep.");
    // {0} place
    this.Text("Cyberbane-Telling-TheyCameAfterYouForThe", "They came after you for the money, out of {0}.");
    this.Text("Cyberbane-Telling-TheyCameAfterYouForThe-2", "They came after you for the money.");
    this.Text("Cyberbane-Telling-SWORNAGAINSTYOU", "SWORN AGAINST YOU");
    this.Text("Cyberbane-Telling-HOSTILETOYOU", "HOSTILE TO YOU");
    this.Text("Cyberbane-Telling-FRIENDLYTOYOU", "FRIENDLY TO YOU");
    this.Text("Cyberbane-Telling-ALLIEDWITHYOU", "ALLIED WITH YOU");
    this.Text("Cyberbane-Telling-YOURGANG", "YOUR GANG");
  }

  // ---- Whispers --------------------------------------------------------------------------------------------
  protected func DefineWhispers() -> Void {
    this.Text("Cyberbane-Whispers-PasserBy", "Passer-by");
    this.Text("Cyberbane-Whispers-Local", "Local");
    this.Text("Cyberbane-Whispers-SomeoneNearby", "Someone nearby");
    this.Text("Cyberbane-Whispers-Ganger", "Ganger");
    this.Text("Cyberbane-Whispers-Lookout", "Lookout");
    this.Text("Cyberbane-Whispers-CrewMember", "Crew member");
    this.Text("Cyberbane-Whispers-NCPDOfficer", "NCPD Officer");
    this.Text("Cyberbane-Whispers-PatrolCop", "Patrol Cop");
    this.Text("Cyberbane-Whispers-Maelstromer", "Maelstromer");
    this.Text("Cyberbane-Whispers-TygerClaw", "Tyger Claw");
    this.Text("Cyberbane-Whispers-Valentino", "Valentino");
    this.Text("Cyberbane-Whispers-Animal", "Animal");
    this.Text("Cyberbane-Whispers-VoodooBoy", "Voodoo Boy");
    this.Text("Cyberbane-Whispers-Scav", "Scav");
    this.Text("Cyberbane-Whispers-Scrapper", "Scrapper");
    this.Text("Cyberbane-Whispers-Aldecaldo", "Aldecaldo");
    this.Text("Cyberbane-Whispers-Wraith", "Wraith");
    this.Text("Cyberbane-Whispers-ArasakaSecurity", "Arasaka Security");
    // {0} where
    this.Text("Cyberbane-Whispers-In", "in {0}");
    // {0} where
    this.Text("Cyberbane-Whispers-HeardTheyFoundARoomFull", "They found a whole room of stiffs {0}. Whole room.");
    // {0} where
    this.Text("Cyberbane-Whispers-WholeCrewWentQuietNobodyS", "A whole crew went dark {0}. Nobody's saying who did it.");
    // {0} where
    this.Text("Cyberbane-Whispers-WordIsSomebodyClearedABuilding", "Word {0} is one merc cleared out an entire building. Alone.");
    // {0} where
    this.Text("Cyberbane-Whispers-TraumaTeamWouldnTEvenGo", "Trauma wouldn't even send a team {0}. No point.");
    // {0} where
    this.Text("Cyberbane-Whispers-ScrollersAreSayingLookedLikeA", "You seen the vids from that place {0}? One shooter. Just the one.");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Whispers-TheyPutABossOfIn", "Somebody flatlined a boss of {0} {1}. Clean, too.");
    // {0} the gang ("the Mox"), capital first letter, {1} where
    this.Text("Cyberbane-Whispers-LostSomeoneWhoMattered", "{0} lost somebody big {1}. They're not taking it well.");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Whispers-HeardAreShortABoss", "Heard {0} are a boss short {1}. Bet there's a line for the chair.");
    // {0} where
    this.Text("Cyberbane-Whispers-SomebodyTookABossOffThe", "Somebody took a boss off the board {0}. Didn't even make the feeds.");
    // {0} where
    this.Text("Cyberbane-Whispers-SomethingWentDownStreetSStill", "Something big went down {0}. Ask around, you'll get ten stories.");
    // {0} where
    this.Text("Cyberbane-Whispers-YouHearAboutThatJob", "You hear about that job {0}? No? Where've you been?");
    // {0} where
    this.Text("Cyberbane-Whispers-EveryoneSTalkingAboutWhatHappened", "All anyone wants to talk about is what happened {0}.");
    // {0} where
    this.Text("Cyberbane-Whispers-FixersAreCallingItTheJob", "Fixers {0} won't shut up about it. Job of the year, they're saying.");
    // {0} the gang ("the Mox"), capital first letter, {1} where
    this.Text("Cyberbane-Whispers-AreCountingBodies", "{0} are still counting their dead {1}.");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Whispers-AnotherOneOfDown", "That's another of {0} gone {1}. I've lost count.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-NotAGoodWeekToBe", "Bad week to be {0}. Real bad.");
    // {0} the gang ("the Mox"), capital first letter, {1} where
    this.Text("Cyberbane-Whispers-ArePullingTheirPeopleOffThe", "{0} pulled everybody off the corners {1}. Spooked.");
    // {0} where
    this.Text("Cyberbane-Whispers-WordIsSomebodySBeenBusy", "Somebody's been real busy {0}, way I hear it.");
    this.Text("Cyberbane-Whispers-ThatCrew", "that crew");
    // {0} the gang's new leader
    this.Text("Cyberbane-Whispers-YouPutDownOneOfOur", "You flatlined our boss. {0} took the chair, and you're first on the list.");
    // {0} the gang's new leader
    this.Text("Cyberbane-Whispers-WeKnowWhatYouDidTo", "We know it was you. {0}'s got your name written down.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThatWasABossOfYou", "You killed a boss of {0}. There's eddies on your head now, merc.");
    this.Text("Cyberbane-Whispers-EveryOneOfUsKnowsYour", "Every one of us has your face now. Every one.");
    this.Text("Cyberbane-Whispers-YouPutDownOneOfOur-2", "You killed our boss. Crew's not letting that go.");
    this.Text("Cyberbane-Whispers-WeKnowWhatYouDidTo-2", "We know what you did. This isn't over.");
    this.Text("Cyberbane-Whispers-ThatSTheMercWhoWent", "That's the merc who went toe to toe with MaxTac. And walked off.");
    this.Text("Cyberbane-Whispers-MaxTacCameForThatOneMaxTac", "MaxTac came for 'em. MaxTac went home a few short.");
    this.Text("Cyberbane-Whispers-IVeSeenTheFootageThey", "Saw the BD. They fought MaxTac and they're still breathing. How?");
    this.Text("Cyberbane-Whispers-YouDonTSurviveMaxTacThat", "Nobody walks away from MaxTac. Well. Almost nobody.");
    this.Text("Cyberbane-Whispers-YouVePutEnoughOfUs", "You've buried enough of us. Walk, or you're next.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-RememberEveryOneTurnAround", "{0} remember every single one. Turn around.");
    this.Text("Cyberbane-Whispers-LastWarningAfterThisItS", "Last warning. Next time we don't talk.");
    this.Text("Cyberbane-Whispers-YouVeGotALotOf", "Real brave, coming round here. Go, while your legs still work.");
    this.Text("Cyberbane-Whispers-WrongStreetChoomTurnAround", "Wrong street, choom. Turn it around.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-WantYouGoneThisIsThe", "{0} want you gone. We're asking nice. Once.");
    this.Text("Cyberbane-Whispers-YouReStandingOnOurBlock", "You're on our block, gonk. Don't push it.");
    this.Text("Cyberbane-Whispers-TheseAreTheirStreetsNowNobody", "Every gang round here gets out of their way now. Every one.");
    this.Text("Cyberbane-Whispers-GangsPayToWalkThroughHere", "Gangs pay just to cross this street now. Pay them. Can you believe that?");
    this.Text("Cyberbane-Whispers-ThatSWhoRunsThisPlace", "Gangs still work the corners. They answer to that merc now, though.");
    this.Text("Cyberbane-Whispers-BusyNightForThatOneBetter", "Busy night for that one. Glad it wasn't us.");
    this.Text("Cyberbane-Whispers-StillGotTheFightOnThem", "Still wound up from a fight. Give 'em space.");
    this.Text("Cyberbane-Whispers-WhateverJustHappenedIMGlad", "Whatever that was, I'm glad I wasn't there.");
    this.Text("Cyberbane-Whispers-BloodSStillFreshOnThat", "That blood's still wet. Don't look.");
    this.Text("Cyberbane-Whispers-TheyJustDidSomethingYouCan", "They just did something. Look at their hands.");
    this.Text("Cyberbane-Whispers-WalkDonTRunJustWalk", "Walk. Don't run. Walk.");
    this.Text("Cyberbane-Whispers-SomebodySNotGoingHomeTonight", "Somebody's not coming home tonight. Bet it was them.");
    this.Text("Cyberbane-Whispers-NCPDSAllOverTheNet", "NCPD's got that face up on every screen in the city.");
    this.Text("Cyberbane-Whispers-CopsWantThatFaceIM", "Cops want 'em bad. I'm not standing anywhere near.");
    this.Text("Cyberbane-Whispers-EveryPatrolInTheDistrictS", "Every cruiser in the district's got their description.");
    this.Text("Cyberbane-Whispers-HavenTHeardThatOneS", "Haven't heard their name in days. Went quiet.");
    this.Text("Cyberbane-Whispers-ThoughtTheyDSkippedTownGuess", "Thought they'd left town. Guess not.");
    this.Text("Cyberbane-Whispers-QuietLatelyThatSWhenYou", "Been quiet lately. I don't like it when they're quiet.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-ThatSForReal", "That's {0}. No joke.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-TheyCallThatOneEarnedIt", "They call 'em {0}. Didn't get that name for nothing.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-RightThereDonTMakeA", "{0}. Right there. Don't stare, don't make it a thing.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-BigNameBleedsLikeAnybody", "{0}, huh? Big name. Bleeds same as us.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-TheyCallThatOneWeCall", "Street calls 'em {0}. We call 'em payday.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-ThatSEyesDown", "{0}. Eyes down.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-DonTThatS", "Don't. That's {0}.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-YouKnowWhoThatIsKeep", "Know who that is? {0}. Keep walking.");
    this.Text("Cyberbane-Whispers-HeardWhatThatOneLeavesBehind", "Heard what they leave behind. Cleaners charge double.");
    this.Text("Cyberbane-Whispers-ThatSTheOneWhoDoesn", "That's the one who keeps going after it's over.");
    this.Text("Cyberbane-Whispers-DonTEndUpInA", "Don't ever end up in a room with them. People come out in bags.");
    this.Text("Cyberbane-Whispers-BodiesTurnUpAndNobodySaw", "Bodies turn up, nobody saw nothing. That's their work.");
    this.Text("Cyberbane-Whispers-YouDonTSeeThatOne", "You never see 'em coming. Never.");
    this.Text("Cyberbane-Whispers-HalfTheJobsOnTheNet", "Half the hits on the net, that was them. Nobody can prove it.");
    this.Text("Cyberbane-Whispers-ThatOneDoesCleanWorkIn", "Clean work, that one. Gets in, gets out, nobody extra gets hurt.");
    this.Text("Cyberbane-Whispers-FixersLoveThatOneJobDone", "Fixers love 'em. No mess, no drama.");
    this.Text("Cyberbane-Whispers-ARealProRareTheseDays", "Real pro. Most mercs flatline before they figure out half of it.");
    this.Text("Cyberbane-Whispers-MoreChromeThanMeatOnThat", "More chrome than meat. Bet they don't even bleed red anymore.");
    this.Text("Cyberbane-Whispers-HowMuchOfThemIsEven", "How much of 'em is even left under all that? That's how psychos start, y'know.");
    this.Text("Cyberbane-Whispers-RipperdocsMustLoveThatOne", "Some ripper in Kabuki retired off that merc's chrome bills.");
    this.Text("Cyberbane-Whispers-NetrunnerFriesYouFromAcrossThe", "Netrunner. Fry you from across the street. Keep your ICE up, I'm serious.");
    this.Text("Cyberbane-Whispers-ThatOneCooksBrainsForA", "Cooks brains for a living. Watched a guy's optics pop like cheap fireworks.");
    this.Text("Cyberbane-Whispers-DonTJackInNearThat", "Don't jack in anywhere near them. Last runner who tried is still drooling in a hospital bed.");
    this.Text("Cyberbane-Whispers-SawThatOnePutAGuy", "Saw 'em drop a guy with one punch. Guy had a chrome jaw. Had.");
    this.Text("Cyberbane-Whispers-DoesnTEvenNeedAGun", "Doesn't even bother with a gun. Just hands. Scarier, honestly.");
    this.Text("Cyberbane-Whispers-FistsLikeThatWhoNeedsA", "Fists like that, bet they came up fighting in the pits.");
    this.Text("Cyberbane-Whispers-WaitIsThatReallyThemOn", "Wait. Is that... it is. On our street. I've seen them on N54.");
    this.Text("Cyberbane-Whispers-EverybodyInTheCityKnowsThat", "Whole city knows that face.");
    this.Text("Cyberbane-Whispers-IMTellingEveryoneISaw", "Gonna tell everyone I saw them. Nobody's gonna believe me.");
    this.Text("Cyberbane-Whispers-NobodyKnowsWhoThatIsThat", "Nobody knows who that is. Somehow that's worse.");
    this.Text("Cyberbane-Whispers-NoNameNoFaceOnThe", "No name, nothing on the net. People are scared of 'em anyway.");
    this.Text("Cyberbane-Whispers-ThatOneSABadDay", "One bad day and that one goes full psycho.");
    this.Text("Cyberbane-Whispers-HeardTheyShootWhoeverSIn", "Heard they shoot anyone in the way. Civvies too. Don't even care.");
    this.Text("Cyberbane-Whispers-SomebodyShouldCallMaxTacBeforeIt", "Somebody oughta call MaxTac. Not me. Somebody.");
    this.Text("Cyberbane-Whispers-LookAtTheEyesNobodyS", "Look at those eyes. Nobody home. Seen that look right before MaxTac rolls in.");
    this.Text("Cyberbane-Whispers-LeavesPeopleBreathingThinksThatMakes", "Leaves people breathing. Thinks that makes 'em a saint or something.");
    this.Text("Cyberbane-Whispers-SoftPutsPeopleToSleepInstead", "Soft. Knocks 'em out and walks away.");
    this.Text("Cyberbane-Whispers-ThatOneLeavesPeopleBreathingWeird", "Leaves 'em breathing. Weird, for a merc.");
    this.Text("Cyberbane-Whispers-GotACodeThatOneDoesn", "Got a code, that one. Only kills who's got it coming.");
    this.Text("Cyberbane-Whispers-PutMyCousinDownOnceAnd", "Put my cousin down once. He woke up with a headache, that's it.");
    this.Text("Cyberbane-Whispers-HardButFairNotManyLike", "Hard, but fair. You don't see much of that round here.");
    this.Text("Cyberbane-Whispers-LookAtThoseArmsMilitaryGrade", "Look at those arms. That's milspec. You don't get that off a street ripper.");
    this.Text("Cyberbane-Whispers-AllThatChromeOutInThe", "Chrome hanging out for everyone to see. Nobody's gonna try 'em.");
    this.Text("Cyberbane-Whispers-DonTStareAtTheChrome", "Don't stare at the chrome. They notice.");
    this.Text("Cyberbane-Whispers-ThatSNotABodyThat", "Half that body's a weapon. Probably still under warranty.");
    this.Text("Cyberbane-Whispers-SomethingHeavyUnderThatJacketMoves", "Something heavy under that jacket. Don't move like meat.");
    this.Text("Cyberbane-Whispers-DressesPlainDoesnTFoolAnyone", "Dresses plain. Doesn't fool anybody paying attention.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Whispers-EverybodyInKnowsThatFace", "Everybody in {0} knows that face.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Whispers-ThatOnePracticallyRunsNow", "Pretty much runs {0} now, that one.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Whispers-AskAnyoneInTheyLlTell", "Ask anybody in {0}. They've all got a story about 'em.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Whispers-NotFromHeardTheNameThough", "Not from {0}. Know the name, though.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Whispers-WhatSThatOneDoingIn", "The hell's that one doing in {0}?");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-HalfTheCornersRanAreEmpty", "Half the corners {0} used to run are empty now. Wonder why.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-DonTScareAnybodyRoundHere", "Nobody's scared of {0} round here anymore. Thanks to them.");
    // {0} the name of the Rival hunting V
    this.Text("Cyberbane-Whispers-SComingForYouEverybodyOn", "{0}'s coming for you. Whole block knows it.");
    // {0} the name of the Rival hunting V
    this.Text("Cyberbane-Whispers-EnjoyTheWalkHasPlansFor", "Enjoy your walk. {0}'s got plans for you.");
    // {0} the name of the Rival hunting V
    this.Text("Cyberbane-Whispers-WhenFindsYouIWantA", "When {0} catches up with you, I want a front row seat.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThatSAFriendOfYou", "That's a friend of {0}. Hear me? Friend.");
    this.Text("Cyberbane-Whispers-TreatThatOneLikeFamilyBoss", "Treat 'em like family. Boss said.");
    this.Text("Cyberbane-Whispers-OneOfOursNearEnoughAnybody", "Near enough one of ours. Anyone starts something, we end it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThatOneSAllRightBy", "That one's all right by {0}.");
    this.Text("Cyberbane-Whispers-GoodWithTheCrewThatOne", "Good with the crew. Leave 'em be.");
    this.Text("Cyberbane-Whispers-HeardTheyVeBeenDoingUs", "Heard they've done us a few favours. Nod. Don't stare.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThatOneSPutMoreOf", "That merc's buried more of {0} than the cops ever managed.");
    this.Text("Cyberbane-Whispers-EveryFuneralThisMonthThatOne", "Every funeral this month. Every one. That's them.");
    this.Text("Cyberbane-Whispers-YouKnowHowManyOfOurs", "You know how many of ours they killed? Too many.");
    this.Text("Cyberbane-Whispers-WeKnowYourFaceAllOf", "We all know your face.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Whispers-KeepWalkingYouReOnStreets", "Keep walking. These are {0} streets.");
    // {0} the gang's new leader
    this.Text("Cyberbane-Whispers-RunsThisCrewNowWantsA", "{0} runs this crew now. Wants a word.");
    // {0} the gang's new leader
    this.Text("Cyberbane-Whispers-WhenHearsYouCameByIt", "Once {0} hears you were here, it's on.");
    this.Text("Cyberbane-Whispers-DonTLookAtThemJust", "Don't look at 'em. Just don't.");
    this.Text("Cyberbane-Whispers-NobodyStartsAnythingNotWithThat", "Nobody starts nothing. Not with that one.");
    this.Text("Cyberbane-Whispers-IfTheyWantTheCornerThey", "They want the corner? Let 'em have it.");
    this.Text("Cyberbane-Whispers-ThatOneLetSomeOfOurs", "They let some of ours walk. People remember stuff like that.");
    this.Text("Cyberbane-Whispers-CouldVeFinishedMyBrotherDidn", "Could've finished my brother. Didn't. I owe 'em for that.");
    this.Text("Cyberbane-Whispers-BossPaysThatOneToStay", "Boss pays 'em to stay off our backs. Don't screw it up.");
    this.Text("Cyberbane-Whispers-WeSendThemEddiesSoThey", "We're paying them to leave us alone. That's where we're at.");
    this.Text("Cyberbane-Whispers-DonTWeReDoneAlright", "Don't. We're done, okay? We're done.");
    this.Text("Cyberbane-Whispers-ThereSHardlyAnyOfUs", "There's barely any of us left. Just leave us alone.");
    this.Text("Cyberbane-Whispers-WhateverTheBossesSaidIM", "I don't care what the bosses said. I'm not dying for this.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThatSTheOneWhoBroke", "That's who broke {0}. Nobody move.");
    this.Text("Cyberbane-Whispers-WhoSUnderTheMaskNever", "Who's under the mask? Nah. Don't wanna know.");
    this.Text("Cyberbane-Whispers-CanTSeeAFaceDon", "Can't see the face. Don't need to.");
    this.Text("Cyberbane-Whispers-MaskedUpAfterDarkThatS", "Mask on after dark. Never a good sign.");
    this.Text("Cyberbane-Whispers-MaskedUpInTheMiddleOf", "Mask on in broad daylight. Never a good sign.");
    this.Text("Cyberbane-Whispers-SomebodyWhoDoesnTWantTo", "Doesn't want to be known. Fine by me.");
    this.Text("Cyberbane-Whispers-BleedingAlreadySomebodyDidUsA", "Already bleeding? Somebody did us a favour.");
    this.Text("Cyberbane-Whispers-LookWhoSLeakingShameIf", "Look who's leaking. Be a shame if it got worse.");
    this.Text("Cyberbane-Whispers-HurtAndOnOurStreetBad", "Hurt, and on our street. Bad idea, merc.");
    this.Text("Cyberbane-Whispers-SomebodySoftenedYouUpLuckyUs", "Somebody softened you up for us. Nice.");
    this.Text("Cyberbane-Whispers-SomebodyGetThatMercToA", "Somebody get that merc to a ripper.");
    this.Text("Cyberbane-Whispers-TheyReHurtGiveThemRoom", "They're hurt. Give 'em room.");
    this.Text("Cyberbane-Whispers-StillStandingWithAllThatBlood", "All that blood and still on their feet. Respect.");
    this.Text("Cyberbane-Whispers-WhoeverDidThatToThemIs", "Whoever did that's in worse shape. Bet on it.");
    this.Text("Cyberbane-Whispers-TheyReBleedingSomebodySGoing", "They're bleeding. Somebody's gonna try their luck tonight.");
    this.Text("Cyberbane-Whispers-LookAtThatEvenLegendsLeak", "Huh. Even the big names bleed.");
    this.Text("Cyberbane-Whispers-HurtAndStillWalkingAroundBrave", "Hurt and still out walking. Brave or dumb, can't tell.");
    this.Text("Cyberbane-Whispers-DonTHelpDonTLook", "Don't help. Don't look. Walk.");
    this.Text("Cyberbane-Whispers-ThatSALotOfBlood", "That's a lot of blood for someone still standing.");
    this.Text("Cyberbane-Whispers-SmellThatCorditeSomethingJustWent", "Hear how quiet it got? Something just happened.");
    this.Text("Cyberbane-Whispers-StillShakingOffAFightThat", "Still coming down off a fight. Don't be next.");
    this.Text("Cyberbane-Whispers-HeardTheShotsAMinuteAgo", "Heard the screaming a minute ago. And now look who's walking by.");
    this.Text("Cyberbane-Whispers-WhateverThatWasItJustHappened", "Whatever it was, it just happened. Keep moving.");
    this.Text("Cyberbane-Whispers-OutWalkingAtThisHourCourse", "Out at this hour. 'Course they are.");
    this.Text("Cyberbane-Whispers-NightBelongsToPeopleLikeThat", "Nights are for people like that. Rest of us should be inside.");
    this.Text("Cyberbane-Whispers-NobodyGoodIsOutThisLate", "Nobody good's out this late. Us included.");
    this.Text("Cyberbane-Whispers-LockTheDoorWhenYouGet", "Lock your door tonight. Just saying.");
    this.Text("Cyberbane-Whispers-PouringDownAndThatOneDoesn", "Pouring down and they don't even notice.");
    this.Text("Cyberbane-Whispers-WetNightAndTheyReStill", "Acid rain and they're still out working. Jeez.");
    this.Text("Cyberbane-Whispers-RainWashesTheBloodOffThe", "Good night for rain. Washes the blood off.");
    this.Text("Cyberbane-Whispers-CanTSeeAFaceIn", "Can't see a face in this rain. Wouldn't want to.");
    this.Text("Cyberbane-Whispers-ThisIsWhereYouDidIt", "This is where you did it. To our people. And you come back?");
    this.Text("Cyberbane-Whispers-YouVeGotSomeNerveStanding", "This corner. Of all the corners. You've got nerve.");
    this.Text("Cyberbane-Whispers-WeStillHavenTWashedThis", "Street's not even clean yet. And here you are.");
    this.Text("Cyberbane-Whispers-RightHereMyFriendsRightHere", "Right here. My friends died right here. Keep walking.");
    this.Text("Cyberbane-Whispers-ThisIsWhereTheyFoundThe", "Right here's where they found the bodies.");
    this.Text("Cyberbane-Whispers-StillCanTGetTheStains", "Stains are still in the pavement. And look who's back.");
    this.Text("Cyberbane-Whispers-DonTStandThereThatS", "Don't stand there. That's where it happened.");
    this.Text("Cyberbane-Whispers-NCPDTookAWeekToBag", "Took the cops a week to bag everybody on this block. We all know who did it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Whispers-ThisIsWhereLostTheirBoss", "{0} lost their boss right here. This corner.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-StillLeaveCandlesOnThisSpot", "{0} still leave candles here.");
    this.Text("Cyberbane-Whispers-TheirBossWentDownRightThere", "Their boss died right there. And whoever did it's walking right past us.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Whispers-SentTheirBestHereTheirBest", "{0} sent their best here. Their best never left.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Whispers-ThisIsWhereHeavyHittersCame", "This is where {0} heavy hitters came to die. And look who's back for a visit.");
    this.Text("Cyberbane-Whispers-MaxTacLostOneOfTheirsRight", "MaxTac lost one of theirs right about here. Didn't believe it till I saw the scorch marks.");
    this.Text("Cyberbane-Whispers-YouKnowWhatHappenedOnThis", "MaxTac rolled up on this street once. Didn't go how MaxTac planned.");
    this.Text("Cyberbane-Whispers-MaskOrNoMaskThatS", "Mask or not, that's their car. Everybody knows that car.");
    this.Text("Cyberbane-Whispers-NiceMaskShameAboutTheRide", "Nice mask. Might wanna do something about the car.");
    this.Text("Cyberbane-Whispers-YouCanCoverYourFaceCan", "Covered the face. Forgot about the car.");
    this.Text("Cyberbane-Whispers-SameCarEveryTimeYouD", "Same car every time. Thought pros knew better.");
    this.Text("Cyberbane-Whispers-HideYourFaceAllYouWant", "Hide your face all you want. Everybody knows that gun.");
    this.Text("Cyberbane-Whispers-KnowThatPieceAnywhereOnlyOne", "I'd know that piece anywhere.");
    this.Text("Cyberbane-Whispers-TheMaskSNewTheGun", "New mask. Same gun.");
    this.Text("Cyberbane-Whispers-EverybodyOnTheBlockHasSeen", "That gun's been all over the feeds. Everybody's seen it.");
    this.Text("Cyberbane-Whispers-KabukiSGoingToBeBuzzing", "Kabuki's gonna be buzzing about this for a week.");
    this.Text("Cyberbane-Whispers-InWatsonYouReOldNews", "Watson forgets everybody by morning. Not that one.");
    this.Text("Cyberbane-Whispers-SomebodyLlBeSellingTheStory", "Give it an hour, somebody at the market'll be selling the story.");
    this.Text("Cyberbane-Whispers-KeepItDownThisIsJapantown", "Keep it down. This is Westbrook, not Watson.");
    this.Text("Cyberbane-Whispers-FolksRoundHerePayGoodMoney", "People pay good money to live where they don't see this.");
    this.Text("Cyberbane-Whispers-CharterHillDoesnTNeedThis", "Westbrook doesn't need this. Take it somewhere else.");
    this.Text("Cyberbane-Whispers-DonTLookCorpoRuleNumber", "Don't look. You didn't see anything. That's how it works up here.");
    this.Text("Cyberbane-Whispers-SomebodyCallBuildingSecurityActuallyDon", "Somebody call security. Actually... don't.");
    this.Text("Cyberbane-Whispers-NotInFrontOfTheArasaka", "Not in front of the towers, please. People are watching.");
    this.Text("Cyberbane-Whispers-MyAbuelaWarnedMeAboutPeople", "My abuela warned me about people like that.");
    this.Text("Cyberbane-Whispers-InHeywoodWeRememberFacesThat", "Heywood remembers faces. Hard to forget that one.");
    this.Text("Cyberbane-Whispers-TheValentinosHearEverythingThatHappens", "Valentinos hear everything on this street. Everything.");
    this.Text("Cyberbane-Whispers-WorkingFolksDonTNeedThis", "We work for a living round here. We don't need this.");
    this.Text("Cyberbane-Whispers-ArroyoSSeenWorseNotMuch", "Santo Domingo's seen worse. Not a lot worse.");
    this.Text("Cyberbane-Whispers-KeepWalkingWeVeGotShifts", "Keep it moving. Some of us got shifts.");
    this.Text("Cyberbane-Whispers-PacificaSSeenItAllStill", "Pacifica's seen everything. Never seen that one before.");
    this.Text("Cyberbane-Whispers-NobodyCallsTheCopsInPacifica", "No point calling the cops in Pacifica. They don't come.");
    this.Text("Cyberbane-Whispers-VoodooBoysLlKnowAboutThis", "Voodoo Boys'll know about this before it's even over.");
    this.Text("Cyberbane-Whispers-BarghestWillKnowAboutThisBefore", "Barghest'll hear about this before you can blink.");
    this.Text("Cyberbane-Whispers-InDogtownYouDonTStare", "Dogtown rule: don't stare.");
    this.Text("Cyberbane-Whispers-HansenSPeopleAreAlwaysWatching", "Somebody in Dogtown is always watching. Always.");
    this.Text("Cyberbane-Whispers-ScrappersLlHaveThatStrippedAnd", "Scrappers'll have that stripped and sold by morning.");
    this.Text("Cyberbane-Whispers-LongWayFromTheCityTo", "Long way out to run into somebody like that.");
    this.Text("Cyberbane-Whispers-OutHereYouHearAName", "Out here you hear a name once, you don't forget it.");
    this.Text("Cyberbane-Whispers-ClansLlBeTalkingAboutThis", "Clans'll be talking about this round the fire tonight.");
    this.Text("Cyberbane-Whispers-NowThatSAMercWorth", "Now that's a merc worth knowing. Bet the Afterlife's got a drink named after 'em.");
    this.Text("Cyberbane-Whispers-SolidNoMessNoNoise", "Solid. No mess. Fixers keep that one on speed dial.");
    this.Text("Cyberbane-Whispers-IDTakeThatOneOn", "I'd work a job with 'em any day. Their crews come home in one piece.");
    this.Text("Cyberbane-Whispers-IfYouNeedSomethingDoingThat", "Need something done? That's who you call.");
    this.Text("Cyberbane-Whispers-YouVeGotSomeNerveShowing", "You've got some nerve showing your face round here.");
    this.Text("Cyberbane-Whispers-LookWhoCrawledOntoOurStreet", "Look what crawled onto our street.");
    this.Text("Cyberbane-Whispers-KeepWalkingYouReNotWelcome", "Keep walking. You know you're not welcome.");
    this.Text("Cyberbane-Whispers-OneDayYouLlBeSomewhere", "One day you won't have people around. Then we'll talk.");
    this.Text("Cyberbane-Whispers-DonTStareChoomJustKeep", "Don't stare, choom. Keep walking.");
    this.Text("Cyberbane-Whispers-EyesDownKeepMoving", "Eyes down. Keep moving.");
    this.Text("Cyberbane-Whispers-IMNotGettingInvolvedNeither", "I'm not getting involved. You shouldn't either.");
    this.Text("Cyberbane-Whispers-WhateverThatOneWantsLetThem", "Whatever they want, give it to 'em.");
    this.Text("Cyberbane-TitleLore-CYBERBANE0", "Gangs tell their kids about that one now. Like a ghost story, except the ghost has a gun.");
    this.Text("Cyberbane-TitleLore-CYBERBANE1", "Every gang in the city has the same name at the top of its list. Nobody wants to be the one who crosses it off.");
    this.Text("Cyberbane-TitleLore-CYBERBANE2", "They say the city made that one. Wrong. That one's remaking the city.");
    this.Text("Cyberbane-TitleLore-LIVING_LEGEND0", "My old man used to talk about Johnny Silverhand like that. Now there's a new name.");
    this.Text("Cyberbane-TitleLore-LIVING_LEGEND1", "Half the stories they tell about that one can't be true. The other half are worse.");
    this.Text("Cyberbane-TitleLore-LIVING_LEGEND2", "Somebody'll be selling braindances of that one's jobs for years. Mark my words.");
    this.Text("Cyberbane-TitleLore-PEOPLES_MERC0", "Paid my landlord's goons a visit once, that one did. Never touched a civvie. Never.");
    this.Text("Cyberbane-TitleLore-PEOPLES_MERC1", "Cops take a week to come. That one comes when it counts.");
    this.Text("Cyberbane-TitleLore-PEOPLES_MERC2", "Not many mercs remember the rest of us live here too. That one does.");
    this.Text("Cyberbane-TitleLore-FACTION_NIGHTMARE0", "There's a gang in this city that checks under the bed for that one.");
    this.Text("Cyberbane-TitleLore-FACTION_NIGHTMARE1", "One gang's whole year went wrong because of that face. Nobody over there sleeps right.");
    this.Text("Cyberbane-TitleLore-FACTION_NIGHTMARE2", "You know you're somebody when a whole crew changes its routes to stay out of your way.");
    this.Text("Cyberbane-TitleLore-FACTION_FRIEND0", "That one's got friends with colours. The kind who return favours with interest.");
    this.Text("Cyberbane-TitleLore-FACTION_FRIEND1", "Gang looks after that one like blood. Don't make it your problem.");
    this.Text("Cyberbane-TitleLore-FACTION_FRIEND2", "Walks through their turf like it's home. Because to them it is.");
    this.Text("Cyberbane-TitleLore-BUTCHER_OF0", "They had to bring in a cleaning crew after that one. Two days of scrubbing.");
    this.Text("Cyberbane-TitleLore-BUTCHER_OF1", "The ripperdocs round here stopped trying to save the ones that one leaves.");
    this.Text("Cyberbane-TitleLore-BUTCHER_OF2", "There's a block that still smells of it. Nobody walks past at night.");
    this.Text("Cyberbane-TitleLore-GHOST_OF0", "Bodies with no story. No shots, no witnesses, no footage. That's the signature.");
    this.Text("Cyberbane-TitleLore-GHOST_OF1", "You never hear that one. That's why the gangs keep their lights on.");
    this.Text("Cyberbane-TitleLore-GHOST_OF2", "Cameras loop, doors open, people stop breathing. And nobody saw a thing.");
    this.Text("Cyberbane-TitleLore-RIVAL_BREAKER0", "Every named shooter who went after that one is a story now. Past tense.");
    this.Text("Cyberbane-TitleLore-RIVAL_BREAKER1", "Making a name off that one's a career choice. A short one.");
    this.Text("Cyberbane-TitleLore-RIVAL_BREAKER2", "Fixers stopped selling contracts on that one. Bad for repeat business.");
    this.Text("Cyberbane-TitleLore-DISTRICT_PROBLEM0", "This district had problems before. Now it's got one problem, and it's that one.");
    this.Text("Cyberbane-TitleLore-DISTRICT_PROBLEM1", "Gangs here used to fight each other. Now they just pray that one leaves.");
    this.Text("Cyberbane-TitleLore-DISTRICT_PROBLEM2", "NCPD files that one under weather. Can't stop it, can only wait it out.");
    this.Text("Cyberbane-TitleLore-CHROME_SAINT0", "How is that one still human? That much chrome should've fried their head years ago.");
    this.Text("Cyberbane-TitleLore-CHROME_SAINT1", "Ripperdocs whisper about that body like it's scripture. Every slot filled and still sane.");
    this.Text("Cyberbane-TitleLore-CHROME_SAINT2", "My cousin went psycho on half that chrome. That one walks around like it's nothing.");
    this.Text("Cyberbane-TitleLore-GLITCH0", "ICE doesn't stop that one. It just tells them which door to use.");
    this.Text("Cyberbane-TitleLore-GLITCH1", "Saw a guy's optics go white mid-sentence. Then the whole floor went dark. That one was across the street.");
    this.Text("Cyberbane-TitleLore-GLITCH2", "Netrunners in this city put that one's handle on their walls. Next to the Blackwall warnings.");
    this.Text("Cyberbane-TitleLore-FIST0", "Doesn't carry a gun because a gun would slow them down.");
    this.Text("Cyberbane-TitleLore-FIST1", "That one broke a guy's chrome jaw with a bare hand. The guy bought a new face. Still won't talk about it.");
    this.Text("Cyberbane-TitleLore-FIST2", "Fights like the old pit days in Kabuki. Before the chrome made everybody lazy.");
    this.Text("Cyberbane-TitleLore-PSYCHO_WHISPERER0", "Talked a cyberpsycho down once. Walked right up to it. MaxTac still can't believe it.");
    this.Text("Cyberbane-TitleLore-PSYCHO_WHISPERER1", "Some people put psychos down. That one brings them back.");
    this.Text("Cyberbane-TitleLore-PSYCHO_WHISPERER2", "There's a woman alive in Kabuki today because that one didn't pull the trigger.");
    this.Text("Cyberbane-TitleLore-PSYCHO_HUNTER0", "MaxTac's got competition. That one keeps a list of psychos and works through it.");
    this.Text("Cyberbane-TitleLore-PSYCHO_HUNTER1", "Every time a psycho turns up on the scrollers, people wonder if that one's already on the way.");
    this.Text("Cyberbane-TitleLore-PSYCHO_HUNTER2", "Hunting cyberpsychos for fun. Says a lot about what's left of their nerves.");
    this.Text("Cyberbane-TitleLore-UNTOUCHABLE0", "Seen whole crews empty their mags at that one. Not a scratch.");
    this.Text("Cyberbane-TitleLore-UNTOUCHABLE1", "They say bullets go around that one. Gangs pray to the wrong saints.");
    this.Text("Cyberbane-TitleLore-UNTOUCHABLE2", "You don't win against that one. You just survive, if you're quick about leaving.");
    this.Text("Cyberbane-TitleLore-RED_TIDE0", "When that one shows up, the street turns red and the gutters run for days.");
    this.Text("Cyberbane-TitleLore-RED_TIDE1", "Somebody counted the bodies from one of that one's nights. Then stopped counting.");
    this.Text("Cyberbane-TitleLore-RED_TIDE2", "N54 ran the footage without sound. Didn't need it.");
    this.Text("Cyberbane-TitleLore-MAXTAC_PROBLEM0", "MaxTac sends its best for people like that. And that one sent them back.");
    this.Text("Cyberbane-TitleLore-MAXTAC_PROBLEM1", "There's a file at MaxTac with that one's face on it. Marked: do not engage alone.");
    this.Text("Cyberbane-TitleLore-MAXTAC_PROBLEM2", "Psycho squad's scared of exactly one merc. Guess which.");
    this.Text("Cyberbane-TitleLore-MERCIFUL0", "Leaves them breathing. Every time. In this city that's practically a religion.");
    this.Text("Cyberbane-TitleLore-MERCIFUL1", "Woke up in an alley once, everything still attached. That one's work. Never forgot it.");
    this.Text("Cyberbane-TitleLore-MERCIFUL2", "Could kill anyone in this street. Chooses not to. That's scarier, if you think about it.");
    this.Text("Cyberbane-TitleLore-KONPEKI_GHOST0", "Word is that one walked out of Konpeki Plaza. Nobody walks out of Konpeki Plaza.");
    this.Text("Cyberbane-TitleLore-KONPEKI_GHOST1", "Arasaka scrubbed every camera from that night. Except the rumours.");
    this.Text("Cyberbane-TitleLore-KONPEKI_GHOST2", "Some job that was. Saburo's dead and the merc who was there is buying noodles on our street.");
    this.Text("Cyberbane-TitleLore-LANDLORD0", "Shopkeepers here pay that one on time. Nobody's ever had to ask twice.");
    this.Text("Cyberbane-TitleLore-LANDLORD1", "Owns half the block without owning a single building. That's real power.");
    this.Text("Cyberbane-TitleLore-LANDLORD2", "Rent goes up when that one's in a mood. Best keep them happy.");
    this.Text("Cyberbane-TitleLore-MERC_FROM0", "Local kid made good. Or made something, anyway.");
    this.Text("Cyberbane-TitleLore-MERC_FROM1", "Grew up round here, they say. Remembers which doors to knock on.");
    this.Text("Cyberbane-TitleLore-MERC_FROM2", "This neighbourhood's merc. We don't call anyone else.");
    this.Text("Cyberbane-TitleLore-NUMBER_ONE0", "Top of the board. Every hunter in the city wants that spot and that one won't give it up.");
    this.Text("Cyberbane-TitleLore-NUMBER_ONE1", "The best killers in Night City work their way up a list. That one's the name at the end of it.");
    this.Text("Cyberbane-TitleLore-NUMBER_ONE2", "Hunters drink to that one. Mostly at the funerals.");
    this.Text("Cyberbane-TitleLore-WARLORD0", "Runs streets like a general. The gangs just follow orders now.");
    this.Text("Cyberbane-TitleLore-WARLORD1", "There's an army behind that one. Not a crew. An army.");
    this.Text("Cyberbane-TitleLore-WARLORD2", "Drew a line on a map and the gangs stayed behind it. That's how it starts.");
    this.Text("Cyberbane-TitleLore-SEASON_SURVIVOR0", "A gang declared open season on that one. The gang's the one in mourning now.");
    this.Text("Cyberbane-TitleLore-SEASON_SURVIVOR1", "Whole crew hunted that one for a day straight. That one's still here. Most of the crew isn't.");
    this.Text("Cyberbane-TitleLore-SEASON_SURVIVOR2", "Survived a gang throwing everything at them. Now the gang won't even say the name.");
    this.Text("Cyberbane-TitleLore-PARTY_CRASHER0", "Every time a gang throws a party, somebody checks the door for that one.");
    this.Text("Cyberbane-TitleLore-PARTY_CRASHER1", "Crashed a gang's funeral, I heard. Left with more mourners than they came with.");
    this.Text("Cyberbane-TitleLore-PARTY_CRASHER2", "No meeting's safe. No deal, no wake, nothing. That one turns up and it's over.");
    this.Text("Cyberbane-TitleLore-TROPHY_HUNTER0", "Keeps something from every name they put down. Somebody saw the collection.");
    this.Text("Cyberbane-TitleLore-TROPHY_HUNTER1", "Wears a dead Rival's gear like a souvenir. Nobody's asking for it back.");
    this.Text("Cyberbane-TitleLore-TROPHY_HUNTER2", "Hunters take bounties. That one takes trophies.");
    this.Text("Cyberbane-TitleLore-MADE0", "Wears their colours now. Made it official, the way the old crews do.");
    this.Text("Cyberbane-TitleLore-MADE1", "One of theirs, inside and out. The gang would burn the city for that one.");
    this.Text("Cyberbane-TitleLore-MADE2", "Earned the ink the hard way. Nobody's laughing at the jacket.");
    this.Text("Cyberbane-TitleLore-KINGPIN0", "Corners all over the city send money to one person now. Guess who.");
    this.Text("Cyberbane-TitleLore-KINGPIN1", "Three districts and counting. The fixers have started calling first.");
    this.Text("Cyberbane-TitleLore-KINGPIN2", "Used to be gangs and mercs. Now there's that one's people, and everybody else.");
    this.Text("Cyberbane-TitleLore-CONQUEROR0", "Went to war with a gang and won. Then did it again. Then again.");
    this.Text("Cyberbane-TitleLore-CONQUEROR1", "Gangs that went to war with that one are history lessons now.");
    this.Text("Cyberbane-TitleLore-CONQUEROR2", "Wars used to drag on for years in this city. That one finishes them.");
    this.Text("Cyberbane-TitleLore-FAMILY_HEAD0", "That one's crew is a gang now. A real one, with a name people whisper.");
    this.Text("Cyberbane-TitleLore-FAMILY_HEAD1", "Started with a couple of strays. Now there's a family, and that one's at the head of the table.");
    this.Text("Cyberbane-TitleLore-FAMILY_HEAD2", "Their people would die for them. That's rarer than chrome in this city.");
    this.Text("Cyberbane-TitleLore-KINGMAKER0", "Picks who runs a block and the block listens. Kings answer to that one.");
    this.Text("Cyberbane-TitleLore-KINGMAKER1", "Their lieutenants run the streets. That one runs the lieutenants.");
    this.Text("Cyberbane-TitleLore-KINGMAKER2", "Put a nobody in charge of a district and the district thanked them for it.");
    this.Text("Cyberbane-TitleLore-TURNCOAT0", "Shook a gang's hand one day and burned their streets the next. Never trust that smile.");
    this.Text("Cyberbane-TitleLore-TURNCOAT1", "Stabbed their own friends in the back for some corners. Watch yours.");
    this.Text("Cyberbane-TitleLore-TURNCOAT2", "Gangs remember a betrayal longer than a killing. That one's got a long memory waiting for them.");
    this.Text("Cyberbane-TitleLore-BLOOD_THICKER0", "Their crew looks at them like family. Real family, not the kind you're stuck with.");
    this.Text("Cyberbane-TitleLore-BLOOD_THICKER1", "Saw one of their people take a bullet meant for them. Didn't even hesitate.");
    this.Text("Cyberbane-TitleLore-BLOOD_THICKER2", "Most bosses buy loyalty. That one earned it, one drink at a time.");
    this.Text("Cyberbane-TitleLore-IRON_HAND0", "Rules that crew with a fist. They're loyal, but you can see they're scared.");
    this.Text("Cyberbane-TitleLore-IRON_HAND1", "One of their own people talked back once. Hasn't talked since.");
    this.Text("Cyberbane-TitleLore-IRON_HAND2", "Fear keeps a crew together. Until it doesn't. Somebody tell that one.");
    this.Text("Cyberbane-TitleLore-ONE_ROOF0", "Their whole crew lives under one roof now. Like the old families in Heywood.");
    this.Text("Cyberbane-TitleLore-ONE_ROOF1", "Lights on at all hours at their place. Somebody's always home, and armed.");
    this.Text("Cyberbane-TitleLore-ONE_ROOF2", "Rob that building? You'd be robbing a whole gang's living room.");
  }

  // ---- Allies ----------------------------------------------------------------------------------------------
  protected func DefineAllies() -> Void {
    this.Text("Cyberbane-Allies-RansomYourPeopleCanHaveYou", "[Ransom] Your people can have you back. For a price.");
    this.Text("Cyberbane-Allies-FateWhatHappensToYou", "[Hands up] Let's talk about what happens to you.");
    this.Text("Cyberbane-Allies-FateAnswer1", "Whatever you want. Just... don't kill me.");
    this.Text("Cyberbane-Allies-FateAnswer2", "Okay, okay! What do you want from me?");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Allies-HandOverWillWantAWord", "[Hand over] {0} will want a word with you.");
    this.Text("Cyberbane-Allies-WatchMyBackSomeOfYours", "[Watch my back for a while] Need your help.");
    this.Text("Cyberbane-Allies-QuitTheGangIMOut", "[Quit the gang] Right, I'm out.");
    this.Text("Cyberbane-Allies-JoinTellThemYesIM", "[Join] Hell yeah, I'm in!");
    // {0} the gang ("the Mox"), {1} the district ("Kabuki")
    this.Text("Cyberbane-Allies-LieIfAskILeftFor", "[Lie] If {0} ask, I left for {1}.");
    this.Text("Cyberbane-Allies-WelcomeToTheFamilyDonT", "Welcome to the family. Don't make us regret it.");
    this.Text("Cyberbane-Allies-YouReOneOfUsNow", "You're one of us now. Act like it.");
    this.Text("Cyberbane-Allies-JustLikeThatFineDonT", "Just like that? Fine. Don't come crying to us.");
    this.Text("Cyberbane-Allies-OutSOutNobodyHereOwes", "Out's out. Nobody here owes you anything now.");
    this.Text("Cyberbane-Allies-NotNowEverybodySBusy", "Not now. Everybody's busy.");
    this.Text("Cyberbane-Allies-CanTSpareAnybodyRightNow", "Can't spare anybody right now.");
    this.Text("Cyberbane-Allies-NobodyCanGetHereTryAgain", "Nobody can get here. Try again later.");
    // {0} here, {1} you
    this.Text("Cyberbane-Allies-OneOfOursIsOnThe", "One of ours is on the way to {0}. Keep them breathing, {1}.");
    // {0} sent, {1} here
    this.Text("Cyberbane-Allies-OfOursAreOnTheirWay", "{0} of ours are on their way to {1}. Bring them back in one piece.");
    // {0} you, {1} sent
    this.Text("Cyberbane-Allies-ForYouOfOursTheyLl", "For you, {0}? {1} of ours. They'll stick with you for an hour. Don't waste them.");
    this.Text("Cyberbane-Allies-TimeSUpWeReHeading", "Time's up. We're heading back.");
    this.Text("Cyberbane-Allies-ThisIsnTOurPartOf", "This isn't our part of town. We're going home.");
    this.Text("Cyberbane-Allies-LostYouWeLlCatchUp", "Lost you. We'll catch up some other time.");
    this.Text("Cyberbane-Allies-LooksLikeYouVeGotBusiness", "Looks like you've got business. We'll leave you to it.");
    this.Text("Cyberbane-Allies-YouShotOneOfUsWe", "You shot one of us. We're done here.");
    this.Text("Cyberbane-Allies-YouReNotOneOfOurs", "You're not one of ours any more. You know why.");
    this.Text("Cyberbane-Allies-YouVeBledForUs", "You've bled for us");
    this.Text("Cyberbane-Allies-YouVeDoneRightByUs", "You've done right by us");
    // {0} deed, {1} what the street calls V
    this.Text("Cyberbane-Allies-MoreThanOnceWantToBe", "{0}, {1}, more than once. Want to be one of ours? Say so to any of us on the street.");
    this.Text("Cyberbane-Allies-YouDidWhatWeAskedThat", "You did what we asked. That's what family does.");
    this.Text("Cyberbane-Allies-WeAskedYouDidnTCome", "We asked, you didn't come through. People are noticing.");
    // {0} what the street calls V, {1} the gang ("the Mox")
    this.Text("Cyberbane-Allies-FamilyBusinessAreGettingComfortablePut", "Family business, {0}: {1} are getting comfortable. Put down five of them this week, dead or out cold. We'll know.");
    // {0} the district ("Kabuki"), {1} amount
    this.Text("Cyberbane-Allies-WeHearYouVeGotOne", "We hear you've got one of ours in {0}. {1} eddies, you say? We'll see.");
    // {0} amount, {1} what the street calls V
    this.Text("Cyberbane-Allies-ForOneOfOursYouVe", "{0} for one of ours. You've got some nerve, {1}. Give us a minute.");
    this.Text("Cyberbane-Allies-TheyLlPayTheyDBetter", "They'll pay. They'd better pay.");
    this.Text("Cyberbane-Allies-YouThinkTheyCareEnoughTo", "You think they care enough to pay? ...They'd better.");
    // {0} the gang  as an owner ("the Mox's"), capital first letter
    this.Text("Cyberbane-Allies-DropTheRansom", "{0} drop: the ransom");
    this.Text("Cyberbane-Allies-AFewBlocksOver", "a few blocks over");
    // {0} amount, {1} place
    this.Text("Cyberbane-Allies-EbLeftAtOurDropIn", "{0} eddies, left at our drop in {1}. Let them walk first. Come alone.");
    // {0} amount
    this.Text("Cyberbane-Allies-EbNowLetThemWalkAnd", "{0} eddies. Now let them walk, and we never did business.");
    this.Text("Cyberbane-Allies-WeDonTPayForOur", "We don't pay for our people. We come and get them.");
    this.Text("Cyberbane-Allies-WeLlTakeItFromHere", "We'll take it from here. Good doing business.");
    this.Text("Cyberbane-Allies-NoNoNotThemAnybodyBut", "No. No, not them, anybody but them...");
    this.Text("Cyberbane-Allies-YouReHandingMeToTHEM", "You're handing me to THEM? You're worse than they say.");
    this.Text("Cyberbane-Allies-WhoDIEvenTell", "Who'd I even tell?");
    // {0} why they are away, in a word, {1} the gang ("the Mox")
    this.Text("Cyberbane-Allies-GoneToGotItThatS", "Gone to {0}. Got it. That's what {1} will hear.");
    // {0} the district ("Kabuki"), {1} why they are away, in a word
    this.Text("Cyberbane-Allies-SureYouWereNeverInLeft", "Sure. You were never in {0}. Left for {1}, I'll tell them.");
    this.Text("Cyberbane-Allies-FunnyPrettySureTheyLlPay", "Funny. Pretty sure they'll pay more for where you really are.");
    this.Text("Cyberbane-Allies-SureSureHeyIKnowWho", "Sure, sure. ...Hey, I know who'd love to hear from me.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Allies-SomebodyIn", "somebody in {0}");
    this.Text("Cyberbane-Allies-OneTipLeft", ", one tip left");
    // {0} tips
    this.Text("Cyberbane-Allies-TipsLeft", ", {0} tips left");
    // {0} out
    this.Text("Cyberbane-Allies-YourInformants", "Your informants: {0}.");
    this.Text("Cyberbane-Allies-YourInformant", "Your informant");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Allies-TheyKnowKnowIVeBeen", "They know. {0} know I've been talking to you. They're coming for me in the next few hours, and I'll run your way. If you want me alive, be ready.");
    this.Text("Cyberbane-Allies-CrewSergeant", "Crew sergeant");
    // {0} a number, {1} what the street calls V
    this.Text("Cyberbane-Allies-HoldItNobodyShootOfUs", "Hold it! Nobody shoot. {0} of us and one of you, {1}. Let's hear what you've got to say.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Allies-EasyTalkFirstThenWeLl", "Easy. {0} talk first. Then we'll see.");
    this.Text("Cyberbane-Allies-HoldYourFireIWantTo", "Hold your fire! I want to hear this before we start.");
    // {0} price
    this.Text("Cyberbane-Allies-PayEbAndYouTellThem", "[Pay {0} eddies: you never found me] I'll make it worth your while.");
    this.Text("Cyberbane-Allies-ThreatenWalkAwayWhileYouStill", "[Threaten] Walk away. Do it while you still can.");
    this.Text("Cyberbane-Allies-DrawTalkSOver", "[Draw] I'ma fucking destroy you.");
    this.Text("Cyberbane-Allies-PleasureWeNeverSawYou", "Pleasure. We never saw you.");
    this.Text("Cyberbane-Allies-MoneyTalksBoysWeReDone", "Money talks. Boys, we're done here.");
    this.Text("Cyberbane-Allies-YouCanTCoverThatYour", "You can't cover that. Your loss.");
    this.Text("Cyberbane-Allies-NotWorthItWeReOut", "...Not worth it. We're out.");
    this.Text("Cyberbane-Allies-FineFINENobodySPayingUs", "Fine. FINE. Nobody's paying us enough for this.");
    this.Text("Cyberbane-Allies-BigWordsLightThemUp", "Big words. Light them up!");
    this.Text("Cyberbane-Allies-IsThatAThreatTakeThem", "Is that a threat? Take them!");
    this.Text("Cyberbane-Allies-YourCall", "Your call.");
    this.Text("Cyberbane-Allies-Family", "family");
    // {0} you
    this.Text("Cyberbane-Allies-HeyGoodToSeeYou", "Hey, {0}. Good to see you.");
    this.Text("Cyberbane-Allies-ThatSOneOfOursMake", "That's one of ours. Make room.");
    this.Text("Cyberbane-Allies-AnybodyBotheringYouRoundHereYou", "Anybody bothering you round here, you tell us.");
    // {0} you
    this.Text("Cyberbane-Allies-LookingSharp", "Looking sharp, {0}.");

    // ---- In the gang (Reactions/GangRank.reds) ----
    // The ranks, in lower case: used inside sentences, and in capitals on the Hub's cards.
    this.Text("Cyberbane-GangRank-Prospect", "prospect");
    this.Text("Cyberbane-GangRank-Soldier", "soldier");
    this.Text("Cyberbane-GangRank-Lieutenant", "lieutenant");
    this.Text("Cyberbane-GangRank-RightHand", "right hand");
    // Each gang's one rule, as they say it: a whole sentence. {0} a district's name
    this.Text("Cyberbane-GangRank-RuleGuards", "Nobody hurts the people of {0}.");
    this.Text("Cyberbane-GangRank-RuleSurrender", "Nobody shoots someone with their hands up.");
    this.Text("Cyberbane-GangRank-RuleDeals", "Nobody makes deals with our enemies.");
    // A text just after V joins. {0} the rule, a whole sentence
    this.Text("Cyberbane-GangRank-RuleTold", "You start as a prospect. Earn the rest. One rule: {0} Break it once and you get a warning. Twice and you're out.");
    // {0} the rule, a whole sentence
    this.Text("Cyberbane-GangRank-RuleWarn", "{0} You knew that. This is your one warning.");
    this.Text("Cyberbane-GangRank-RuleOut", "We warned you once. You're not one of us anymore.");
    this.Text("Cyberbane-GangRank-OwnKilledWarn", "You put down one of ours, and people saw it. Once is a mistake. Twice is a choice.");
    this.Text("Cyberbane-GangRank-Betrayed", "You were one of us, and you turned on us. Every one of ours knows your face now.");
    // {0} eddies
    this.Text("Cyberbane-GangRank-DuesPaid", "Dues for the week: {0} eddies. Taken. Family pays its way.");
    // {0} eddies
    this.Text("Cyberbane-GangRank-DuesWarn", "Dues were {0} eddies, and you came up short. Don't let it happen twice.");
    this.Text("Cyberbane-GangRank-DuesOut", "Short on dues again. We're done carrying you.");
    // Promotions: texts from the gang.
    this.Text("Cyberbane-GangRank-UpSoldier", "You've done right by us. You're a soldier now, not a prospect.");
    this.Text("Cyberbane-GangRank-UpLieutenant", "Lieutenant. People answer to you now. Don't make us regret it.");
    // The same, when a gathering is thrown for it (that comes as its own message, with the place)
    this.Text("Cyberbane-GangRank-UpLieutenantParty", "Lieutenant. People answer to you now. The family will want to drink to that.");
    this.Text("Cyberbane-GangRank-UpRightHand", "Right hand. Nobody stands closer to the top than you. If the chair is ever fought over, your word settles it.");
    // Added after a promotion text when some of V's crew came from that gang
    this.Text("Cyberbane-GangRank-UpCrew", "The ones of ours who ride with you move up too.");
    // History rows. {0} the gang {1} a rank
    this.Text("Cyberbane-GangRank-LogRankUp", "{0} made you their {1}.");
    // {0} the gang
    this.Text("Cyberbane-GangRank-LogWarned", "{0} warned you about their rule.");
    // {0} the gang
    this.Text("Cyberbane-GangRank-LogBetrayed", "You turned on {0}.");
    // {0} eddies {1} the gang
    this.Text("Cyberbane-GangRank-LogDues", "You paid {0} eddies in dues to {1}.");
    // The Hub's gang cards. {0} a rank, in capitals
    this.Text("Cyberbane-GangRank-WebMember", "ONE OF THEM: {0}");
    this.Text("Cyberbane-GangRank-WebTraitor", "TRAITOR");
    // A crew member's file: one of V's crew who came from V's gang. {0} the gang {1} a rank (prospect, soldier or lieutenant)
    this.Text("Cyberbane-GangRank-CrewStands", "{0} count them a {1}, rising with you.\n");
    // The Telling. Starts with a space. {0} the gang {1} a rank
    this.Text("Cyberbane-GangRank-TellingRank", " {0} call you their {1}.");
    // Street talk: V, their right hand, names who takes the gang's chair while two fight over it. {0} a Rival's name
    this.Text("Cyberbane-GangRank-BackClaimant", "[Name who leads] {0}. Tell them it's settled.");
    // {0} a Rival's name
    this.Text("Cyberbane-GangRank-BackSaid", "{0} it is, then. Coming from you, nobody argues.");
    this.Text("Cyberbane-GangRank-BackTooLate", "That's already settled. You're late.");
    // The law (Model/Law.reds): NCPD officers, once NCPD counts V Friendly or better.
    // An officer's hello.
    this.Text("Cyberbane-Law-GreetOweYou", "Merc. The precinct owes you one. Don't make me regret saying it.");
    this.Text("Cyberbane-Law-GreetHeardAboutYou", "Heard what you did out there. Saved us a lot of paperwork.");
    this.Text("Cyberbane-Law-GreetKeepItUp", "Keep doing our job for us, nobody at the precinct's going to complain.");
    // V asks an officer about a Rival. {0} a Rival's name (twice)
    this.Text("Cyberbane-Law-AskRival", "[Ask about {0}] You hear anything on {0}? Off the record.");
    // Said before where the Rival is lying low (Cyberbane-TalkTopics-SHoledUp and the like).
    this.Text("Cyberbane-Law-TipOffTheRecord", "Off the record, since you've done us a few favours.");
    this.Text("Cyberbane-Law-TipNothing", "Nothing worth passing on today. Ask me another time.");
    // On screen, a few seconds after V brings a Rival down. {0} eddies {1} the Rival's name
    this.Text("Cyberbane-Law-BountyPaid", "NCPD paid the bounty on {1}: {0} eddies.");
    // History. {0} eddies
    this.Text("Cyberbane-Law-LogBounty", "NCPD paid you a {0}-eddie bounty on a Rival you brought down.");
    // {0} a Rival's name; LogTipNoName when that Rival is long gone
    this.Text("Cyberbane-Law-LogTip", "An officer who owes you said where {0} was lying low.");
    this.Text("Cyberbane-Law-LogTipNoName", "An officer who owes you said where a Rival was lying low.");
  }

  // ---- CombatFlee ------------------------------------------------------------------------------------------
  protected func DefineCombatFlee() -> Void {
    // {0} a Rival's name
    this.Text("Cyberbane-CombatFlee-IsDownFinishThemWalkOff", "{0} is down. Finish them, walk off to spare them, or put your weapon away and walk up to talk to them.");
    // {0} a Rival's name
    this.Text("Cyberbane-CombatFlee-LeftNightCityInTheBack", "{0} left Night City in the back of a truck. Nobody expects them back.");
    // {0} a name
    this.Text("Cyberbane-CombatFlee-OwesYouOneNowPeopleLike", "{0} owes you one now. People like that remember both ways.");
    // {0} a name
    this.Text("Cyberbane-CombatFlee-YouLetWalkAgainTheyCame", "You let {0} walk again. They came back worse for it.");
  }

  // ---- Crew ------------------------------------------------------------------------------------------------
  protected func DefineCrew() -> Void {
    this.Text("Cyberbane-Crew-MyCrew", "My crew");
    this.Text("Cyberbane-Crew-Heavy", "heavy");
    this.Text("Cyberbane-Crew-Blade", "blade");
    this.Text("Cyberbane-Crew-Shooter", "shooter");
    this.Text("Cyberbane-Crew-Wall", "Wall");
    this.Text("Cyberbane-Crew-Anvil", "Anvil");
    this.Text("Cyberbane-Crew-Brick", "Brick");
    this.Text("Cyberbane-Crew-Bulldozer", "Bulldozer");
    this.Text("Cyberbane-Crew-Mountain", "Mountain");
    this.Text("Cyberbane-Crew-Knives", "Knives");
    this.Text("Cyberbane-Crew-Edge", "Edge");
    this.Text("Cyberbane-Crew-Whisper", "Whisper");
    this.Text("Cyberbane-Crew-PaperCut", "Paper Cut");
    this.Text("Cyberbane-Crew-Ribbons", "Ribbons");
    this.Text("Cyberbane-Crew-Ghost", "Ghost");
    this.Text("Cyberbane-Crew-Static", "Static");
    this.Text("Cyberbane-Crew-Daemon", "Daemon");
    this.Text("Cyberbane-Crew-Wire", "Wire");
    this.Text("Cyberbane-Crew-Blackout", "Blackout");
    this.Text("Cyberbane-Crew-Trigger", "Trigger");
    this.Text("Cyberbane-Crew-Ricochet", "Ricochet");
    this.Text("Cyberbane-Crew-TapTap", "Tap-Tap");
    this.Text("Cyberbane-Crew-Longshot", "Longshot");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-OnceOfWhoOwesYouA", "once of {0}, who owes you a life");
    this.Text("Cyberbane-Crew-WhoOwesYouALife", "who owes you a life");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-OnceOfScaredIntoWorkingFor", "once of {0}, scared into working for you");
    this.Text("Cyberbane-Crew-ScaredIntoWorkingForYou", "scared into working for you");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-OnLoanFrom", "on loan from {0}");
    this.Text("Cyberbane-Crew-OnLoan", "on loan");
    this.Text("Cyberbane-Crew-ASoloPaidByTheWeek", "a solo, paid by the week");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-OwesYouALifeEx", "owes you a life, ex-{0}");
    this.Text("Cyberbane-Crew-OwesYouALife", "owes you a life");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-ScaredEx", "scared, ex-{0}");
    this.Text("Cyberbane-Crew-ScaredIntoIt", "scared into it");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-OnLoan-2", "on loan, {0}");
    this.Text("Cyberbane-Crew-PaidSolo", "paid solo");
    this.Text("Cyberbane-Crew-RecruitYouOweMeWorkFor", "[Recruit] Think you still owe me one.");
    // {0} you
    this.Text("Cyberbane-Crew-WorkForYouIDRather", "Work for you? I'd rather bleed out right here, {0}.");
    this.Text("Cyberbane-Crew-YouLetMeLiveThatDoesn", "You let me live. That doesn't make me yours.");
    // {0} you
    this.Text("Cyberbane-Crew-TwiceYouHadMeTwiceAnd", "Twice you had me, {0}. Twice. And now you want me fetching your coffee? No.");
    // {0} you
    this.Text("Cyberbane-Crew-YeahYeahIOweYouTwice", "...Yeah. Yeah, I owe you. Twice over. Call and I'll come, {0}.");
    this.Text("Cyberbane-Crew-GuessMyOldCrewCanFind", "Guess my old crew can find a new number two. I'm with you.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Crew-YouCouldVeEndedMeIn", "You could've ended me in {0}. You didn't. That buys you my gun.");
    this.Text("Cyberbane-Crew-ItSMeSavedYourNumber", "It's me. Saved your number. Whatever you need, I'm there.");
    this.Text("Cyberbane-Crew-ToldMyOldCrewIM", "Told my old crew I'm done. They took it about as well as you'd think. Call me.");
    this.Text("Cyberbane-Crew-PatchedUpArmedBoredSayThe", "Patched up, armed, bored. Say the word.");
    // {0} a Rival's name, {1} the gang ("the Mox")
    this.Text("Cyberbane-Crew-WalkedOutOnAndRunsWith", "{0} walked out on {1} and runs with you now. Nobody saw that coming.");
    this.Text("Cyberbane-Crew-CanTNotNow", "Can't. Not now.");
    this.Text("Cyberbane-Crew-IOweYouTipsNotMy", "I owe you tips. Not my life. Let's keep it that way.");
    this.Text("Cyberbane-Crew-IMOutOfThatLife", "I'm out of that life. Don't ask again.");
    this.Text("Cyberbane-Crew-FunnyIWasGoingToAsk", "Funny. I was going to ask you the same thing. I'm in.");
    this.Text("Cyberbane-Crew-PayingADebtWithMyTrigger", "Paying a debt with my trigger finger. Fair. I'm in.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Crew-ItSMeFromIDon", "It's me. From {0}. I don't want trouble with you. Ever. Tell me where to be.");
    // {0} what the street calls V
    this.Text("Cyberbane-Crew-OkayOkayIMYoursJust", "Okay. Okay! I'm yours. Just... don't look at me like that, {0}.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Crew-WorkForYouBetterThanThe", "Work for you? Better than the other thing. Fine. {0} never paid me anyway.");
    this.Text("Cyberbane-Crew-WhateverYouSayILlKeep", "Whatever you say. I'll keep my phone on. Please.");
    this.Text("Cyberbane-Crew-StreetRecruit", "[Recruit: join my crew] I'll make it worth your while.");
    this.Text("Cyberbane-Crew-StreetRecruitNo1", "Ha. Nah. I'm good where I am.");
    this.Text("Cyberbane-Crew-StreetRecruitNo2", "You? Come back when people round here know your name.");
    this.Text("Cyberbane-Crew-StreetRecruitNo3", "Tempting. Not tempting enough.");
    this.Text("Cyberbane-Crew-StreetRecruitYes1", "Better than standing on this corner. I'm in.");
    this.Text("Cyberbane-Crew-StreetRecruitYes2", "Working for {0}? Yeah, alright. Let's see what you've got.");
    this.Text("Cyberbane-Crew-StreetRecruitFull", "Your crew's full. Come back when you've got room.");
    this.Text("Cyberbane-Crew-StreetRecruitJoined", "It's me, from {0}. I'm with your crew now.");
    this.Text("Cyberbane-Crew-LendOneOfYoursOnMy", "[Lend] One of yours on my crew. For good.");
    this.Text("Cyberbane-Crew-NobodyToSpareRightNow", "Nobody to spare right now.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Crew-SayIMYoursNowAs", "{0} say I'm yours now. As long as you're good with them, I'm good with you.");
    // {0} a name, {1} what they do in a crew ("netrunner")
    this.Text("Cyberbane-Crew-SYoursGoodBringThemHome", "{0}'s yours. Good {1}. Bring them home when it matters.");
    // {0} a name, {1} what the street calls V
    this.Text("Cyberbane-Crew-TakeAndRememberWhoYourFriends", "Take {0}. And remember who your friends are, {1}.");
    this.Text("Cyberbane-Crew-Broker", "Broker");
    // {0} your crew member's first name, {1} the name of the one on offer, {2} seat, {3} rank, {4} an amount of eddies
    this.Text("Cyberbane-Crew-FromYourCrewSentMeFound", "{0} from your crew sent me. Found you {1}: a {2}, a {3} already. {4} eddies up front, then the weekly cut, and that's the friends price.");
    // {0} your crew member's first name, {1} the name of the one on offer, {2} seat, {3} an amount of eddies
    this.Text("Cyberbane-Crew-YourVouchesForThisOneFights", "Your {0} vouches for this one: {1}, {2}, fights behind them. {3} eddies to sign. Say the word.");
    // {0} the name of the one on offer, {1} seat, {2} an amount of eddies
    // A friendly gang puts one of its own forward. {0} their name, {1} what they do in a fight, {2} eddies
    this.Text("Cyberbane-Crew-FriendWantsToRide", "One of ours keeps asking about you. {0}, a {1}. Wants to ride with your crew. {2} eddies and they go with our blessing.");
    this.Text("Cyberbane-Crew-FriendWantsIn", "{0} wants in with you. A good {1}, been with us a while. {2} eddies squares it with us, and they're yours.");
    this.Text("Cyberbane-Crew-GotASoloLookingForSteady", "Got a solo looking for steady work: {0}, a {1}. Wants {2} eddies up front, then the weekly cut. Interested?");
    // {0} the name of the one on offer, {1} seat, {2} an amount of eddies
    this.Text("Cyberbane-Crew-WordSOutYouReBuilding", "Word's out you're building a crew. {0} wants in: {1}, clean record, {2} eddies to sign. Say the word.");
    this.Text("Cyberbane-Crew-ThatSoloFoundOtherWork", "That solo found other work.");
    this.Text("Cyberbane-Crew-YourCrewSFull", "Your crew's full.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-ComeBackWithEb", "Come back with {0} eddies.");
    this.Text("Cyberbane-Crew-HeardGoodThingsAboutThisCrew", "Heard good things about this crew. Didn't think I'd get the chance. Call me.");
    this.Text("Cyberbane-Crew-MoneySInIMYours", "Money's in. I'm yours till it stops. Call when it gets loud.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-Crew-SignedAndLoadedWhereInDo", "Signed and loaded. Where in {0} do you want me?");
    this.Text("Cyberbane-Crew-NobodySAnswering", "Nobody's answering.");
    this.Text("Cyberbane-Crew-YouDonTHaveACrew", "You don't have a crew yet.");
    this.Text("Cyberbane-Crew-TheyReOnTheirWayHome", "They're on their way home. Give them a minute.");
    this.Text("Cyberbane-Crew-TheyReAlreadyWithYou", "They're already with you.");
    this.Text("Cyberbane-Crew-FinishTheRoundFirst", "Finish the round first.");
    this.Text("Cyberbane-Crew-NotWhileYouReDrivingGet", "Not while you're driving. Get out and call.");
    this.Text("Cyberbane-Crew-TooManyPeopleAroundTheyCan", "Too many people around. They can't get close.");
    // {0} the gang ("the Mox"), {1} a number
    this.Text("Cyberbane-Crew-SStillPatchedUpAboutH", "{0}'s still patched up, about {1}h");
    // {0} the gang ("the Mox"), {1} why they are away, in a word, small first letter
    this.Text("Cyberbane-Crew-S", "{0}'s {1}");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-SSparringWithYou", "{0}'s sparring with you");
    // {0} a first name
    this.Text("Cyberbane-Crew-SStandingGuard", "{0}'s standing guard at home");
    // {0} the gang ("the Mox"), {1} a number
    this.Text("Cyberbane-Crew-JustGotBackGiveItMinutes", "{0} just got back, give it {1} minutes");
    // {0} parts
    this.Text("Cyberbane-Crew-NobodyCanComeYet", "Nobody can come yet: {0}.");
    this.Text("Cyberbane-Crew-EverybodySHurtBusyOrJust", "Everybody's hurt, busy or just got back.");
    // One of them called on their own. {0} why, naming them: "Sai just got back, give it 9 minutes"
    this.Text("Cyberbane-Crew-OneNotReady", "{0}.");
    // {0} a first name
    this.Text("Cyberbane-Crew-OneCantComeNow", "{0} can't come right now.");
    this.Text("Cyberbane-Crew-NotIntoTheStoryCallWhen", "Not into the story. Call when it's done.");
    this.Text("Cyberbane-Crew-YouReInTheMiddleOf", "You're in the middle of something. Call after.");
    this.Text("Cyberbane-Crew-SomewhereSafeTheyLlWaitFor", "Somewhere safe. They'll wait for you outside.");
    this.Text("Cyberbane-Crew-YouReOnAJobThey", "You're on a job. They stay out of those.");
    this.Text("Cyberbane-Crew-ThatSNoGigTheyStay", "That's no gig. They stay out of the big story.");
    this.Text("Cyberbane-Crew-TheStorySGotYouWe", "The story's got you. We'll be around when it lets go.");
    this.Text("Cyberbane-Crew-YouReTiedUpWeLl", "You're tied up. We'll head back.");
    this.Text("Cyberbane-Crew-YouReSafeInThereWe", "You're safe in there. We'll head back.");
    this.Text("Cyberbane-Crew-ThatSYourJobNotOurs", "That's your job, not ours. Heading back.");
    this.Text("Cyberbane-Crew-ThisIsTheBigStoryWe", "This is the big story. We stay out of that one.");
    this.Text("Cyberbane-Crew-WeReHeadingBack", "We're heading back.");
    this.Text("Cyberbane-Crew-NobodyCouldGetThroughToYou", "Nobody could get through to you. Try again somewhere more open.");
    this.Text("Cyberbane-Crew-WhoeverItIs", "whoever it is");
    // {0} here
    this.Text("Cyberbane-Crew-ComingToWeLlWalkWith", "Coming to {0}. We'll walk with you till you say otherwise.");
    this.Text("Cyberbane-Crew-OnMyWayTellMeWhen", "On my way. Tell me when you want us gone.");
    this.Text("Cyberbane-Crew-OnMyWay2", "Coming. Say the word when you want some space.");
    this.Text("Cyberbane-Crew-QuietDayFineByMeComing", "Quiet day? Fine by me. Coming to keep you company.");
    this.Text("Cyberbane-Crew-QuietDay2", "Nothing going on here anyway. I'll come walk with you.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-HeardWereWaitingForYouAlready", "Heard {0} were waiting for you. Already on my way.");
    // {0} here
    this.Text("Cyberbane-Crew-DonTCallDonTNeed", "Don't call, don't need to. Coming to {0}.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Crew-MyOldCrewFineIM", "{0}? My old crew. ...Fine. I'm coming.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-IKnowHowFightILl", "I know how {0} fight. I'll be there.");
    // {0} here
    this.Text("Cyberbane-Crew-AgainSameAsAlwaysComingTo", "Again? Same as always. Coming to {0}.");
    this.Text("Cyberbane-Crew-KeepYourHeadDownIKnow", "Keep your head down. I know the way by now.");
    // {0} here
    this.Text("Cyberbane-Crew-OnMyWayToHoldOn", "On my way to {0}. Hold on.");
    // {0} when, with its own space in front (" tonight"), or nothing
    this.Text("Cyberbane-Crew-ComingDonTDieBeforeI", "Coming{0}. Don't die before I get there.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Crew-GotItWonTKnowWhat", "Got it. {0} won't know what hit them.");
    this.Text("Cyberbane-Crew-IMDownStillBreathingFinish", "I'm down! Still breathing. Finish them.");
    this.Text("Cyberbane-Crew-HitBadIMDownNot", "Hit bad. I'm down, not out. Keep going.");
    this.Text("Cyberbane-Crew-CanTGetUpDonT", "Can't get up. Don't let them finish me.");
    this.Text("Cyberbane-Crew-CouldnTGetThroughToYou", "Couldn't get through to you. Call again.");
    // {0} a number
    this.Text("Cyberbane-Crew-YouStayedWithMeILl", "You stayed with me. I'll live. Out for {0} hours while they patch me up.");
    this.Text("Cyberbane-Crew-Home", "home");
    // {0} home
    this.Text("Cyberbane-Crew-CleanWeReHeadingBackTo", "Clean. We're heading back to {0}.");
    this.Text("Cyberbane-Crew-ThatSDoneCallAgainSame", "That's done. Call again, same price.");
    // {0} what the street calls V
    this.Text("Cyberbane-Crew-NotBadNotBadAtAll", "Not bad, {0}. Not bad at all.");
    this.Text("Cyberbane-Crew-QuietNowWeReGoing", "Quiet now. We're going.");
    this.Text("Cyberbane-Crew-GoWeLlFindOurOwn", "Go, we'll find our own way home.");
    this.Text("Cyberbane-Crew-NiceOfYouToWaitWe", "Nice of you to wait. We'll walk.");
    // {0} home
    this.Text("Cyberbane-Crew-LostYouHeadingBackTo", "Lost you. Heading back to {0}.");
    // {0} home
    this.Text("Cyberbane-Crew-HeadingBackToCallWhenYou", "Heading back to {0}. Call when you need us.");
    this.Text("Cyberbane-Crew-GoingYouKnowWhereToFind", "Going. You know where to find us.");
    // {0} your crew member's first name, {1} their nickname
    this.Text("Cyberbane-Crew-TheStreetSCallingNowEarned", "The street's calling {0} \"{1}\" now. Earned it.");
    // {0} your crew member's first name, {1} a crew rank ("soldier")
    this.Text("Cyberbane-Crew-IsGettingGoodAtThisNow", "{0} is getting good at this. {1} now.");
    this.Text("Cyberbane-Crew-YouLeftMeLyingThereI", "You left me lying there. I'll remember that.");
    this.Text("Cyberbane-Crew-WokeUpAloneOnThePavement", "Woke up alone on the pavement. Thanks for nothing.");
    this.Text("Cyberbane-Crew-CleanStillWithYou", "Clean. Still with you.");
    this.Text("Cyberbane-Crew-ThatSHandledLeadOn", "That's handled. Lead on.");
    this.Text("Cyberbane-Crew-YouShouldHavePaidMe", "You should have paid me.");
    this.Text("Cyberbane-Crew-YouLeftMeLyingInThe", "You left me lying in the street. Now you know how it feels.");
    this.Text("Cyberbane-Crew-YouKeptKillingMyPeopleThey", "You kept killing my people. They're still my people.");
    this.Text("Cyberbane-Crew-NothingPersonalTheyPayBetter", "Nothing personal. They pay better.");
    // {0} reason
    this.Text("Cyberbane-Crew-NotComingTheyKnowExactlyWhere", "Not coming. They know exactly where you are now. {0}");
    // {0} a name
    this.Text("Cyberbane-Crew-SoldYouOutWhoeverSAfter", "{0} sold you out. Whoever's after you knows where you're standing.");
    // {0} what the street calls V
    this.Text("Cyberbane-Crew-SorryBetterOffer", "Sorry, {0}. Better offer.");
    this.Text("Cyberbane-Crew-ShouldVePaidMeWhatI", "Should've paid me what I was worth.");
    this.Text("Cyberbane-Crew-TurnAroundSlowlyThisWasAlways", "Turn around. Slowly. This was always going to happen.");
    // {0} a name
    this.Text("Cyberbane-Crew-TurnedOnYouDidNotSee", "{0} turned on you. Did not see that coming. Or maybe we did.");
    // {0} a Rival's name
    this.Text("Cyberbane-Crew-GotAwayTheyKnowYourHaunts", "{0} got away. They know your haunts, your habits, your crew. Expect them.");
    // {0} a number
    this.Text("Cyberbane-Crew-FightsWithYouAndThisIs", " {0} fights with you, and this is how it ends.");
    this.Text("Cyberbane-Crew-OneFightWithYouAndThisIs", " One fight with you, and this is how it ends.");
    // {0} a name, {1} who did it, {2} wins
    this.Text("Cyberbane-Crew-IsDeadDidItYouKnow", "{0} is dead. {1} did it.{2} You know what to do.");
    // {0} a name, {1} the district ("Kabuki"), {2} wins
    this.Text("Cyberbane-Crew-IsDeadInFindWhoDid", "{0} is dead, in {1}.{2} Find who did it.");
    // {0} your crew member's first name
    this.Text("Cyberbane-Crew-WeLentYouYouWereSupposed", "We lent you {0}. You were supposed to bring them back.");
    // {0} a former crew member's name
    this.Text("Cyberbane-Crew-ThatWasForRestEasy", "That was for {0}. Rest easy.");
    // {0} a former crew member's name, {1} a Rival's name
    this.Text("Cyberbane-Crew-TheOneWhoKilledGotAway", "The one who killed {0} got away. The street calls them {1} now. We won't forget.");
    // {0} your crew member's first name
    this.Text("Cyberbane-Crew-WeWantBackYouKnowWhy", "We want {0} back. You know why.");
    this.Text("Cyberbane-Crew-IMDoneDonTCall", "I'm done. Don't call this number again.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-WeekSUpTheCutS", "Week's up. The cut's {0} eddies. Everybody's asking.");
    // {0} what the street calls V, {1} an amount of eddies
    this.Text("Cyberbane-Crew-PaydayEbForTheCrew", "Payday, {0}. {1} eddies for the crew.");
    this.Text("Cyberbane-Crew-BeenThinkingAboutWhetherThisIs", "Been thinking about whether this is worth it.");
    this.Text("Cyberbane-Crew-YouStillOweMeForThe", "You still owe me for the last job. I don't work for free.");
    this.Text("Cyberbane-Crew-StillThinkingAboutYouLeavingMe", "Still thinking about you leaving me lying there.");
    this.Text("Cyberbane-Crew-WeLostOneCouldVeBeen", "We lost one. Could've been me. Could still be.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-YouKeepPuttingDownSomeOf", "You keep putting down {0}. Some of them were my friends.");
    this.Text("Cyberbane-Crew-NotAsScaredOfYouAs", "Not as scared of you as I used to be. Just so you know.");
    this.Text("Cyberbane-Crew-NobodySOwedAnything", "Nobody's owed anything.");
    // {0} owed
    this.Text("Cyberbane-Crew-YouDonTHaveEb", "You don't have {0} eddies.");
    this.Text("Cyberbane-Crew-CutSInEverybodySHappy", "Cut's in. Everybody's happy. For now.");
    this.Text("Cyberbane-Crew-PaidInFullThatSHow", "Paid in full. That's how you keep a crew.");
    // {0} first
    this.Text("Cyberbane-Crew-TookItWellTooWellIf", "{0} took it well. Too well, if you ask me.");
    // {0} first
    this.Text("Cyberbane-Crew-SaysThanksForTheWorkDoor", "{0} says thanks for the work. Door's open if you ever need them.");
    this.Text("Cyberbane-Crew-NeedYouNow", "Need you. Now.");
    this.Text("Cyberbane-Crew-GoHomeIVeGotThis", "Go home. I've got this.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-HereSTheCutEb", "Here's the cut: {0} eddies");
    this.Text("Cyberbane-Crew-HereSTheCut", "Here's the cut");
    this.Text("Cyberbane-Crew-WorkForMe", "Work for me.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-DealEb", "Deal: {0} eddies");
    this.Text("Cyberbane-Crew-Deal", "Deal");
    this.Text("Cyberbane-Crew-TooMuch", "Too much");
    this.Text("Cyberbane-Crew-NotNow", "Not now");
    this.Text("Cyberbane-Crew-DoneTheyLlBeOnYour", "Done. They'll be on your crew thread.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-FineEbAndTheyReYours", "Fine. {0} eddies, and they're yours. Last offer.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-GoodPeopleCostMoneyEb", "Good people cost money. {0} eddies.");
    this.Text("Cyberbane-Crew-YourLossSomebodyElseWillTake", "Your loss. Somebody else will take them.");
    this.Text("Cyberbane-Crew-WITHYOU", "WITH YOU");
    this.Text("Cyberbane-Crew-HURT", "HURT");
    this.Text("Cyberbane-Crew-RESTING", "RESTING");
    this.Text("Cyberbane-Crew-RESTLESS", "RESTLESS");
    // {0} the word for hurt, {1} hours
    this.Text("Cyberbane-Crew-H", "{0}, {1}H");
    this.Text("Cyberbane-Crew-READY", "READY");
    this.Text("Cyberbane-Crew-YourCrewIsSwitchedOffIn", "Your crew is switched off in Mod Settings.");
    this.Text("Cyberbane-Crew-NobodyWorksForYouYetFour", "Nobody works for you yet. Spare a Rival and, when you beat them again, tell them to work for you; scare a ganger into joining; hire a solo a broker offers; or ask a gang that likes you to lend you one of theirs.");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Crew-OfOnTheRoster", "{0} of {1} on the roster.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-TheyAreOwedEb", " They are owed {0} eddies.");
    this.Text("Cyberbane-Crew-TheCutIsDueWithinA", " The cut is due within a day.");
    // {0} days
    this.Text("Cyberbane-Crew-TheCutIsDueInDays", " The cut is due in {0} days.");
    this.Text("Cyberbane-Crew-YouCalledYourCrewAndOne", "You called your crew, and one of them came.");
    // {0} a number
    this.Text("Cyberbane-Crew-YouCalledYourCrewAndCame", "You called your crew, and {0} came.");
    this.Text("Cyberbane-Crew-YourCrewFoughtBesideYouAnd", "Your crew fought beside you, and won.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Crew-YouPaidYourCrewTheirCut", "You paid your crew their cut: {0} eddies.");
    this.Text("Cyberbane-Crew-YouPutDownTheOneWho", "You put down the one who turned on you.");
    // {0} a name
    this.Text("Cyberbane-Crew-JoinedYourCrew", "{0} joined your crew.");
    // {0} a name
    this.Text("Cyberbane-Crew-DiedFightingForYou", "{0} died fighting for you.");
    // {0} a name
    this.Text("Cyberbane-Crew-TurnedOnYouInTheMiddle", "{0} turned on you in the middle of a fight.");
    // {0} a name
    this.Text("Cyberbane-Crew-SoldYouOutToThePeople", "{0} sold you out to the people hunting you.");
    // {0} a name
    this.Text("Cyberbane-Crew-WalkedOutOnYourCrew", "{0} walked out on your crew.");
    // {0} a name
    this.Text("Cyberbane-Crew-YouLetGo", "You let {0} go.");
    // {0} a name
    this.Text("Cyberbane-Crew-YouAvenged", "You avenged {0}.");
    // History: what V's crew did. {0} the one of the crew, {1} the gang
    this.Text("Cyberbane-Crew-LogDuelWon", "{0} won a duel for your crew against one of {1}.");
    this.Text("Cyberbane-Crew-LogDuelLost", "{0} lost a duel for your crew against one of {1}.");
    // {0} the Rival
    this.Text("Cyberbane-Crew-LogHit", "Your crew put down {0}.");
    this.Text("Cyberbane-Crew-LogHitLost", "One of your crew died going after {0}.");
    // {0} the gang, {1} eddies
    this.Text("Cyberbane-Crew-LogBag", "Your crew lifted a bag of money from {0}: {1} eddies.");
    // {0} eddies
    this.Text("Cyberbane-Crew-LogTax", "The crew's street tax came in: {0} eddies.");
    this.Text("Cyberbane-Crew-LogHarsh", "You were hard on one of your crew.");
    // {0} a crew rank ("soldier"), in capitals, {1} what they do in a crew ("netrunner"), in capitals
    this.Text("Cyberbane-Crew-YOURCREW", "YOUR CREW  /  {0}  /  {1}");
    this.Text("Cyberbane-Crew-YOURCREWSPARRING", "YOUR CREW  /  SPARRING");
    this.Text("Cyberbane-Crew-TURNEDONYOU", "TURNED ON YOU");
    // {0} their first name, in capitals
    this.Text("Cyberbane-Crew-KILLED", "KILLED {0}");
    this.Text("Cyberbane-Crew-WouldTakeABulletForYou", "would take a bullet for you");
    this.Text("Cyberbane-Crew-Solid", "solid");
    this.Text("Cyberbane-Crew-DoingTheJob", "doing the job");
    this.Text("Cyberbane-Crew-Restless", "restless");
    this.Text("Cyberbane-Crew-CloseToWalkingOrWorse", "close to walking, or worse");
    this.Text("Cyberbane-Crew-TheCutYouOweThem", "the cut you owe them");
    this.Text("Cyberbane-Crew-YouLeftThemLyingInThe", "you left them lying in the street");
    this.Text("Cyberbane-Crew-LosingOneOfTheCrew", "losing one of the crew");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Crew-WhatYouKeepDoingTo", "what you keep doing to {0}");
    this.Text("Cyberbane-Crew-TheyAreLessAfraidOfYou", "they are less afraid of you than they were");
    this.Text("Cyberbane-Crew-FELL", "FELL");
    this.Text("Cyberbane-Crew-LETGO", "LET GO");
    this.Text("Cyberbane-Crew-WALKED", "WALKED");
    this.Text("Cyberbane-Crew-RETIRED", "RETIRED");
    this.Text("Cyberbane-Crew-SOLDYOUOUT", "SOLD YOU OUT");
    // {0} a crew rank ("soldier"), small first letter
    this.Text("Cyberbane-Crew-YourRecruiterFoundThemTheyCome", "Your recruiter found them: they come as a {0}, more loyal than most. ");
    // {0} the name of the one on offer, in capitals, {1} who sent them, {2} seat, {3} an amount of eddies, {4} found
    this.Text("Cyberbane-Crew-ASoloPutForwardAEb", "{0}\nA solo {1} put forward: a {2}, {3} eddies to sign, then the weekly cut. {4}Paid people are loyal while the money keeps coming. The offer stands for a day.");
    this.Text("Cyberbane-Crew-TheCity", "the city");
    // {0} since
    this.Text("Cyberbane-Crew-WithYou", ", with you {0}.");
    // {0} what they do in a crew ("netrunner"), {1} where they come from, {2} home, {3} an extra piece with its own spacing, often empty
    // ".")
    this.Text("Cyberbane-Crew-ALivesIn", "A {0}, {1}. Lives in {2}{3}\n");
    this.Text("Cyberbane-Crew-NoFightsWonWithYouYet", "No fights won with you yet");
    this.Text("Cyberbane-Crew-OneFightWonWithYou", "One fight won with you");
    // {0} a number
    this.Text("Cyberbane-Crew-FightsWonWithYou", "{0} fights won with you");
    this.Text("Cyberbane-Crew-OneScarToShowForIt", ", one scar to show for it");
    // {0} a number
    this.Text("Cyberbane-Crew-ScarsToShowForIt", ", {0} scars to show for it");
    // {0} the nickname they go by
    this.Text("Cyberbane-Crew-KnownAs", ", known as \"{0}\"");
    // {0} wins, {1} scars, {2} a crew rank ("soldier"), {3} rank, {4} Cyberbane-Crew-KnownAs while they go by a
    // nickname, "" otherwise
    this.Text("Cyberbane-Crew-RankOf6", "{0}{1}. {2}, rank {3} of 6{4}.\n");
    // {0} a number, {1} how loyal they are, in a word
    this.Text("Cyberbane-Crew-LoyaltyHow", " It grows when you win fights together, stand by them when they go down, pay the cut, sit or drink with them, give them what they ask for, come to a funeral, or make them your second.");
    this.Text("Cyberbane-Crew-LoyaltyOf100", "Loyalty {0} of 100: {1}.");
    // {0} worry
    this.Text("Cyberbane-Crew-WhatSEatingThem", " What's eating them: {0}.");
    this.Text("Cyberbane-Crew-HeadingHomeNow", "Heading home now.\n");
    this.Text("Cyberbane-Crew-WithYouNow", "With you now.\n");
    // {0} a number
    this.Text("Cyberbane-Crew-HurtBackOnTheirFeetIn", "Hurt: back on their feet in about {0} hours.\n");
    this.Text("Cyberbane-Crew-JustGotBackTheyCanBe", "Just got back. They can be called again within the hour.\n");
    this.Text("Cyberbane-Crew-CallThemLikeThisAndThey", "Call them like this and they might sell you out, or worse. Pay them, win with them, or let them go.\n");
    // Chippin' In: one of the crew drops their job and gets V back up
    // {0} their first name. A note: the game puts "Cyberbane: " in front.
    this.Text("Cyberbane-ChippinIn-HoldOnComing", "{0} heard it go wrong on the line. Stay down: they're coming.");
    this.Text("Cyberbane-ChippinIn-DroppedItComing", "Dropped everything. I'm coming. Stay down.");
    this.Text("Cyberbane-ChippinIn-StayDownOnMyWay", "Don't you dare die on me. On my way.");
    this.Text("Cyberbane-ChippinIn-HeardItAllOnTheLine", "Heard all of it on the line. Hold on, I'm close.");
    this.Text("Cyberbane-ChippinIn-GroupWentToGetV", "Dropped the job. Going to get the boss.");
    this.Text("Cyberbane-ChippinIn-CouldntGetThrough", "Can't get through to you. Get up. Get up!");
    this.Text("Cyberbane-ChippinIn-GotYouUp", "Got you. Up. We're not done here.");
    this.Text("Cyberbane-ChippinIn-NotTodayUp", "Not today. Up you get.");
    this.Text("Cyberbane-ChippinIn-OnYourFeet", "On your feet. I've got your back.");
    this.Text("Cyberbane-ChippinIn-GetUpImClose", "You're up? Good. Almost there, hold them off.");
    // V answering one of them in their own thread
    this.Text("Cyberbane-Crew-ComeToMe", "Need you. Come to me.");
    this.Text("Cyberbane-Crew-HeadHomeIGotThis", "Head home. I've got this.");
    // One of them sent home on their own
    this.Text("Cyberbane-Crew-HeadingHomeTheRestStay", "Heading home. The rest stay with you.");
    this.Text("Cyberbane-Crew-CanTWalkHomeLikeThis", "Can't walk home like this. I'll go with the rest.");
  }

  // ---- CrewBanner ------------------------------------------------------------------------------------------
  protected func DefineCrewBanner() -> Void {
    this.Text("Cyberbane-CrewBanner-Red", "Red");
    this.Text("Cyberbane-CrewBanner-Orange", "Orange");
    this.Text("Cyberbane-CrewBanner-Gold", "Gold");
    this.Text("Cyberbane-CrewBanner-Green", "Green");
    this.Text("Cyberbane-CrewBanner-Cyan", "Cyan");
    this.Text("Cyberbane-CrewBanner-Blue", "Blue");
    this.Text("Cyberbane-CrewBanner-Violet", "Violet");
    this.Text("Cyberbane-CrewBanner-White", "White");
    this.Text("Cyberbane-CrewBanner-Allied", "Allied");
    this.Text("Cyberbane-CrewBanner-Respected", "Respected");
    this.Text("Cyberbane-CrewBanner-Neutral", "Neutral");
    this.Text("Cyberbane-CrewBanner-Hostile", "Hostile");
    this.Text("Cyberbane-CrewBanner-Hated", "Hated");
    this.Text("Cyberbane-CrewBanner-YourCrew", "Your crew");
    // {0} the gang ("the Mox"), {1} how the gang sees them ("friendly"), {2} a number
    this.Text("Cyberbane-CrewBanner-ToThem", "{0}, to them: {1} ({2}).");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-CrewBanner-AtWar", "at war, {0}");
    this.Text("Cyberbane-CrewBanner-AtWar-2", "at war");
    this.Text("Cyberbane-CrewBanner-KilledByARival", "killed by a Rival");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-CrewBanner-KilledBy", "killed by {0}");
    this.Text("Cyberbane-CrewBanner-BesideYou", "beside you");
    this.Text("Cyberbane-CrewBanner-Today", "today");
    this.Text("Cyberbane-CrewBanner-Yesterday", "yesterday");
    // {0} days
    this.Text("Cyberbane-CrewBanner-DaysAgo", "{0} days ago");
    this.Text("Cyberbane-CrewBanner-ASoloYouPaid", "a solo you paid");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-CrewBanner-OnceOfWhoOwedYouA", "once of {0}, who owed you a life");
    this.Text("Cyberbane-CrewBanner-WhoOwedYouALife", "who owed you a life");
    // {0} a crew rank ("soldier"), {1} what they do in a crew ("netrunner"), {2} origin
    this.Text("Cyberbane-CrewBanner-A", "{0}, a {1}, {2}.\n");
    this.Text("Cyberbane-CrewBanner-DiedFightingBesideYou", "Died fighting beside you");
    // {0} killers
    this.Text("Cyberbane-CrewBanner-DiedInTheWarTheyStarted", "Died in the war they started on {0}");
    this.Text("Cyberbane-CrewBanner-DiedInAWarTheyStarted", "Died in a war they started for you");
    // {0} a Rival's name
    this.Text("Cyberbane-CrewBanner-KilledBy-2", "Killed by {0}");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-CrewBanner-In", " in {0},");
    this.Text("Cyberbane-CrewBanner-Day", "day");
    this.Text("Cyberbane-CrewBanner-Days", "days");
    // {0} days, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-CrewBanner-AfterWithYourCrew", " after {0} {1} with your crew.");
    this.Text("Cyberbane-CrewBanner-OnTheirFirstDayWithYour", " on their first day with your crew.");
    this.Text("Cyberbane-CrewBanner-Fight", "fight");
    this.Text("Cyberbane-CrewBanner-Fights", "fights");
    // {0} a number, {1} the word "fight" or "fights"
    this.Text("Cyberbane-CrewBanner-WonBesideYou", " {0} {1} won beside you.");
    // {0} an item's name, from the game, {1} how good the item is ("rare")
    this.Text("Cyberbane-CrewBanner-TheyCarriedYourItCameBack", "They carried your {0} ({1}). It came back to you.");
    this.Text("Cyberbane-CrewBanner-TheyCarriedNothingOfYours", "They carried nothing of yours.");
    // {0} parts
    this.Text("Cyberbane-CrewBanner-ChromeYouGaveThem", " Chrome you gave them: {0}.");
    this.Text("Cyberbane-CrewBanner-Time", "time");
    this.Text("Cyberbane-CrewBanner-Times", "times");
    // {0} a number, {1} the word "time" or "times", {2} a number, {3} the word "time" or "times"
    this.Text("Cyberbane-CrewBanner-TrainedSparredWithYou", " Trained {0} {1}, sparred with you {2} {3}.");
    this.Text("Cyberbane-CrewBanner-Earning", "earning");
    this.Text("Cyberbane-CrewBanner-Recruiting", "recruiting");
    this.Text("Cyberbane-CrewBanner-None", "none");
    this.Text("Cyberbane-CrewBanner-ILlWorkTheStreetFor", "I'll work the street for you. You'll see a cut every day.");
    this.Text("Cyberbane-CrewBanner-ILlAskAroundForPeople", "I'll ask around for people worth having. When I find one, the broker will text you.");
    this.Text("Cyberbane-CrewBanner-DoneWorkingIMHereWhen", "Done working. I'm here when you need me.");
  }

  // ---- CrewKit ---------------------------------------------------------------------------------------------
  protected func DefineCrewKit() -> Void {
    this.Text("Cyberbane-CrewKit-LegendTheTopOfTheClimb", "Legend: the top of the climb.");
    this.Text("Cyberbane-CrewKit-1MoreFightWon", "1 more fight won");
    // {0} need
    this.Text("Cyberbane-CrewKit-MoreFightsWon", "{0} more fights won");
    // {0} left, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-CrewKit-ATrainingMoreSparCountAs", "a training ({0} more spar{1} count as one)");
    // {0} ways, {1} train
    this.Text("Cyberbane-CrewKit-Or", "{0}, or {1}");
    // {0} a crew rank ("soldier"), {1} ways
    this.Text("Cyberbane-CrewKit-Next", "Next, {0}: {1}.");
    this.Text("Cyberbane-CrewKit-Legend", "Legend");
    this.Text("Cyberbane-CrewKit-Enforcer", "Enforcer");
    this.Text("Cyberbane-CrewKit-Lieutenant", "Lieutenant");
    this.Text("Cyberbane-CrewKit-Veteran", "Veteran");
    this.Text("Cyberbane-CrewKit-Soldier", "Soldier");
    this.Text("Cyberbane-CrewKit-Rookie", "Rookie");
    this.Text("Cyberbane-CrewKit-Legendary", "legendary");
    this.Text("Cyberbane-CrewKit-Epic", "epic");
    this.Text("Cyberbane-CrewKit-Rare", "rare");
    this.Text("Cyberbane-CrewKit-Uncommon", "uncommon");
    this.Text("Cyberbane-CrewKit-Common", "common");
    this.Text("Cyberbane-CrewKit-Something", "something");
    this.Text("Cyberbane-CrewKit-MoreDamage", "more damage");
    this.Text("Cyberbane-CrewKit-MoreArmour", "more armour");
    this.Text("Cyberbane-CrewKit-MoreHealth", "more health");
    this.Text("Cyberbane-CrewKit-ShruggingOffHits", "shrugging off hits");
    this.Text("Cyberbane-CrewKit-HarderHitsOnDronesMechsAnd", "harder hits on drones, mechs and robots");
    this.Text("Cyberbane-CrewKit-FireResistance", "fire resistance");
    this.Text("Cyberbane-CrewKit-ResistanceToChemicals", "resistance to chemicals");
    this.Text("Cyberbane-CrewKit-ShockResistance", "shock resistance");
    this.Text("Cyberbane-CrewKit-BlastResistance", "blast resistance");
    this.Text("Cyberbane-CrewKit-ResistanceToBladesAndFists", "resistance to blades and fists");
    this.Text("Cyberbane-CrewKit-ResistanceToQuickhacks", "resistance to quickhacks");
    this.Text("Cyberbane-CrewKit-ResistanceToBleedingAndBurning", "resistance to bleeding and burning");
    this.Text("Cyberbane-CrewKit-ResistanceToTheBigOnes", "resistance to the big ones");
    this.Text("Cyberbane-CrewKit-ResistanceToMachines", "resistance to machines");
    this.Text("Cyberbane-CrewKit-Fireproof", "fireproof");
    this.Text("Cyberbane-CrewKit-Shockproof", "shockproof");
    this.Text("Cyberbane-CrewKit-NoBleeding", "no bleeding");
    this.Text("Cyberbane-CrewKit-PoisonProof", "poison-proof");
    this.Text("Cyberbane-CrewKit-ASandevistanSSpeedHarderTo", "a Sandevistan's speed: harder to hit, more damage");
    this.Text("Cyberbane-CrewKit-KerenzikovReflexesHarderToHit", "Kerenzikov reflexes: harder to hit");
    this.Text("Cyberbane-CrewKit-ASecondHeartMoreHealth", "a second heart: more health");
    this.Text("Cyberbane-CrewKit-OpticalCamoHarderToHit", "optical camo: harder to hit");
    this.Text("Cyberbane-CrewKit-BerserkMoreArmourMoreDamage", "Berserk: more armour, more damage");
    this.Text("Cyberbane-CrewKit-ABiomonitorMoreHealth", "a biomonitor: more health");
    this.Text("Cyberbane-CrewKit-NoFlinching", "no flinching");
    this.Text("Cyberbane-CrewKit-And", " and ");
    // {0} a number
    this.Text("Cyberbane-CrewKit-TRAININGH", "TRAINING, {0}H");
    // {0} a number
    this.Text("Cyberbane-CrewKit-ATWARH", "AT WAR, {0}H");
    this.Text("Cyberbane-CrewKit-SomebodyDroppedOffAWeaponOf", "Somebody dropped off a weapon of yours. Said it was what they were carrying for you.");
    // {0} your crew member's name
    this.Text("Cyberbane-CrewKit-IsNotHereForThatOut", "{0} is not here for that: out with you, training or at war.");
    this.Text("Cyberbane-CrewKit-NobodyToSparWith", "nobody to spar with");
    this.Text("Cyberbane-CrewKit-ARoundIsAlreadyOn", "a round is already on");
    this.Text("Cyberbane-CrewKit-YourCrewIsOutWithYou", "your crew is out with you");
    this.Text("Cyberbane-CrewKit-TheyAreStandingSomewhere", "They're standing watch for you right now. Pick somebody else.");
    this.Text("Cyberbane-CrewKit-TheyAreNotHere", "they are not here");
    this.Text("Cyberbane-CrewKit-TheyAreHurt", "they are hurt");
    this.Text("Cyberbane-CrewKit-OnceADayEach", "once a day each");
    this.Text("Cyberbane-CrewKit-NotHereNotNow", "not here, not now");
    this.Text("Cyberbane-CrewKit-SomebodyIsHuntingYou", "somebody is hunting you");
    this.Text("Cyberbane-CrewKit-TooManyPeopleAround", "too many people around");
    // {0} blocked
    this.Text("Cyberbane-CrewKit-NoSpar", "no spar: {0}.");
    this.Text("Cyberbane-CrewKit-NoSparTheyCouldNotGet", "no spar: they could not get to you.");
    this.Text("Cyberbane-CrewKit-OnMyWayHandsUpWhen", "On my way. Hands up when I get there. Don't hold back, I won't.");
    this.Text("Cyberbane-CrewKit-RealTroubleComingRoundSOff", "Real trouble coming. Round's off. Call us if you need us.");
    this.Text("Cyberbane-CrewKit-YouGotMeGoodRoundI", "You got me. Good round. I'll be sharper for it.");
    this.Text("Cyberbane-CrewKit-ToldYouIWouldnTHold", "Told you I wouldn't hold back. Again tomorrow?");
    this.Text("Cyberbane-CrewKit-TimeNotBadEitherOfUs", "Time. Not bad, either of us.");
    // {0} a crew rank ("soldier"), small first letter
    this.Text("Cyberbane-CrewKit-ThatSTheWorkOfA", " That's the work of a {0} now.");
    this.Text("Cyberbane-CrewKit-ThatWentTooFarILl", "That went too far. I'll live. Give me a couple of days.");
    // {0} total
    this.Text("Cyberbane-CrewKit-YourCrewSWorkBroughtIn", "Your crew's work brought in {0} eddies.");
    // {0} hurt
    this.Text("Cyberbane-CrewKit-GotHurtDoingIt", " {0} got hurt doing it.");
    this.Text("Cyberbane-CrewKit-ThatWeaponIsNotInYour", "that weapon is not in your bag any more.");
    // {0} your crew member's name
    this.Text("Cyberbane-CrewKit-HandedYourWeaponBack", "{0} handed your weapon back.");
    // {0} your crew member's name
    this.Text("Cyberbane-CrewKit-HasNoRoomForMoreChrome", "{0} has no room for more chrome. Have something taken out on their page first.");
    this.Text("Cyberbane-CrewKit-ThatImplantWouldDoNothingFor", "that implant would do nothing for them in a fight.");
    this.Text("Cyberbane-CrewKit-ThatImplantIsNotInYour", "that implant is not in your bag any more.");
    // {0} an item's name, from the game, {1} what they put in or carry, capital first letter
    this.Text("Cyberbane-CrewKit-GotThePutInFeelIt", "Got the {0} put in. Feel it already. {1}, next time you call.");
    // {0} cost
    this.Text("Cyberbane-CrewKit-TrainingCostsEb", "training costs {0} eddies.");
    // {0} a number
    this.Text("Cyberbane-CrewKit-HeadingOutGiveMeHoursAnd", "Heading off to train. Give me about {0} hours and I'll be sharper for it.");
    // {0} hours
    this.Text("Cyberbane-CrewKit-Training2", "I'm off to train, boss. Should take me {0} hours, give or take. I'll be ready to go after.");
    this.Text("Cyberbane-CrewKit-Training3", "Going to work on a few things. Back in {0} hours or so. See you then.");
    // {0} a crew rank ("soldier")
    this.Text("Cyberbane-CrewKit-BackNowBetterGearAndThey", "Back. {0} now, better gear, and they put in some field chrome. Call me.");
    // {0} a name, {1} a name
    this.Text("Cyberbane-CrewKit-CameForUsIsnTComing", "{0} came for us. {1} isn't coming back.");
    // {0} a crew rank ("soldier"), {1} rank
    this.Text("Cyberbane-CrewKit-RankOf6", "Rank: {0} ({1} of 6).");
    // {0} an item's name, from the game, {1} how good the item is ("rare"), {2} what they do in a crew ("netrunner")
    this.Text("Cyberbane-CrewKit-CarryingYourTheyFightAsA", " Carrying your {0} ({1}): they fight as a {2}.");
    // {0} parts
    this.Text("Cyberbane-CrewKit-Chrome", " Chrome: {0}.");
    // {0} a number, {1} a number
    this.Text("Cyberbane-CrewKit-TrainedOfTimes", " Trained {0} of {1} times.");
    this.Text("Cyberbane-CrewKit-SharpFromASpar", " Sharp from a spar.");
    this.Text("Cyberbane-CrewKit-WorkingTheStreetForYou", " Working the street for you.");
    this.Text("Cyberbane-CrewKit-RecruitingForTheCrewTheBroker", " Recruiting for the crew: the broker's solos come more often, cheaper, and with fights behind them.");
    this.Text("Cyberbane-CrewKit-YourCrewIsFullSoThey", " Your crew is full, so they have nobody to bring until somebody leaves.");
    // {0} a number
    this.Text("Cyberbane-CrewKit-SparredTimes", " Sparred {0} times.");
    // {0} a crew rank ("soldier")
    this.Text("Cyberbane-CrewKit-AtTheyCanBeSentTo", " At {0} they can be sent to start a war.");
  }

  // ---- Director --------------------------------------------------------------------------------------------
  protected func DefineDirector() -> Void {
    this.Text("Cyberbane-Director-NiceMaskIDKnowThat", "Nice mask. I'd know that walk anywhere.");
    this.Text("Cyberbane-Director-YouThinkAScrapOfCloth", "You think a scrap of cloth fools me? I know who you are.");
    this.Text("Cyberbane-Director-TookMeASecondNotTwo", "Took me a second. Not two. Hello, merc.");
    this.Text("Cyberbane-Director-WearingOurColoursDoesnTMake", "Wearing our colours doesn't make you one of us. I see you.");
    this.Text("Cyberbane-Director-NiceJacketShameAboutWhoS", "Nice jacket. Shame about who's in it.");
  }

  // ---- StreetIntel -----------------------------------------------------------------------------------------
  protected func DefineStreetIntel() -> Void {
    this.Text("Cyberbane-StreetIntel-ABlade", "a blade");
    this.Text("Cyberbane-StreetIntel-SomethingHeavy", "something heavy");
    this.Text("Cyberbane-StreetIntel-ABareFist", "a bare fist");
    this.Text("Cyberbane-StreetIntel-AQuickhack", "a quickhack");
    this.Text("Cyberbane-StreetIntel-Explosives", "explosives");
    this.Text("Cyberbane-StreetIntel-OldKnifeWoundThatNeverClosed", "Old knife wound that never closed right. One good cut and they bleed out.");
    this.Text("Cyberbane-StreetIntel-GotAPlateInTheirSkull", "Got a plate in their skull. Hit them with something heavy and that's it.");
    this.Text("Cyberbane-StreetIntel-GlassJawEverybodyKnowsOneClean", "Glass jaw. Everybody knows. One clean punch and they don't get up.");
    this.Text("Cyberbane-StreetIntel-CheapChromeNeverFirewalledAnyNetrunner", "Cheap chrome, never firewalled. Any netrunner could cook them.");
    this.Text("Cyberbane-StreetIntel-HalfTheirBodySScarsFrom", "Half their body's scars from the last blast that caught them. One more explosion and they're done.");
    this.Text("Cyberbane-StreetIntel-AnOpenKnifeWoundABlade", "an open knife wound; a blade will finish them");
    this.Text("Cyberbane-StreetIntel-ACrackedSkullPlateSomethingHeavy", "a cracked skull plate; something heavy will finish them");
    this.Text("Cyberbane-StreetIntel-AGlassJawACleanPunch", "a glass jaw; a clean punch will finish them");
    this.Text("Cyberbane-StreetIntel-UnshieldedChromeAQuickhackWillFinish", "unshielded chrome; a quickhack will finish them");
    this.Text("Cyberbane-StreetIntel-OldBurnsExplosivesWillFinishThem", "old burns; explosives will finish them");
    // {0} a Rival's name, {1} their weak spot, in a few words
    this.Text("Cyberbane-StreetIntel-HadAFatalFlawYouFound", "{0} had a fatal flaw: {1}. You found it.");
    this.Text("Cyberbane-StreetIntel-OursAreAlreadyOnTheirWay", "Ours are already on their way to you. Minutes.");
    this.Text("Cyberbane-StreetIntel-TheyReSendingTheirBestAfter", "They're sending their best after you. Soon.");
    this.Text("Cyberbane-StreetIntel-OursArePuttingACrewTogether", "Ours are putting a crew together for you. Won't be long.");
    // {0} a Rival's name
    this.Text("Cyberbane-StreetIntel-SOutLookingForYouAsking", "{0}'s out looking for you. Asking everybody.");
    this.Text("Cyberbane-StreetIntel-ItSOnYourMap", " It's on your map.");
    // {0} a Rival's name, {1} where, with its own word ("in Kabuki"), {2} a note that it is on the map, with its own space, or nothing
    this.Text("Cyberbane-StreetIntel-SLyingLowThatSAll", "{0}'s lying low {1}. That's all I know!{2}");
    // {0} a Rival's name, {1} where, with its own word ("in Kabuki"), {2} a note that it is on the map, with its own space, or nothing
    this.Text("Cyberbane-StreetIntel-OkayLetGo", "Okay! {0}, {1}. Let go!{2}");
    // {0} a Rival's name, {1} where, with its own word ("in Kabuki"), {2} a note that it is on the map, with its own space, or nothing
    this.Text("Cyberbane-StreetIntel-IsHoledUpPlease", "{0} is holed up {1}. Please.{2}");
    this.Text("Cyberbane-StreetIntel-IDonTKnowAnythingI", "I don't know anything! I swear!");
    this.Text("Cyberbane-StreetIntel-NothingIGotNothing", "Nothing! I got nothing!");
    this.Text("Cyberbane-StreetIntel-IMNobodyIDonT", "I'm nobody, I don't hear anything!");
    // {0} a Rival's name, {1} where, with its own word ("in Kabuki"), {2} a note that it is on the map, with its own space, or nothing
    this.Text("Cyberbane-StreetIntel-IsLyingLow", "{0} is lying low {1}.{2}");
    this.Text("Cyberbane-StreetIntel-WorkForYouNo", "Work for you? No.");
    this.Text("Cyberbane-StreetIntel-WorkForYouINoBut", "Work for you? I... no. But I'll stay out of your way. Swear.");
    this.Text("Cyberbane-StreetIntel-NotThatAnythingButThatI", "Not that. Anything but that. I never saw you, alright?");
    this.Text("Cyberbane-StreetIntel-OkayOkayIHearThingsI", "Okay. Okay. I hear things, I'll text you. Just don't tell anyone.");
    this.Text("Cyberbane-StreetIntel-FineILlKeepMyEars", "Fine. I'll keep my ears open. Now get away from me before somebody sees.");
    this.Text("Cyberbane-StreetIntel-HeardYouReTryingToBuy", "Heard you're trying to buy my people. Come buy me.");
    this.Text("Cyberbane-StreetIntel-RatOnMyOwnIM", "Rat on my own? I'm telling them you asked.");
    this.Text("Cyberbane-StreetIntel-YouPickedTheWrongOneEverybody", "You picked the wrong one. Everybody's going to hear about this.");
    this.Text("Cyberbane-StreetIntel-YouLlPayForThat", "You'll pay for that!");
    this.Text("Cyberbane-StreetIntel-NoGetThemGetThem", "No! Get them, get them!");
    this.Text("Cyberbane-StreetIntel-ThatSItNowItS", "That's it. Now it's personal.");
    // {0} left
    this.Text("Cyberbane-StreetIntel-LetGoToJudge", "A Rival isn't squeezed. Let go of them, and talk to them where they lie.");
    this.Text("Cyberbane-StreetIntel-TalkWhereAreYourPeopleHiding", "Talk. Where are your people hiding? ({0})");
    this.Text("Cyberbane-StreetIntel-GoToHellIMNot", "Go to hell. I'm not telling you anything.");
    this.Text("Cyberbane-StreetIntel-DoItThenIMNot", "Do it, then. I'm not talking.");
    this.Text("Cyberbane-StreetIntel-WhoSentYouTalkAndI", "Who sent you? Talk, and I call you a trauma team.");
    this.Text("Cyberbane-StreetIntel-NothingOnTheBodyWorthHaving", "Nothing on the body worth having.");
    // {0} a tip as a written message, a sentence
    this.Text("Cyberbane-StreetIntel-OnTheBodyABurnerPhone", "On the body, a burner phone: {0}");
    this.Text("Cyberbane-StreetIntel-GoToHell", "...go to hell...");
    // {0} a tip as a written message, a sentence
    this.Text("Cyberbane-StreetIntel-ScanTheirMessagesMention", "Scan: their messages mention {0}");
    // {0} where, with its own word ("in Kabuki")
    this.Text("Cyberbane-StreetIntel-LastOneThenWeReSquare", "Last one, then we're square. Somebody you want is waiting {0}. Go now.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetIntel-ThatInformantOfYoursSoldYou", "That informant of yours? Sold you to {0}. They're coming.");
    this.Text("Cyberbane-StreetIntel-QuietOutThereNothingWorthYour", "Quiet out there. Nothing worth your time yet.");
    this.Text("Cyberbane-StreetIntel-ThatSItWeReSquare", " That's it. We're square.");
    // {0} who says it
    this.Text("Cyberbane-StreetIntel-OnTheInside", "{0} on the inside");
    this.Text("Cyberbane-StreetIntel-YouLetMeWalkTwiceI", "You let me walk. Twice. I don't forget that. I hear things, and you'll hear them too.");
  }

  // ---- StreetPay -------------------------------------------------------------------------------------------
  protected func DefineStreetPay() -> Void {
    // {0} price
    this.Text("Cyberbane-StreetPay-PayEbYouDidnTSee", "[Pay {0} eddies: you saw nothing] I'll make it worth your while.");
    this.Text("Cyberbane-StreetPay-Body", "[Body] ");
    this.Text("Cyberbane-StreetPay-Intimidate", "[Intimidate] ");
    // {0} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-StreetPay-NobodyHearsAboutThisUnderstand", "{0}Eh-eh-eh! Not a word.");
    // {0} price
    this.Text("Cyberbane-StreetPay-PayEbKeepAnEyeOut", "[Pay {0} eddies] Just keep a lookout.");
    this.Text("Cyberbane-StreetPay-AlreadyToldYouISawNothing", "Already told you. I saw nothing.");
    this.Text("Cyberbane-StreetPay-ThatSNotEnoughToForget", "That's not enough to forget a face.");
    this.Text("Cyberbane-StreetPay-ComeBackWithTheEddiesOr", "Come back with the eddies. Or don't.");
    this.Text("Cyberbane-StreetPay-SawWhatIWasLookingAt", "Saw what? I was looking at my phone.");
    this.Text("Cyberbane-StreetPay-NeverSeenYouBeforeInMy", "Never seen you before in my life.");
    this.Text("Cyberbane-StreetPay-EddiesSpendTheSameAsGang", "Eddies spend the same as gang money. Better, even.");
    this.Text("Cyberbane-StreetPay-IVeGotABadMemory", "I've got a bad memory. Always have.");
    this.Text("Cyberbane-StreetPay-IMNotSayingAnythingTo", "I'm not saying anything to anybody!");
    this.Text("Cyberbane-StreetPay-OkayOkayIDidnTSee", "Okay! Okay. I didn't see a thing.");
    this.Text("Cyberbane-StreetPay-ISwearIMNotTelling", "I swear, I'm not telling anybody.");
    this.Text("Cyberbane-StreetPay-PleaseIVeGotKidsI", "Please. I've got kids. I saw nothing.");
    this.Text("Cyberbane-StreetPay-UnderstoodUnderstood", "Understood. Understood!");
    this.Text("Cyberbane-StreetPay-GetAwayFromMeTheyLl", "Get away from me! They'll hear about this!");
    this.Text("Cyberbane-StreetPay-YouDonTScareMeThey", "You don't scare me. They will.");
    this.Text("Cyberbane-StreetPay-TouchMeAndEverybodyHearsIt", "Touch me and everybody hears it twice as fast.");
    this.Text("Cyberbane-StreetPay-EyesCostMoneyChoom", "Eyes cost money, choom.");
    this.Text("Cyberbane-StreetPay-ComeBackWhenYouCanPay", "Come back when you can pay.");
    // {0} hours
    this.Text("Cyberbane-StreetPay-DealAnybodyComesLookingForYou", "Deal. Anybody comes looking for you round here in the next {0} hours, you'll hear it from me first.");
    this.Text("Cyberbane-StreetPay-ISeeEverythingOnThisBlock", "I see everything on this block anyway. Now you'll see it too.");
    this.Text("Cyberbane-StreetPay-YouGotItILlText", "You got it. I'll text you the second somebody bad turns the corner.");
    this.Text("Cyberbane-StreetPay-Trouble", "Trouble");
    // {0} coming
    this.Text("Cyberbane-StreetPay-JustTurnedOntoTheBlockLooking", "{0} just turned onto the block. Looking for you.");
    // {0} coming
    this.Text("Cyberbane-StreetPay-HeadsUpHeadedYourWay", "Heads up. {0}, headed your way.");
    // {0} coming
    this.Text("Cyberbane-StreetPay-YouPaidMeToWatchI", "You paid me to watch. I'm watching {0} walk right up to you. Move.");
    // {0} coming
    this.Text("Cyberbane-StreetPay-SawAskingAboutYouTwoMinutes", "Saw {0} asking about you two minutes ago. Thought you'd want to know.");
  }

  // ---- StreetTalk ------------------------------------------------------------------------------------------
  protected func DefineStreetTalk() -> Void {
    this.Text("Cyberbane-StreetTalk-PutYourWeaponAwayToTalk", "put your weapon away to talk to people. Look at somebody up close with empty hands and the choices come up.");
    this.Text("Cyberbane-StreetTalk-Talk", "Talk");
    this.Text("Cyberbane-StreetTalk-YourLoss", "Your loss.");
    this.Text("Cyberbane-StreetTalk-SuitYourself", "Suit yourself.");
    this.Text("Cyberbane-StreetTalk-MoveAlong", "Move along.");
    this.Text("Cyberbane-StreetTalk-NotNowKeepWalking", "Not now. Keep walking.");
    this.Text("Cyberbane-StreetTalk-KeepWalkingMerc", "Keep walking, merc.");
    this.Text("Cyberbane-StreetTalk-NotTalkingToYouMove", "Not talking to you. Move.");
    this.Text("Cyberbane-StreetTalk-WrongStreetToStopOn", "Wrong street to stop on.");
    this.Text("Cyberbane-StreetTalk-TheyAreHereForYouThere", "they are here for you. There is nothing to talk about.");
    this.Text("Cyberbane-StreetTalk-TheyAreARivalSPeople", "they are a Rival's people, on the Rival's own ground. Words will not settle this.");
    this.Text("Cyberbane-StreetTalk-TheyArePartOfAJob", "they are part of a job, so they will not talk.");
    this.Text("Cyberbane-StreetTalk-TheyBelongToAStorySo", "they belong to a story, so Cyberbane leaves them be.");
    this.Text("Cyberbane-StreetTalk-MaxTacDoesNotTalk", "MaxTac does not talk.");
    // On screen when V looks at a downed ganger.
    this.Text("Cyberbane-StreetTalk-DownCrouchToQuestion", "They're down. Crouch beside them and they may talk: a Rival's hideout, a weakness, who's coming.");
    this.Text("Cyberbane-StreetTalk-TheyOrSomethingBesideThemHave", "they, or something beside them, have a prompt of their own on F (their own conversation, a door, a seat, an item). Use it, or step to one side and look at them again.");
    // {0} the question, {1} first, {2} a number
    this.Text("Cyberbane-StreetTalk-ChoiceS", "\"{0}\" / \"{1}\", {2} choice(s)");
    this.Text("Cyberbane-StreetTalk-HolsterToTalk", "Holster to talk");
    this.Text("Cyberbane-StreetTalk-JustSpokeToThem", "Just spoke to them");
    this.Text("Cyberbane-StreetTalk-BusyFighting", "Busy fighting");
    this.Text("Cyberbane-StreetTalk-NotWhileYouReInA", "Not while you're in a fight");
    this.Text("Cyberbane-StreetTalk-RunningFromYou", "Running from you");
    this.Text("Cyberbane-StreetTalk-PartOfAJob", "Part of a job");
    this.Text("Cyberbane-StreetTalk-HostileGroundStepOutFirst", "Hostile ground: step out first");
    this.Text("Cyberbane-StreetTalk-HostileToYou", "Hostile to you");
    this.Text("Cyberbane-StreetTalk-Friendly", "friendly");
    this.Text("Cyberbane-StreetTalk-AfraidOfYou", "afraid of you");
    this.Text("Cyberbane-StreetTalk-Hostile", "hostile");
    this.Text("Cyberbane-StreetTalk-KnowsYou", "knows you");
    this.Text("Cyberbane-StreetTalk-Wary", "wary");
    this.Text("Cyberbane-StreetTalk-GreetGoodToSeeYouHow", "[Greet] How's it goin'?");
    this.Text("Cyberbane-StreetTalk-GreetHeyThere", "[Greet] Hey, what's up?");
    this.Text("Cyberbane-StreetTalk-GreetEasyIMJustSaying", "[Greet] Hey, hey... Calm down...");
    this.Text("Cyberbane-StreetTalk-CoolEasyNobodyNeedsToBleed", "[Cool] Calm down. Let's just talk.");
    this.Text("Cyberbane-StreetTalk-ParleyEasyIMNotHere", "[Parley] Calm the fuck down! I just wanna talk!");
    this.Text("Cyberbane-StreetTalk-GreetRelaxNotHereForTrouble", "[Greet] Look, I don't want any trouble.");
    this.Text("Cyberbane-StreetTalk-GreetEveningOfficer", "[Greet] Hey there.");
    this.Text("Cyberbane-StreetTalk-GreetHeyChoom", "[Greet] Hello.");
    this.Text("Cyberbane-StreetTalk-AskQuickQuestionOfficer", "[Ask] Wanted to ask you something. It'll only take a sec.");
    this.Text("Cyberbane-StreetTalk-AskGotAMinute", "[Ask] Can we talk?");
    // {0} a Rival's name
    this.Text("Cyberbane-StreetTalk-AmbushTipWhereSLyingLow", "[Where's {0} lying low?] I need this info. Name your price.");
    this.Text("Cyberbane-StreetTalk-IntimidateYouWorkForMeNow", "[Intimidate] You work for me now.");
    this.Text("Cyberbane-StreetTalk-AskNeedAnythingDone", "[Ask] Need a hand?");
    // Greyed: {0} the gang or corporation whose job V has open
    this.Text("Cyberbane-StreetTalk-NeedAHandAfterYourJob", "[Ask] Need a hand? (Finish your job for {0} first)");
    // Greyed: their gang gave V a job a short while ago
    this.Text("Cyberbane-StreetTalk-NeedAHandNotYet", "[Ask] Need a hand? (Nothing yet. Ask again in a few hours)");
    this.Text("Cyberbane-StreetTalk-DealLetSTalkBusiness", "[Deal] All right, what're you offerin'?");
    this.Text("Cyberbane-StreetTalk-DismissCatchYouLater", "[Dismiss] Nice talkin' to ya.");
    this.Text("Cyberbane-StreetTalk-DismissGetLost", "[Dismiss] Get lost.");
    this.Text("Cyberbane-StreetTalk-DismissOutOfMyWay", "[Dismiss] Outta the way.");
    this.Text("Cyberbane-StreetTalk-DismissNotNow", "[Dismiss] Got somewhere else to be.");
    this.Text("Cyberbane-StreetTalk-AntagonizeShouldnTYouBeEating", "[Antagonize] Takin' my pic, Officer? I get a print if it's cute?");
    this.Text("Cyberbane-StreetTalk-AntagonizeWhatAreYouLookingAt", "[Antagonize] Eh, fuck you.");
    this.Text("Cyberbane-StreetTalk-AntagonizeYourBossKnowYouRe", "[Antagonize] Fuck off.");
    this.Text("Cyberbane-StreetTalk-AntagonizeBoo", "[Antagonize] Boo.");
    this.Text("Cyberbane-StreetTalk-AntagonizeYourCrewSAJoke", "[Antagonize] Kiss my ass.");
    this.Text("Cyberbane-StreetTalk-AntagonizeGotAProblem", "[Antagonize] Fuckin' gonked?");
    this.Text("Cyberbane-StreetTalk-IntimidateBackOffBadge", "[Intimidate] Back off me, OK?");
    // {0} the leader's name
    this.Text("Cyberbane-StreetTalk-IntimidateWhereSHidingTalk", "[Intimidate] Where's {0} hiding? Talk.");
    this.Text("Cyberbane-StreetTalk-LeaveNotWorthIt", "[Leave] Whatever. I'm out.");
    this.Text("Cyberbane-StreetTalk-LeaveTakeItEasy", "[Leave] Take care.");
    this.Text("Cyberbane-StreetTalk-LeaveForgetIt", "[Leave] You know what? Never mind...");
    this.Text("Cyberbane-StreetTalk-WantToEndUpLikeThe", "Any last words?");
    this.Text("Cyberbane-StreetTalk-YouNeverSawMeKeepIt", "You never saw me. Keep it that way.");
    this.Text("Cyberbane-StreetTalk-ThisDoesnTHaveToGet", "Walk away. Do it while you still can.");
    this.Text("Cyberbane-StreetTalk-SeeTheseWalkAway", "See these? Walk away.");
    this.Text("Cyberbane-StreetTalk-ICouldCookYourImplantsFrom", "I could cook your implants from here.");
    this.Text("Cyberbane-StreetTalk-IDonTNeedAGun", "I don't need a gun for you.");
    this.Text("Cyberbane-StreetTalk-WalkAwayNow", "Wanna play rough? Gonna get rough.");
    this.Text("Cyberbane-StreetTalk-MoveAlongCitizen", "Move along, citizen.");
    this.Text("Cyberbane-StreetTalk-KeepItCleanTonight", "Keep it clean tonight.");
    this.Text("Cyberbane-StreetTalk-MhmDonTMakeMeRun", "Mhm. Don't make me run your ID.");
    this.Text("Cyberbane-StreetTalk-HHiIDonTWant", "H-hi. I don't want any trouble.");
    this.Text("Cyberbane-StreetTalk-PleaseIMJustGoingHome", "Please, I'm just going home.");
    this.Text("Cyberbane-StreetTalk-OkayOkayHi", "Okay. Okay. Hi.");
    // {0} gift
    this.Text("Cyberbane-StreetTalk-NoWayItSYouHere", "No way. It's you. Here, drinks are on me. {0} eddies.");
    // {0} gift
    this.Text("Cyberbane-StreetTalk-WaitTillITellEveryoneTake", "Wait till I tell everyone. Take this, {0} eddies, for the stories.");
    // {0} gift
    this.Text("Cyberbane-StreetTalk-YouReTheRealThingHere", "You're the real thing. Here, {0} eddies. Don't argue.");
    // {0} title
    this.Text("Cyberbane-StreetTalk-NoWaySayingHiToMe", "No way. {0}, saying hi to me?");
    // {0} title
    this.Text("Cyberbane-StreetTalk-WaitTillITellEveryone", "Wait till I tell everyone. {0}!");
    this.Text("Cyberbane-StreetTalk-HeyBigFanSeriously", "Hey! Big fan. Seriously.");
    this.Text("Cyberbane-StreetTalk-HeyGoodToSeeYouAround", "Hey! Good to see you around.");
    this.Text("Cyberbane-StreetTalk-EveningStaySafeOutThere", "Evening. Stay safe out there.");
    this.Text("Cyberbane-StreetTalk-HeardGoodThingsAboutYou", "Heard good things about you.");
    this.Text("Cyberbane-StreetTalk-YouAgain", "You again?");
    this.Text("Cyberbane-StreetTalk-BackAlreadyWhatNow", "Back already? What now?");
    this.Text("Cyberbane-StreetTalk-WeJustTalked", "We just talked.");
    this.Text("Cyberbane-StreetTalk-UhHi", "Uh. Hi.");
    // A stranger, saying hello (these were written into the code, and there were only four)
    this.Text("Cyberbane-StreetTalk-Hey", "Hey.");
    this.Text("Cyberbane-StreetTalk-Evening", "Evening.");
    this.Text("Cyberbane-StreetTalk-YeahCanIHelpYou", "Yeah? Can I help you?");
    this.Text("Cyberbane-StreetTalk-MakeItFastImLate", "Make it fast, I'm late for a shift.");
    this.Text("Cyberbane-StreetTalk-YouLostChoom", "You lost, choom?");
    this.Text("Cyberbane-StreetTalk-NotBuyingWhateverItIs", "Whatever you're selling, I'm not buying.");
    // Somebody who doesn't mind V
    this.Text("Cyberbane-StreetTalk-Choom", "Choom.");
    this.Text("Cyberbane-StreetTalk-YouLookLikeTrouble", "You look like trouble. The good kind, I hope.");
    this.Text("Cyberbane-StreetTalk-WhatsTheWord", "What's the word?");
    this.Text("Cyberbane-StreetTalk-QuietNightSoFar", "Quiet night so far. Let's keep it that way.");
    // Somebody waving V off
    this.Text("Cyberbane-StreetTalk-Fine", "Fine.");
    this.Text("Cyberbane-StreetTalk-DoIKnowYou", "Do I know you?");
    this.Text("Cyberbane-StreetTalk-TheCrew", "the crew");
    this.Text("Cyberbane-StreetTalk-GoodToSeeYouChoom", "Good to see you, choom.");
    this.Text("Cyberbane-StreetTalk-AlwaysWelcomeHere", "Always welcome here.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetTalk-YouNeedAnythingYouAsk", "You need anything, you ask {0}.");
    this.Text("Cyberbane-StreetTalk-TheBossSaysHi", "The boss says hi.");
    this.Text("Cyberbane-StreetTalk-WeGoodWeReGoodRight", "We good? We're good. Right?");
    this.Text("Cyberbane-StreetTalk-HeyYeahHiIMNot", "Hey. Yeah. Hi. I'm not looking for anything.");
    this.Text("Cyberbane-StreetTalk-DidnTSeeYouWhateverYou", "Didn't see you. Whatever you need, it's fine.");
    this.Text("Cyberbane-StreetTalk-FineWalkAwayThisTime", "Fine. Walk away. This time.");
    this.Text("Cyberbane-StreetTalk-YouVeGotNerveGoOn", "You've got nerve. Go on, before I change my mind.");
    this.Text("Cyberbane-StreetTalk-AlrightNobodyHereSawYou", "Alright. Nobody here saw you.");
    this.Text("Cyberbane-StreetTalk-YouVeGotNerveWalkingUp", "You've got nerve, walking up to me.");
    this.Text("Cyberbane-StreetTalk-KeepWalkingBeforeIChangeMy", "Keep walking before I change my mind.");
    this.Text("Cyberbane-StreetTalk-NotYourStreetNotYourFriend", "Not your street. Not your friend.");
    this.Text("Cyberbane-StreetTalk-BackAgainWhatIsItNow", "Back again? What is it now?");
    this.Text("Cyberbane-StreetTalk-YouAgainMakeItQuick", "You again. Make it quick.");
    this.Text("Cyberbane-StreetTalk-ThoughtWeWereDone", "Thought we were done.");
    this.Text("Cyberbane-StreetTalk-HeyYouReAllRightI", "Hey. You're all right, I guess.");
    this.Text("Cyberbane-StreetTalk-EveningKeepItFriendly", "Evening. Keep it friendly.");
    this.Text("Cyberbane-StreetTalk-PutItOnYourMap", " Put it on your map.");
    // {0} a name, {1} where, with its own word ("in Kabuki"), {2} pin
    this.Text("Cyberbane-StreetTalk-SinceYouReHereHasBeen", "Since you're here: {0} has been seen {1}. Do us a favour.{2}");
    this.Text("Cyberbane-StreetTalk-WatchTheAttitude", "Watch the attitude.");
    this.Text("Cyberbane-StreetTalk-SureMoveAlong", "Sure. Move along.");
    this.Text("Cyberbane-StreetTalk-GoingIMGoing", "Going. I'm going.");
    this.Text("Cyberbane-StreetTalk-SorrySorry", "Sorry. Sorry.");
    this.Text("Cyberbane-StreetTalk-YouGotIt", "You got it.");
    this.Text("Cyberbane-StreetTalk-WhateverChoom", "Whatever, choom.");
    this.Text("Cyberbane-StreetTalk-BusyHuhFine", "Busy, huh? Fine.");
    this.Text("Cyberbane-StreetTalk-WatchYourself", "Watch yourself.");
    this.Text("Cyberbane-StreetTalk-WalkWhileYouCan", "Walk while you can.");
    this.Text("Cyberbane-StreetTalk-YeahYeah", "Yeah, yeah.");
    this.Text("Cyberbane-StreetTalk-RealFunnyMoveItBeforeI", "Real funny. Move it before I run your ID.");
    this.Text("Cyberbane-StreetTalk-KeepTalkingAndSeeWhereIt", "Keep talking and see where it gets you.");
    this.Text("Cyberbane-StreetTalk-IVeGotYourFaceNow", "I've got your face now, merc.");
    this.Text("Cyberbane-StreetTalk-LeaveMeAlone", "Leave me alone!");
    this.Text("Cyberbane-StreetTalk-IDonTWantTrouble", "I don't want trouble!");
    this.Text("Cyberbane-StreetTalk-Psycho", "Psycho!");
    this.Text("Cyberbane-StreetTalk-TheHellSYourProblem", "The hell's your problem?");
    this.Text("Cyberbane-StreetTalk-GetOutOfMyFace", "Get out of my face.");
    this.Text("Cyberbane-StreetTalk-RealToughGoBotherSomeoneElse", "Real tough. Go bother someone else.");
    this.Text("Cyberbane-StreetTalk-NotFunnyChoomNotFunnyAt", "Not funny, choom. Not funny at all.");
    this.Text("Cyberbane-StreetTalk-CarefulFriendsHaveLimits", "Careful. Friends have limits.");
    this.Text("Cyberbane-StreetTalk-SayThatAgainAndWeRe", "Say that again and we're done.");
    this.Text("Cyberbane-StreetTalk-YouReDead", "You're dead.");
    this.Text("Cyberbane-StreetTalk-BigMistake", "Big mistake.");
    this.Text("Cyberbane-StreetTalk-BeenWaitingForThis", "Been waiting for this.");
    this.Text("Cyberbane-StreetTalk-NotHereNotNowButSoon", "Not here. Not now. But soon.");
    this.Text("Cyberbane-StreetTalk-IMNotRunningFromYou", "I'm not running from you!");
    this.Text("Cyberbane-StreetTalk-EnoughENOUGH", "Enough! ENOUGH!");
    this.Text("Cyberbane-StreetTalk-OkayOkayForgetIt", "Okay, okay! Forget it!");
    this.Text("Cyberbane-StreetTalk-NotWorthItNotWorthIt", "Not worth it. Not worth it.");
    this.Text("Cyberbane-StreetTalk-WhateverYouSay", "Whatever you say.");
    this.Text("Cyberbane-StreetTalk-AlrightLetSDance", "Alright. Let's dance.");
    this.Text("Cyberbane-StreetTalk-YouPickedTheWrongOne", "You picked the wrong one.");
    this.Text("Cyberbane-StreetTalk-SayThatToMyFaceOh", "Say that to my face. Oh wait.");
    this.Text("Cyberbane-StreetTalk-KeepRunningYourMouthSeeWhat", "Keep running your mouth, see what happens.");
    this.Text("Cyberbane-StreetTalk-BigTalkWalkAway", "Big talk. Walk away.");
    this.Text("Cyberbane-StreetTalk-AnotherWordAndYouReBleeding", "Another word and you're bleeding.");
    this.Text("Cyberbane-StreetTalk-ThreateningAnOfficerBold", "Threatening an officer? Bold.");
    this.Text("Cyberbane-StreetTalk-TryThatAgainIDareYou", "Try that again. I dare you.");
    this.Text("Cyberbane-StreetTalk-OkayIMGoing", "Okay! I'm going!");
    this.Text("Cyberbane-StreetTalk-PleaseIDidnTSeeAnything", "Please, I didn't see anything!");
    this.Text("Cyberbane-StreetTalk-DonTHurtMe", "Don't hurt me!");
    this.Text("Cyberbane-StreetTalk-YeahWhateverPoser", "Yeah? Whatever, poser.");
    this.Text("Cyberbane-StreetTalk-IsThatSupposedToScareMe", "Is that supposed to scare me?");
    this.Text("Cyberbane-StreetTalk-GoPractiseOnSomeoneElse", "Go practise on someone else.");
    this.Text("Cyberbane-StreetTalk-WhoaOkayNoNeedForThat", "Whoa. Okay. No need for that, choom.");
    this.Text("Cyberbane-StreetTalk-ThatSHowYouTreatFriends", "That's how you treat friends? Noted.");
    this.Text("Cyberbane-StreetTalk-LetSSeeYouBackThat", "Let's see you back that up.");
    this.Text("Cyberbane-StreetTalk-WrongOneToPush", "Wrong one to push.");
    this.Text("Cyberbane-StreetTalk-ThatSupposedToScareMe", "That supposed to scare me?");
    this.Text("Cyberbane-StreetTalk-HeardOfYouThoughtYouD", "Heard of you. Thought you'd be scarier.");
    this.Text("Cyberbane-StreetTalk-WalkAwayWhileIMFeeling", "Walk away while I'm feeling generous.");
    // {0} paid
    this.Text("Cyberbane-StreetTalk-HereTakeItAndGo", "Here. {0}. Take it and go.");
    // {0} paid
    this.Text("Cyberbane-StreetTalk-EddiesThatSAllIGot", "{0} eddies. That's all I got, I swear.");
    // {0} paid
    this.Text("Cyberbane-StreetTalk-FineWeReSquareRight", "Fine! {0}. We're square, right?");
    this.Text("Cyberbane-StreetTalk-AlrightAlrightIMGone", "Alright, alright! I'm gone.");
    this.Text("Cyberbane-StreetTalk-IMLeavingLookIM", "I'm leaving. Look, I'm leaving.");
    this.Text("Cyberbane-StreetTalk-DidnTMeanAnythingByIt", "Didn't mean anything by it!");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-StreetTalk-FineSLyingLowYouDidn", "Fine! {0}'s lying low {1}. You didn't hear it from me.{2}");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-StreetTalk-HoledUpPleaseJustGo", "{0}? Holed up {1}. Please, just go.{2}");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-StreetTalk-OkayLastIHeardThatS", "Okay! {0}, {1}. Last I heard. That's all I know.{2}");
  }

  // ---- TalkTopics ------------------------------------------------------------------------------------------
  protected func DefineTalkTopics() -> Void {
    this.Text("Cyberbane-TalkTopics-AskWhatSTheWordOn", "[Ask] How're things in the streets?");
    this.Text("Cyberbane-TalkTopics-AskWhoRunsTheseStreets", "[Ask] Who runs these streets?");
    this.Text("Cyberbane-TalkTopics-AskAnyoneLookingForMe", "[Anyone looking for me?] OK. Should I be worried?");
    this.Text("Cyberbane-TalkTopics-BackSomethingElse", "[Back] Let's talk about something else.");
    // {0} price
    this.Text("Cyberbane-TalkTopics-PayEb", "[Pay {0} eddies] Here you go.");
    // {0} price
    this.Text("Cyberbane-TalkTopics-PayEbForSafePassage", "[Pay {0} eddies: safe passage] Here you go.");
    // {0} price
    this.Text("Cyberbane-TalkTopics-PayEbMakeTheCall", "[Pay {0} eddies: make the call] Here you go.");
    this.Text("Cyberbane-TalkTopics-HaggleThatSTooMuch", "[Haggle] No. Askin' too much.");
    // {0} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-TalkTopics-OrYouCouldJustTellMe", "{0}Start talkin'.");
    this.Text("Cyberbane-TalkTopics-ForgetItNeverMind", "[Forget it] Never mind.");
    this.Text("Cyberbane-TalkTopics-PayWhatDoesItCostTo", "[Safe passage] How much?");
    this.Text("Cyberbane-TalkTopics-PayCallOffTheCrewYou", "[Call off the crew you sent] What's your price?");
    // {0} a Rival of this ganger's own gang
    this.Text("Cyberbane-TalkTopics-GetRivalOffMyBack", "[{0} keeps coming for me] Can your people make it stop?");
    // {0} the Rival, {1} the price in eddies
    this.Text("Cyberbane-TalkTopics-RivalAnswersToUsEb", "{0} answers to us. {1} eddies and they let it go, for good.");
    // {0} the price in eddies
    this.Text("Cyberbane-TalkTopics-PayEbTellThemToLetItGo", "[Pay {0} eddies] Tell them to let it go.");
    // {0} the Rival
    this.Text("Cyberbane-TalkTopics-DoneRivalLetsItGo", "Done. {0} won't come looking for you again.");
    this.Text("Cyberbane-TalkTopics-NobodyOfOursIsAfterYou", "Nobody of ours has a problem with you now.");
    this.Text("Cyberbane-TalkTopics-BusinessYeahBusinessIsGoodWhat", "Yeah. Sure. Whatever you need.");
    this.Text("Cyberbane-TalkTopics-AnythingNameIt", "Anything. Name it.");
    this.Text("Cyberbane-TalkTopics-MoneyTalksGoOn", "Money talks. Go on.");
    this.Text("Cyberbane-TalkTopics-IMListening", "Depends what you're payin'.");
    this.Text("Cyberbane-TalkTopics-BusinessWithYouDependsWhatIt", "Business with you? Depends what it pays.");
    this.Text("Cyberbane-TalkTopics-NothingToSellYouNotToday", "Nothing to sell you. Not today.");
    this.Text("Cyberbane-TalkTopics-YourMoneySNoGoodHere", "Your money's no good here.");
    this.Text("Cyberbane-TalkTopics-YouCanTBuyYourWay", "You can't buy your way out of what you did.");
    // {0} price, {1} hours
    this.Text("Cyberbane-TalkTopics-EbAndNobodyOfOursTouches", "{0} eddies, and nobody of ours touches you. {1} hours. After that you're fair game again.");
    // {0} price, {1} hours
    this.Text("Cyberbane-TalkTopics-WalkOurStreetsInOnePiece", "Walk our streets in one piece? {0} eddies. Buys you {1} hours.");
    this.Text("Cyberbane-TalkTopics-WhatCrewNobodySComingNot", "What crew? Nobody's coming. Not from us.");
    this.Text("Cyberbane-TalkTopics-ThoseAreMyPeopleHopeThey", "Those are my people. Hope they find you.");
    this.Text("Cyberbane-TalkTopics-CallThemOffIDRather", "Call them off? I'd rather watch.");
    // {0} price
    this.Text("Cyberbane-TalkTopics-TheyReAlreadyMovingEbAnd", "They're already moving. {0} eddies and I make a call.");
    // {0} price
    this.Text("Cyberbane-TalkTopics-EbAndITellThemYou", "{0} eddies, and I tell them you were somewhere else.");
    this.Text("Cyberbane-TalkTopics-ComeBackWhenYouVeGot", "Come back when you've got it.");
    this.Text("Cyberbane-TalkTopics-ThatSNotTheNumberChoom", "That's not the number, choom.");
    this.Text("Cyberbane-TalkTopics-DoneWordGoesRoundYouWalk", "Done. Word goes round: you walk, nobody of ours stops you. For a while.");
    this.Text("Cyberbane-TalkTopics-PleasureKeepYourHeadDownAnd", "Pleasure. Keep your head down and nobody of ours will lift a finger.");
    this.Text("Cyberbane-TalkTopics-TooLateOrTheyNeverLeft", "Too late, or they never left. Keep your eddies.");
    this.Text("Cyberbane-TalkTopics-AlrightILlTellThemYou", "Alright. I'll tell them you weren't where they thought. Don't make me regret it.");
    this.Text("Cyberbane-TalkTopics-DoneTheyLlTurnAroundNext", "Done. They'll turn around. Next time I can't help you.");
    this.Text("Cyberbane-TalkTopics-StreetKidCameUpOnThese", "[Street Kid] Grew up in Heywood. Whole street was my family.");
    this.Text("Cyberbane-TalkTopics-NomadOutInTheBadlandsWe", "[Nomad] I'm V. Rode with the Bakkers.");
    this.Text("Cyberbane-TalkTopics-CorpoIKnowHowYourBosses", "[Corpo] I used to work for Arasaka counterintel in Night City, before...");
    this.Text("Cyberbane-TalkTopics-MakeItQuickCitizen", "Make it quick, citizen.");
    this.Text("Cyberbane-TalkTopics-DependsWhatYouReAsking", "Depends what you're asking.");
    this.Text("Cyberbane-TalkTopics-SureChoomWhatDoYouNeed", "Sure, choom. What do you need?");
    this.Text("Cyberbane-TalkTopics-ForYouAlways", "For you? Always.");
    this.Text("Cyberbane-TalkTopics-WWhatDoYouWantTo", "W-what do you want to know?");
    this.Text("Cyberbane-TalkTopics-IDonTKnowAnythingI", "I don't know anything. I mean, ask.");
    this.Text("Cyberbane-TalkTopics-OkayOkayWhat", "Okay. Okay. What?");
    this.Text("Cyberbane-TalkTopics-TalkFast", "Talk fast.");
    this.Text("Cyberbane-TalkTopics-YouVeGotAMinuteLess", "You've got a minute. Less.");
    this.Text("Cyberbane-TalkTopics-MakeItQuick", "Make it quick.");
    this.Text("Cyberbane-TalkTopics-WhatAbout", "What about?");
    this.Text("Cyberbane-TalkTopics-Shoot", "Shoot.");
    this.Text("Cyberbane-TalkTopics-Depends", "Depends.");
    this.Text("Cyberbane-TalkTopics-Soon", "Soon.");
    this.Text("Cyberbane-TalkTopics-ToldYouAlreadyThatSAll", "Told you already. That's all I've got.");
    this.Text("Cyberbane-TalkTopics-YouReStandingOnItThat", "You're standing on it. That's where they found them all. Still gives me chills.");
    this.Text("Cyberbane-TalkTopics-RightHereBodiesEverywhereNotLong", "Right here. Bodies everywhere, not long ago. Nobody's been the same.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-TalkTopics-ThisCornerLostTheirBossRight", "This corner? {0} lost their boss right there. Still raw.");
    this.Text("Cyberbane-TalkTopics-WordIsYouReBleedingChoom", "Word is you're bleeding, choom. Get that seen to before somebody finishes the job.");
    this.Text("Cyberbane-TalkTopics-TheWordIsThereSBlood", "The word is there's blood on your jacket. People notice that.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-TalkTopics-ArePushingInRoundHereWon", "{0} are pushing in round here. Won't be quiet much longer.");
    this.Text("Cyberbane-TalkTopics-QuietLatelyTooQuiet", "Quiet lately. Too quiet. The gangs are saving up for something.");
    this.Text("Cyberbane-TalkTopics-NothingPeopleKeepWaitingForSomething", "Nothing. People keep waiting for something to happen.");
    this.Text("Cyberbane-TalkTopics-SameOldNightCitySomebodyS", "Same old Night City. Somebody's always bleeding.");
    this.Text("Cyberbane-TalkTopics-NothingWorthTheBreath", "Nothing worth the breath. Go read the scrollers like everybody else.");
    this.Text("Cyberbane-TalkTopics-CorposUpTopTheRestOf", "Corpos up top, the rest of us down here. Same as it ever was.");
    this.Text("Cyberbane-TalkTopics-SameAsFiveMinutesAgo", "Same as five minutes ago.");
    this.Text("Cyberbane-TalkTopics-NobodyOwnsTheseStreetsNotReally", "Nobody owns these streets. Not really. Ask the corpos up in their towers, they'll tell you different.");
    this.Text("Cyberbane-TalkTopics-DependsWhoSGotTheMost", "Depends who's got the most guns tonight. Ask me again tomorrow.");
    this.Text("Cyberbane-TalkTopics-WeDoDonTForgetIt", "We do. Don't forget it.");
    this.Text("Cyberbane-TalkTopics-YouReStandingOnOurs", "You're standing on ours.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-TalkTopics-RunIt", "{0} run it.");
    this.Text("Cyberbane-TalkTopics-WhatSLeftOfThemAnyway", " What's left of them, anyway.");
    this.Text("Cyberbane-TalkTopics-TheyReBleedingThoughEverybodyCan", " They're bleeding, though. Everybody can see it.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-TalkTopics-WantIt", " {0} want it.");
    this.Text("Cyberbane-TalkTopics-TheyLikeYouFarAsI", " They like you, far as I hear.");
    this.Text("Cyberbane-TalkTopics-AndTheyWantYouDeadSo", " And they want you dead, so.");
    this.Text("Cyberbane-TalkTopics-LikeISaidWatchYourself", "Like I said. Watch yourself.");
    this.Text("Cyberbane-TalkTopics-ACrewOfGIsOn", "A crew of %g is on its way to you. Minutes, maybe less.");
    this.Text("Cyberbane-TalkTopics-GAreSendingTheirBestAfter", "%G are sending their best after you. Real soon.");
    this.Text("Cyberbane-TalkTopics-AnyMinuteNow", "Any minute now.");
    // {0} when
    this.Text("Cyberbane-TalkTopics-GArePuttingACrewTogether", "%G are putting a crew together for you. {0}");
    // {0} a Rival's name
    this.Text("Cyberbane-TalkTopics-IsGettingReadyToComeFor", "{0} is getting ready to come for you.");
    // {0} a Rival's name
    this.Text("Cyberbane-TalkTopics-IsOutLookingForYouAsking", "{0} is out looking for you. Asking around.");
    // {0} a Rival's name
    this.Text("Cyberbane-TalkTopics-HeardWantsAWordWithYou", "Heard {0} wants a word with you. Not a nice one.");
    this.Text("Cyberbane-TalkTopics-NobodyIVeHeardOfLucky", "Nobody I've heard of. Lucky you.");
    this.Text("Cyberbane-TalkTopics-NotThatIKnowDoesnT", "Not that I know. Doesn't mean nobody is.");
    this.Text("Cyberbane-TalkTopics-QuietFarAsIHear", "Quiet, far as I hear.");
    this.Text("Cyberbane-TalkTopics-Somebody", "somebody");
    this.Text("Cyberbane-TalkTopics-OursAreComingForYouYou", "Ours are coming for you. You didn't hear it from me.");
    this.Text("Cyberbane-TalkTopics-YouLlFindOut", "You'll find out.");
    this.Text("Cyberbane-TalkTopics-ISaidWhatISaid", "I said what I said.");
    this.Text("Cyberbane-TalkTopics-HavenTHeardAThingWorth", "Haven't heard a thing worth selling.");
    this.Text("Cyberbane-TalkTopics-NobodySTalkingAboutThemNot", "Nobody's talking about them. Not to me.");
    this.Text("Cyberbane-TalkTopics-AlreadySaidTooMuchToday", "Already said too much today.");
    this.Text("Cyberbane-TalkTopics-AskMeTomorrowTooManyEars", "Ask me tomorrow. Too many ears around.");
    this.Text("Cyberbane-TalkTopics-HeardYouVeBeenAskingAbout", "Heard you've been asking about me. Here I am. Come find out.");
    this.Text("Cyberbane-TalkTopics-OneOfMineSaysYouWere", "One of mine says you were asking. Bad idea.");
    this.Text("Cyberbane-TalkTopics-IDonTSellOutMy", "I don't sell out my own.");
    this.Text("Cyberbane-TalkTopics-AskMeAgainAndSeeWhat", "Ask me again and see what happens.");
    this.Text("Cyberbane-TalkTopics-YouThinkIDRatWalk", "You think I'd rat? Walk away.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-ForYouEddiesFirst", "For you? {0}. Eddies first.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-AndIRememberEverything", "{0} and I remember everything.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-SellingOutMyOwnCosts", "Selling out my own costs. {0}.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-AndYouNeverHeardMyName", "{0}, and you never heard my name.");
    // {0} a name, {1} the price, with its currency
    this.Text("Cyberbane-TalkTopics-YeahIKnowWhere", "{0}? Yeah, I know where. {1}.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-ThatOneAndTheyReYours", "That one? {0} and they're yours.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-WorthEveryEddieTrustMe", "{0}. Worth every eddie, trust me.");
    // {0} a name
    this.Text("Cyberbane-TalkTopics-ThatOneWhoSoldYouS", "That one who sold you {0}'s hiding place? Sold you a story. Nobody's been there.");
    // {0} a name, {1} where, with its own word ("in Kabuki")
    this.Text("Cyberbane-TalkTopics-SHoledUpSwearIt", "{0}'s holed up {1}. Swear it.");
    // {0} a name, {1} where, with its own word ("in Kabuki")
    this.Text("Cyberbane-TalkTopics-LastIHeardWasGoLook", "Last I heard, {0} was {1}. Go look.");
    this.Text("Cyberbane-TalkTopics-TheyMoveAroundCanTPin", "They move around. Can't pin them for you, not today.");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-TalkTopics-SHoledUp", "{0}'s holed up {1}.{2}");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-TalkTopics-LyingLowDonTSayWhere", "{0}? Lying low {1}. Don't say where you heard it.{2}");
    // {0} a name, {1} place, {2} pin
    this.Text("Cyberbane-TalkTopics-SawLastNight", "Saw {0} {1}. Last night.{2}");
    // {0} a name
    this.Text("Cyberbane-TalkTopics-HeardYouReAfterIMight", "Heard you're after {0}. I might know where they're lying low. For a price.");
    // {0} a name
    this.Text("Cyberbane-TalkTopics-YouReTheOneLookingFor", "You're the one looking for {0}, right? I know a thing or two. Costs, though.");
    // {0} a name
    this.Text("Cyberbane-TalkTopics-WordIsYouWantICould", "Word is you want {0}. I could help with that, if you make it worth my while.");
    this.Text("Cyberbane-TalkTopics-ForgetItNothingToSellAnymore", "Forget it. Nothing to sell anymore.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-FineDonTPushIt", "Fine. {0}. Don't push it.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-AlrightAlright", "Alright, alright. {0}.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-FinalOffer", "{0}. Final offer.");
    this.Text("Cyberbane-TalkTopics-ForgetItDealSOff", "Forget it. Deal's off.");
    this.Text("Cyberbane-TalkTopics-YouKnowWhatFindOutYourself", "You know what? Find out yourself.");
    // {0} the price, with its currency
    this.Text("Cyberbane-TalkTopics-NowItSWantToTry", "Now it's {0}. Want to try again?");
    this.Text("Cyberbane-TalkTopics-TakeItOrLeaveIt", "Take it or leave it.");
    this.Text("Cyberbane-TalkTopics-ThatSThePriceNotA", "That's the price. Not a cent less.");
    this.Text("Cyberbane-TalkTopics-NothingToTellAnymore", "Nothing to tell anymore.");
    this.Text("Cyberbane-TalkTopics-NiceTryPriceJustWentTo", "Nice try. Price just went to nothing, because you get nothing.");
    this.Text("Cyberbane-TalkTopics-ThreatenMeAgainGoOn", "Threaten me again. Go on.");
    this.Text("Cyberbane-TalkTopics-ThatSNotHowThisWorks", "That's not how this works.");
    this.Text("Cyberbane-TalkTopics-ANomadShouldVeGuessedFrom", "A nomad. Should've guessed from the smell.");
    this.Text("Cyberbane-TalkTopics-YourClanIsnTWelcomeHere", "Your clan isn't welcome here, nomad.");
    this.Text("Cyberbane-TalkTopics-YeahThenYouKnowHowIt", "Yeah? Then you know how it works round here.");
    this.Text("Cyberbane-TalkTopics-HuhThoughtYouLookedFamiliar", "Huh. Thought you looked familiar.");
    this.Text("Cyberbane-TalkTopics-StreetKidHuhRespect", "Street kid, huh. Respect.");
    this.Text("Cyberbane-TalkTopics-FamilySFamilyYouNeedAnything", "Family's family. You need anything, you come to us.");
    this.Text("Cyberbane-TalkTopics-TheRoadBroughtYouBackHuh", "The road brought you back, huh? Good.");
    this.Text("Cyberbane-TalkTopics-ThenYouKnowTheyDSell", "Then you know they'd sell us both out for a quarter point. Fine. We talk.");
    this.Text("Cyberbane-TalkTopics-ExCorpoDidnTThinkYou", "Ex-corpo. Didn't think you'd get it. Maybe you do.");
  }

  // ---- Witnesses -------------------------------------------------------------------------------------------
  protected func DefineWitnesses() -> Void {
    this.Text("Cyberbane-Witnesses-Them", "them");
    this.Text("Cyberbane-Witnesses-Witness", "Witness");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Witnesses-OhThatWasOneOfThey", "Oh, that was one of {0}. They're gonna want to know about this.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Witnesses-ISawThatISawYour", "I saw that. I saw your face. {0} pay for faces.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Witnesses-SomebodySGotToTellMight", "Somebody's got to tell {0}. Might as well be me.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Witnesses-NobodySawNothingRightWrongI", "Nobody saw nothing, right? Wrong. I'm telling {0}.");
    // {0} the gang ("the Mox"), {1} where
    this.Text("Cyberbane-Witnesses-SomebodyRanToTheyKnowYou", "Somebody ran to {0}. They know you were in {1}.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Witnesses-SomebodyRanToTheyKnowIt", "Somebody ran to {0}. They know it was you.");
    this.Text("Cyberbane-Witnesses-THEM", "THEM");
    // {0} who, or "THEM", {1} a length of time ("2h"), in capitals
    this.Text("Cyberbane-Witnesses-AWITNESSISRUNNINGTO", "A WITNESS IS RUNNING TO {0}   -   {1}");
  }

  // ---- Births ----------------------------------------------------------------------------------------------
  protected func DefineBirths() -> Void {
    // {0} a name
    this.Text("Cyberbane-Births-HasYourNameNowThatIs", "{0} has your name now. That is on you.");
    // {0} the name of the one V killed
    this.Text("Cyberbane-Births-YouPutInTheGroundFamily", "You put {0} in the ground. Family doesn't forget. I know how you fight now.");
    // {0} a name
    this.Text("Cyberbane-Births-WalkedAwayFromYouBreathingThey", "{0} walked away from you breathing. They will not forget it.");
    // {0} a name
    this.Text("Cyberbane-Births-GotClearOfYouYouHave", "{0} got clear of you. You have not seen the last of them.");
    // {0} a name, {1} the name of the one V killed
    this.Text("Cyberbane-Births-PicksUpWhereLeftOff", "{0} picks up where {1} left off.");
  }

  // ---- DeathLedger -----------------------------------------------------------------------------------------
  protected func DefineDeathLedger() -> Void {
    // {0} a Rival's name
    this.Text("Cyberbane-DeathLedger-PutYouInTheGroundOnce", "{0} put you in the ground once. Remember that next time.");
  }

  // ---- Hierarchy -------------------------------------------------------------------------------------------
  protected func DefineHierarchy() -> Void {
    this.Text("Cyberbane-Hierarchy-LEADER", "LEADER");
    this.Text("Cyberbane-Hierarchy-LT", "LT");
    this.Text("Cyberbane-Hierarchy-LIEUTENANT", "LIEUTENANT");
    // {0} a Rival's name
    this.Text("Cyberbane-Hierarchy-RunsUsNowNothingAboutYou", "{0} runs us now. Nothing about you has changed.");
    this.Text("Cyberbane-Hierarchy-Burned", "burned");
    this.Text("Cyberbane-Hierarchy-Fried", "fried");
    this.Text("Cyberbane-Hierarchy-CutUp", "cut up");
    this.Text("Cyberbane-Hierarchy-ShotUp", "shot up");
  }

  // ---- RivalLife -------------------------------------------------------------------------------------------
  protected func DefineRivalLife() -> Void {
    this.Text("Cyberbane-RivalLife-TheVoicesKnowYourName", "The voices know your name.");
    this.Text("Cyberbane-RivalLife-CanTStopWonTStop", "Can't stop. Won't stop. Hear it?");
    this.Text("Cyberbane-RivalLife-EverythingSSoLoudYouFirst", "Everything's so loud. You first.");
    this.Text("Cyberbane-RivalLife-IWatchedYourBackIKnow", "I watched your back. I know where it's soft.");
    this.Text("Cyberbane-RivalLife-YouNeverPaidMeWhatI", "You never paid me what I was worth.");
    this.Text("Cyberbane-RivalLife-ILearnedEverythingFromYouIncluding", "I learned everything from you. Including this.");
    this.Text("Cyberbane-RivalLife-BloodPaysForBlood", "Blood pays for blood.");
    this.Text("Cyberbane-RivalLife-ICarryThemWithMeEvery", "I carry them with me. Every step.");
    this.Text("Cyberbane-RivalLife-YouTookOneOfOursI", "You took one of ours. I'm taking you.");
    this.Text("Cyberbane-RivalLife-YouShouldHaveFinishedIt", "You should have finished it.");
    this.Text("Cyberbane-RivalLife-MercySTheLastMistakeYou", "Mercy's the last mistake you'll make.");
    this.Text("Cyberbane-RivalLife-IWokeUpYouWonT", "I woke up. You won't.");
    this.Text("Cyberbane-RivalLife-LieDownYouKnowHowThis", "Lie down. You know how this goes.");
    this.Text("Cyberbane-RivalLife-AgainFineSameEnding", "Again? Fine. Same ending.");
    this.Text("Cyberbane-RivalLife-IVeDoneThisBefore", "I've done this before.");
    this.Text("Cyberbane-RivalLife-NobodyWalksAwayFromMeTwice", "Nobody walks away from me twice.");
    this.Text("Cyberbane-RivalLife-MyStreetMyRulesMyKill", "My street. My rules. My kill.");
    this.Text("Cyberbane-RivalLife-YouReJustAStoryThey", "You're just a story they tell. I'm the ending.");
    this.Text("Cyberbane-RivalLife-StillBreathingBetThatBugsYou", "Still breathing. Bet that bugs you.");
    this.Text("Cyberbane-RivalLife-EveryScarSAPromise", "Every scar's a promise.");
    this.Text("Cyberbane-RivalLife-IKeepComingBackYouKeep", "I keep coming back. You keep running out of luck.");
    this.Text("Cyberbane-RivalLife-NothingPersonalJustBusiness", "Nothing personal. Just business.");
    this.Text("Cyberbane-RivalLife-NightCitySTooSmallFor", "Night City's too small for both of us.");
    this.Text("Cyberbane-RivalLife-YouMadeItPersonal", "You made it personal.");
    this.Text("Cyberbane-RivalLife-WaitingForYouAtTheirPlace", "Waiting for you at their place, ready. The street knows you called them out.");
    this.Text("Cyberbane-RivalLife-OwesYouTheirLifeAndKnows", "Owes you their life, and knows it. Keeps their head down.");
    this.Text("Cyberbane-RivalLife-LeftNightCityNobodyExpectsThem", "Left Night City. Nobody expects them back.");
    this.Text("Cyberbane-RivalLife-SquareWithYou", "Square with you now. Word is they've let it go.");
    this.Text("Cyberbane-RivalLife-DeadPeopleStillTalkAboutHow", "Dead. People still talk about how.");
    this.Text("Cyberbane-RivalLife-GoneQuietNobodySSeenThem", "Gone quiet. Nobody's seen them in a while.");
    this.Text("Cyberbane-RivalLife-OutLookingForYouAskingEverybody", "Out looking for you. Asking everybody where you sleep.");
    this.Text("Cyberbane-RivalLife-GettingTheirPeopleTogetherYouLl", "Getting their people together. You'll hear from them soon.");
    // {0} when ("tonight", "in 2 days")
    this.Text("Cyberbane-RivalLife-LickingTheirWoundsBack", "Licking their wounds. Back {0}.");
    this.Text("Cyberbane-RivalLife-AroundKeepingTheirEarsOpenFor", "Around. Keeping their ears open for your name.");
    this.Text("Cyberbane-RivalLife-ThatSThem", "That's them!");
    // {0} a name
    this.Text("Cyberbane-RivalLife-ThatSTheOnePutDown", "That's the one {0} put down before!");
    // {0} a name
    this.Text("Cyberbane-RivalLife-ThatSThemTheOneWalked", "That's them. The one {0} walked away from.");
    // {0} a name
    this.Text("Cyberbane-RivalLife-ThatSWhoDidItWants", "That's who did it. {0} wants them.");
    this.Text("Cyberbane-RivalLife-NowhereNearHereTheyWouldAgree", "nowhere near here they would agree to meet. Try somewhere else.");
    // {0} the place, capital first letter, {1} meant, {2} pin, {3} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-RivalLife-YouAndMeILlBe", "You and me. {0}.{1} I'll be waiting.{2} {3}");
    // {0} the place, capital first letter, {1} pin, {2} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-RivalLife-GotYourMessageComeAndTry", "Got your message. {0}. Come and try.{1} {2}");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalLife-TheyNamedThePlaceAndYou", "They named the place, and you went. {0} didn't walk away from it.");
    this.Text("Cyberbane-RivalLife-SpareWalkAwayNextTimeI", "[Spare] Worked out this time. Don't get used to it.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalLife-CollectYouOweMeYourLife", "[Collect: where's {0}?] You owe me. Big time.");
    this.Text("Cyberbane-RivalLife-ExileLeaveNightCityTonightDon", "[Exile] Go on, get outta here.");
    this.Text("Cyberbane-RivalLife-HumiliateLookAtYouCrawlingEverybody", "[Humiliate] Look at you. Crawling. Everybody's going to hear about this.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalLife-SetOnIsTheOneYou", "[Set on {0}] Think I might know where to find what you're looking for.");
    this.Text("Cyberbane-RivalLife-NotYetStayDownIHaven", "[Not yet] Just stay put an' quiet.");
    this.Text("Cyberbane-RivalLife-OkayOkayIMGoneYou", "Okay. Okay. I'm gone. You'll never see me again.");
    this.Text("Cyberbane-RivalLife-FineNightCitySYoursI", "Fine. Night City's yours. I'm done.");
    this.Text("Cyberbane-RivalLife-ThisIsMyCityILl", "This is my city. I'll crawl back if I have to.");
    this.Text("Cyberbane-RivalLife-RunFromYouNever", "Run? From you? Never.");
    this.Text("Cyberbane-RivalLife-IDonTKnowAnythingWorth", "I don't know anything worth my life. I swear.");
    // {0} a tip as spoken, a sentence
    this.Text("Cyberbane-RivalLife-WeReEven", "{0} We're even.");
    // {0} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-RivalLife-IWonTForgetThis", "...I won't forget this. {0}");
    this.Text("Cyberbane-RivalLife-WhyDoesnTMatterIOwe", "Why? ...Doesn't matter. I owe you.");
  }

  // ---- RivalMoments ----------------------------------------------------------------------------------------
  protected func DefineRivalMoments() -> Void {
    this.Text("Cyberbane-RivalMoments-SubdermalArmour", "subdermal armour");
    this.Text("Cyberbane-RivalMoments-DermalPlating", "dermal plating");
    this.Text("Cyberbane-RivalMoments-AFirewall", "a firewall");
    this.Text("Cyberbane-RivalMoments-ReinforcedTendons", "reinforced tendons");
    this.Text("Cyberbane-RivalMoments-SmokeFilterOptics", "smoke-filter optics");
    this.Text("Cyberbane-RivalMoments-CouldnTFinishItForThem", "Couldn't... finish it. For them.");
    this.Text("Cyberbane-RivalMoments-TellMyFamilyITried", "Tell my family... I tried.");
    this.Text("Cyberbane-RivalMoments-SameAsThemSameAsThem", "Same as them. Same... as them.");
    this.Text("Cyberbane-RivalMoments-BeatYouOnceNobodyCanTake", "Beat you once. Nobody... can take that.");
    this.Text("Cyberbane-RivalMoments-ShouldVeStayedDownTheFirst", "Should've stayed down... the first time.");
    this.Text("Cyberbane-RivalMoments-LuckyYouGotLucky", "Lucky. You got... lucky.");
    this.Text("Cyberbane-RivalMoments-RanOutOfRoad", "Ran out of road.");
    this.Text("Cyberbane-RivalMoments-ThoughtIDAlwaysGetAway", "Thought I'd always... get away.");
    this.Text("Cyberbane-RivalMoments-EveryTimeButThisOne", "Every time... but this one.");
    this.Text("Cyberbane-RivalMoments-YouLetMeLiveShouldVe", "You let me live... should've left it there.");
    this.Text("Cyberbane-RivalMoments-SecondChanceWastedIt", "Second chance... wasted it.");
    this.Text("Cyberbane-RivalMoments-MercyAndThenThis", "Mercy... and then this.");
    this.Text("Cyberbane-RivalMoments-AtLeastNobodySLaughingNow", "At least... nobody's laughing now.");
    this.Text("Cyberbane-RivalMoments-WorthItToSeeYourFace", "Worth it... to see your face.");
    this.Text("Cyberbane-RivalMoments-ToldYouIDComeBack", "Told you... I'd come back.");
    this.Text("Cyberbane-RivalMoments-NightCityRemembersMe", "Night City... remembers me.");
    this.Text("Cyberbane-RivalMoments-NotLikeThis", "Not like this...");
    this.Text("Cyberbane-RivalMoments-YouLlSeeMeAgain", "You'll... see me again.");
    this.Text("Cyberbane-RivalMoments-IStillSmellTheSmokeBecause", "I still smell the smoke because of you!");
    this.Text("Cyberbane-RivalMoments-YouBurnedMeIDonT", "You burned me. I don't burn twice!");
    this.Text("Cyberbane-RivalMoments-RememberTheFireIDo", "Remember the fire? I do!");
    this.Text("Cyberbane-RivalMoments-StillGotYourBladeMarksCome", "Still got your blade marks. Come add some!");
    this.Text("Cyberbane-RivalMoments-CutMeOnceNotAgain", "Cut me once. Not again!");
    this.Text("Cyberbane-RivalMoments-IWearYourScarsYouLl", "I wear your scars. You'll wear mine!");
    this.Text("Cyberbane-RivalMoments-StayOutOfMyHeadThis", "Stay out of my head this time!");
    this.Text("Cyberbane-RivalMoments-FryMeAgainTryIt", "Fry me again? Try it!");
    this.Text("Cyberbane-RivalMoments-IPaidForAFirewallBecause", "I paid for a firewall because of you!");
    this.Text("Cyberbane-RivalMoments-YouRememberHowThisEnds", "You remember how this ends!");
    this.Text("Cyberbane-RivalMoments-DownYouGoAgain", "Down you go. Again.");
    this.Text("Cyberbane-RivalMoments-SameAsLastTimeMerc", "Same as last time, merc!");
    this.Text("Cyberbane-RivalMoments-CaughtYouThisTime", "Caught you this time!");
    this.Text("Cyberbane-RivalMoments-NoRunningToday", "No running today!");
    this.Text("Cyberbane-RivalMoments-YouCanTLoseMe", "You can't lose me!");
    this.Text("Cyberbane-RivalMoments-NobodyLaughsAtMeNobody", "Nobody laughs at me! Nobody!");
    this.Text("Cyberbane-RivalMoments-WhoSCrawlingNow", "Who's crawling now?!");
    this.Text("Cyberbane-RivalMoments-SayItAgainSayIt", "Say it again! Say it!");
    this.Text("Cyberbane-RivalMoments-ThisIsForMyFamily", "This is for my family.");
    this.Text("Cyberbane-RivalMoments-YouLetMeWalkLastTime", "You let me walk last time. Big mistake.");
    this.Text("Cyberbane-RivalMoments-Once", "once");
    // {0} a number
    this.Text("Cyberbane-RivalMoments-Times", "{0} times");
    // {0} how many times ("once", "3 times")
    this.Text("Cyberbane-RivalMoments-GotAwayFromYouNotRunning", "Got away from you {0}. Not running today.");
    this.Text("Cyberbane-RivalMoments-IStillHaveTheScarsYou", "I still have the scars you gave me.");
    // {0} a name
    this.Text("Cyberbane-RivalMoments-WantsALookAtYouFirst", "{0} wants a look at you first. Talk to them to face them down, or draw.");
    // The approach (Rivals/Approach.reds): how far a Rival on their way to V has come, for the Hub's line below.
    this.Text("Cyberbane-Approach-AskingAround", "asking around about you");
    this.Text("Cyberbane-Approach-OnYourTrail", "on your trail");
    this.Text("Cyberbane-Approach-Close", "close, waiting for their moment");
    // The Hub's Rival line. {0} the line's name ("RIVAL"), {1} the Rival's name, {2} how far they have come (one of the
    // three above), {3} the time to the next stage (LaneClock only); the last slot is the day's tally, with its own
    // spacing in front, often empty.
    this.Text("Cyberbane-Approach-Lane", "{0}   {1}  {2}{3}");
    this.Text("Cyberbane-Approach-LaneClock", "{0}   {1}  {2}  {3}{4}");
    // The Rival's file in the Hub while they come, one for each stage.
    this.Text("Cyberbane-Approach-ComingWord", "Coming for you: asking around about you.");
    this.Text("Cyberbane-Approach-ComingTrail", "Coming for you: on your trail.");
    this.Text("Cyberbane-Approach-ComingClose", "Coming for you: close, waiting for their moment.");
    // What they text when they have a plan of their own. {0} where V is, as "Watson".
    this.Text("Cyberbane-Approach-PlanPeopleFirst", "Heard you're in {0}. My people will find you first. Then me.");
    // The note as they walk up. {0} their name, {1} their gang, {2} their rank (1 to 4), {3} one of the History lines
    // below. TitleNoGang for a Rival of no gang: {0} name, {1} rank, {2} history.
    this.Text("Cyberbane-Approach-Title", "{0}. {1}, rank {2}. {3}");
    this.Text("Cyberbane-Approach-TitleNoGang", "{0}, rank {1}. {2}");
    this.Text("Cyberbane-Approach-HistoryFirstTime", "First time you meet.");
    // The other three: {0} a number, 1 or more.
    this.Text("Cyberbane-Approach-HistoryMet", "Meetings before this one: {0}.");
    this.Text("Cyberbane-Approach-HistoryGotAway", "Times they got away from you: {0}.");
    this.Text("Cyberbane-Approach-HistoryPutYouDown", "Times they put you down: {0}.");
    // V slipped them by car. {0} their name.
    this.Text("Cyberbane-Approach-Slipped", "You lost {0}, for now. They're back on your trail.");
    // Sentences after the Coming line on the Rival's file. LaidLowCost: {0} 1 or 2. StakeWin: {0} an amount of eddies.
    // StakeLose: {0} the rank they would reach (2 to 4).
    this.Text("Cyberbane-Approach-LaidLowCost", "You laid low on them: {0} more of their people come along.");
    this.Text("Cyberbane-Approach-StakeWin", "Kill them: {0} eddies once word gets round.");
    this.Text("Cyberbane-Approach-StakeLose", "If they get away or put you down, they climb to rank {0}.");
    // What the meeting came to, once the fight is over: one of the first six, then the sentences below it that are
    // true. {0} their name.
    this.Text("Cyberbane-Approach-AfterRan", "{0} got away.");
    this.Text("Cyberbane-Approach-AfterLost", "You lost {0}.");
    this.Text("Cyberbane-Approach-AfterSpared", "You let {0} live.");
    this.Text("Cyberbane-Approach-AfterKilledV", "{0} put you down.");
    this.Text("Cyberbane-Approach-AfterSlain", "{0} is dead.");
    this.Text("Cyberbane-Approach-AfterSlainByV", "{0} is dead, by your hand.");
    // {0} their new rank.
    this.Text("Cyberbane-Approach-AfterRank", "Rank {0} now.");
    // {0} trait names (the Cyberbane-Traits- lines), joined by commas.
    this.Text("Cyberbane-Approach-AfterTraits", "What it left them: {0}.");
    this.Text("Cyberbane-Approach-AfterBack", "They'll be back.");
    this.Text("Cyberbane-Approach-AfterNotToday", "They won't come looking for you again today.");
    this.Text("Cyberbane-Approach-AfterOwes", "They owe you now.");
    this.Text("Cyberbane-RivalMoments-MyFamily", "my family");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-RivalMoments-EverybodyStopIWantToLook", "Everybody stop. I want to look at the one who killed {0} before I do this.");
    // {0} you
    this.Text("Cyberbane-RivalMoments-AgainYouRememberHowThisEnded", "Again, {0}? You remember how this ended last time. Look at me first.");
    this.Text("Cyberbane-RivalMoments-YouLetMeWalkOnceHold", "You let me walk once. Hold it, everybody. I want to see if that was mercy or a mistake.");
    // {0} you
    this.Text("Cyberbane-RivalMoments-NobodyMoveLastTimeIRan", "Nobody move. Last time I ran from {0}. Not today. Today we talk first.");
    // {0} you
    this.Text("Cyberbane-RivalMoments-SoYouReDonTReach", "So you're {0}. Don't reach for it yet. I want a look at you first.");
    // {0} the district ("Kabuki"), capital first letter
    this.Text("Cyberbane-RivalMoments-YouAndMeHandsWhereI", "{0}, you and me. Hands where I can see them.");
    this.Text("Cyberbane-RivalMoments-DonTReachForItYet", "Don't reach for it yet. Look at me first.");
    this.Text("Cyberbane-RivalMoments-EverybodyStopIWantToSee", "Everybody stop. I want to see this one's face.");
    // A Rival opening a facedown with what they did to one of V's crew. {0} the crew member's first name
    this.Text("Cyberbane-RivalMoments-OpenCrewDowned", "How's {0}? Still feel where I put them down? Tell them I asked.");
    // A Rival opening a facedown with a scar V gave them last time: a bullet, a blade, fire, a fried head.
    this.Text("Cyberbane-RivalMoments-OpenScarShot", "I still carry your bullet. Came to give it back. Nobody move yet.");
    this.Text("Cyberbane-RivalMoments-OpenScarCut", "See this scar? Your blade. I look at it every morning. Look at it with me.");
    this.Text("Cyberbane-RivalMoments-OpenScarBurned", "You set me on fire. I still smell it when I sleep. Hold still, I want you to see it.");
    this.Text("Cyberbane-RivalMoments-OpenScarFried", "You cooked my head last time. Ripper says I'm lucky. I don't feel lucky.");
    // A Rival opening a facedown with where V got away from them. {0} the district
    // A Rival badly hurt mid-fight, shouted at V: defiant, or losing their nerve.
    this.Text("Cyberbane-RivalMoments-HurtDefiant1", "That all you've got? I've bled worse in a bar fight.");
    this.Text("Cyberbane-RivalMoments-HurtDefiant2", "Look at me. Still standing. Remember that.");
    this.Text("Cyberbane-RivalMoments-HurtDefiant3", "First blood's yours. Last one's mine.");
    this.Text("Cyberbane-RivalMoments-HurtShaken1", "Okay. Okay, this was a mistake.");
    this.Text("Cyberbane-RivalMoments-HurtShaken2", "Somebody get me out of here! Anybody!");
    this.Text("Cyberbane-RivalMoments-HurtShaken3", "Not like this. Not by you.");
    this.Text("Cyberbane-RivalMoments-OpenLostThem", "You lost me in {0}. Took me a while to find you again. Worth it.");
    this.Text("Cyberbane-RivalMoments-BossIsGoingDownForgetThe", "Boss is going down! Forget the deal, take them!");
    // {0} a name
    this.Text("Cyberbane-RivalMoments-NobodyPutsInTheGroundLight", "Nobody puts {0} in the ground. Light them up!");
    this.Text("Cyberbane-RivalMoments-ThatSEnoughFairSOver", "That's enough. Fair's over. Get them!");
    this.Text("Cyberbane-RivalMoments-WeSaidWeDStayOut", "We said we'd stay out. We lied. Drop them!");
    this.Text("Cyberbane-RivalMoments-ThatSNotHowThisWorks", "That's not how this works! Get them!");
    this.Text("Cyberbane-RivalMoments-NoRulesThenLightThemUp", "No rules then. Light them up!");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-AskedForAFairFightAnd", "{0} asked for a fair fight and got one. Their people watched them lose.");
    this.Text("Cyberbane-RivalMoments-StareThemDownLookAtMe", "[Stare them down] Gonna regret this.");
    this.Text("Cyberbane-RivalMoments-DrawLetSGo", "[Draw] Any last words?");
    this.Text("Cyberbane-RivalMoments-WalkAwayNotToday", "[Walk away] Gotta get goin'.");
    this.Text("Cyberbane-RivalMoments-JustYouAndMeTellYour", "[Just you and me] Tell your people to stay out of it.");
    this.Text("Cyberbane-RivalMoments-CallItEvenILetYou", "[Call it even] But with this, we're even.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-AskWhereSThenWeRe", "[Ask] Where's {0}? Then we're done.");
    this.Text("Cyberbane-RivalMoments-ExileGetOutOfNightCity", "[Exile] Go on, get outta here.");
    this.Text("Cyberbane-RivalMoments-FineFINELetSGetThis", "...Fine. FINE. Let's get this over with.");
    this.Text("Cyberbane-RivalMoments-DonTDonTLookAt", "Don't... don't look at me like that.");
    this.Text("Cyberbane-RivalMoments-ThatSItThatSThe", "That's it? That's the look everybody's scared of?");
    this.Text("Cyberbane-RivalMoments-YouBlinkedTakeThem", "You blinked. Take them!");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-HadYouAndLetYouWalk", "{0} had you and let you walk. Once. The street's talking about why.");
    this.Text("Cyberbane-RivalMoments-GoOnThenThisOnceNext", "Go on, then. This once. Next time there's no talking.");
    this.Text("Cyberbane-RivalMoments-WalkIWantEverybodyToSee", "Walk. I want everybody to see you walk away from me.");
    this.Text("Cyberbane-RivalMoments-NobodyTouchesThisOneItS", "Nobody touches this one. It's between them.");
    this.Text("Cyberbane-RivalMoments-JustYouAndMeThenNobody", "Just you and me, then. Nobody else.");
    this.Text("Cyberbane-RivalMoments-FairEnoughBackOffAllOf", "Fair enough. Back off, all of you. This one's mine.");
    this.Text("Cyberbane-RivalMoments-FairFightsAreForPeopleWho", "Fair fights are for people who can afford to lose.");
    this.Text("Cyberbane-RivalMoments-WhyWouldIDoThatGet", "Why would I do that? Get them!");
    this.Text("Cyberbane-RivalMoments-EvenFineDonTComeLooking", "...Even. Fine. Don't come looking for me.");
    this.Text("Cyberbane-RivalMoments-WeReSquareIMDone", "We're square. I'm done with you.");
    this.Text("Cyberbane-RivalMoments-EvenYouDonTGetTo", "Even? You don't get to decide that.");
    this.Text("Cyberbane-RivalMoments-IDonTKnowAnythingI", "I don't know anything. I swear. Just... let me go.");
    // {0} a tip as spoken, a sentence
    this.Text("Cyberbane-RivalMoments-NowWeReDone", "{0} Now we're done.");
    this.Text("Cyberbane-RivalMoments-OkayIMGoneYouLl", "Okay. I'm gone. You'll never see me again.");
    this.Text("Cyberbane-RivalMoments-NightCitySYoursIM", "Night City's yours. I'm out.");
    this.Text("Cyberbane-RivalMoments-YourFuneral", "Your funeral.");
    this.Text("Cyberbane-RivalMoments-Finally", "Finally.");
    this.Text("Cyberbane-RivalMoments-IMDoneIMDone", "...I'm done. I'm done with all of it.");
    this.Text("Cyberbane-RivalMoments-NobodyWillEverLookAtMe", "Nobody will ever look at me the same. I'm out.");
    this.Text("Cyberbane-RivalMoments-LaughGoOnILlRemember", "Laugh. Go on. I'll remember every second of this.");
    this.Text("Cyberbane-RivalMoments-YouLlPayForThisEvery", "You'll pay for this. Every word of it.");
    this.Text("Cyberbane-RivalMoments-Kneeler", "Kneeler");
    this.Text("Cyberbane-RivalMoments-Doormat", "Doormat");
    this.Text("Cyberbane-RivalMoments-SecondPlace", "Second Place");
    this.Text("Cyberbane-RivalMoments-TheFloor", "the Floor");
    this.Text("Cyberbane-RivalMoments-DustEater", "Dust Eater");
    this.Text("Cyberbane-RivalMoments-LapDog", "Lap Dog");
    this.Text("Cyberbane-RivalMoments-GlassJaw", "Glass Jaw");
    this.Text("Cyberbane-RivalMoments-Crawler", "Crawler");
    this.Text("Cyberbane-RivalMoments-Pushover", "Pushover");
    this.Text("Cyberbane-RivalMoments-IDonTKnowWhoYou", "I don't know who you mean.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-YeahIVeWantedThatOne", "{0}? ...Yeah. I've wanted that one for a long time.");
    this.Text("Cyberbane-RivalMoments-TheirGun", "their gun");
    // {0} what they carry ("their gun"), {1} a Rival's name
    this.Text("Cyberbane-RivalMoments-YouTookOffSomethingToRemember", "you took {0} off {1}. Something to remember them by.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-NothingWorthTaking", "{0} had nothing on them worth taking.");
    // {0} a name, {1} the name of the one who died, {2} a name
    this.Text("Cyberbane-RivalMoments-BuriedWhoeverDidItItWasn", "{0} buried {1}. Whoever did it, it wasn't you, and {2} knows it.");
    // {0} a name, {1} the name of the one who died
    this.Text("Cyberbane-RivalMoments-TrainedWordIsTheyVeGone", "{0} trained {1}. Word is they've gone very quiet since.");
    // {0} a name, {1} the name of the one who died
    this.Text("Cyberbane-RivalMoments-PackedABagTheNightDied", "{0} packed a bag the night {1} died and left Night City.");
    // {0} the name of the one who died, {1} a sentence about what they lost
    this.Text("Cyberbane-RivalMoments-YouKilled", "You killed {0}. {1}");
    this.Text("Cyberbane-RivalMoments-TheyTaughtMeEverythingIM", "They taught me everything. I'm going to use all of it on you.");
    this.Text("Cyberbane-RivalMoments-IMadeThemWhatTheyWere", "I made them what they were. Now I'll make you nothing.");
    this.Text("Cyberbane-RivalMoments-ThereSNothingLeftOfMe", "There's nothing left of me but this. I'm coming.");
    this.Text("Cyberbane-RivalMoments-WeWerePartnersNowIM", "We were partners. Now I'm going to finish what we started.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalMoments-YouLetLiveIWonT", "You let {0} live. I won't forget that. I owe you.");
    this.Text("Cyberbane-RivalMoments-MentorTo", "mentor to");
    this.Text("Cyberbane-RivalMoments-ProtGOf", "protégé of");
    this.Text("Cyberbane-RivalMoments-InLoveWith", "in love with");
    this.Text("Cyberbane-RivalMoments-PartnersWith", "partners with");
    // {0} a Rival's name, {1} a Rival's name, {2} the one who won, {3} the gang that lost
    this.Text("Cyberbane-RivalMoments-YouPointedAtWalkedAwayFrom", "You pointed {0} at {1}. {2} walked away from it; {3} didn't.");
    // {0} the one who won, {1} the gang that lost
    this.Text("Cyberbane-RivalMoments-CaughtUpWithOnlyOneOf", "{0} caught up with {1}. Only one of them walked away. One less name after you, and one bigger.");
    this.Text("Cyberbane-RivalMoments-MissMeSomeBackAlleyRipperdoc", "Miss me? Some back-alley ripperdoc put me back together. More chrome than meat now. I remember everything.");
    this.Text("Cyberbane-RivalMoments-Lazarus", "Lazarus");
    this.Text("Cyberbane-RivalMoments-SecondLife", "Second Life");
    this.Text("Cyberbane-RivalMoments-Stitched", "Stitched");
    this.Text("Cyberbane-RivalMoments-TheRevenant", "the Revenant");
    this.Text("Cyberbane-RivalMoments-BackAgain", "Back Again");
    this.Text("Cyberbane-RivalMoments-Patchwork", "Patchwork");
    this.Text("Cyberbane-RivalMoments-Rebuilt", "Rebuilt");
    // {0} a tip as spoken, a sentence
    this.Text("Cyberbane-RivalMoments-RememberMeIMOutOf", "Remember me? I'm out of the life, but I still hear things. {0} Call it a favour.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-RivalMoments-HeadsUpForOldTimesSake", "Heads up, for old times' sake. {0} still talk about you. They haven't forgotten. Neither have I, but I'm not coming.");
    this.Text("Cyberbane-RivalMoments-ThoughtICouldLeaveItI", "Thought I could leave it. I can't. I'm back in Night City, and we're going to finish this.");
    // {0} a Rival's name, {1} the new chrome, in a few words, capital first letter
    this.Text("Cyberbane-RivalMoments-WentUnderTheKnifeAndThey", "{0} went under the knife. {1}, and they're telling everybody it's for you.");
    this.Text("Cyberbane-RivalMoments-WhereYouPutMyFamilyIn", "Where you put my family in the ground.");
    this.Text("Cyberbane-RivalMoments-WhereYouLeftMeLying", "Where you left me lying.");
  }

  // ---- RivalSystem -----------------------------------------------------------------------------------------
  protected func DefineRivalSystem() -> Void {
    // {0} a Rival's name
    this.Text("Cyberbane-RivalSystem-WordIsWentBackUnderThe", "Word is {0} went back under the knife after you and came out wrong. Cyberpsycho now. Watch yourself.");
    this.Text("Cyberbane-RivalSystem-ARival", "A rival");
    this.Text("Cyberbane-RivalSystem-ARival-2", "a Rival");
    this.Text("Cyberbane-RivalSystem-NotThisTime", "not this time");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalSystem-IsDeadAndEverybodyKnowsWho", "{0} is dead and everybody knows who did it.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalSystem-IsDeadSomebodyGotToThem", "{0} is dead. Somebody got to them before you did.");
    // {0} a Rival's name
    this.Text("Cyberbane-RivalSystem-HasMovedUpWhileYouWere", "{0} has moved up while you were busy elsewhere.");
  }

  // ---- Whereabouts -----------------------------------------------------------------------------------------
  protected func DefineWhereabouts() -> Void {
    this.Text("Cyberbane-Whereabouts-AroundTown", "around town");
    // {0} a name, {1} where, with its own space in front (" in Kabuki"), or nothing, {2} pin
    this.Text("Cyberbane-Whereabouts-HeardYouGotBeefWithOur", "Heard you got beef with {0}. Our people saw them {1} not long ago.{2}");
    // {0} a name, {1} where, with its own space in front (" in Kabuki"), or nothing, {2} pin
    this.Text("Cyberbane-Whereabouts-HasBeenSeenYouWantThem", "{0} has been seen {1}. You want them, they are yours. Nobody here will miss them.{2}");
    // {0} a name, {1} where, with its own space in front (" in Kabuki"), or nothing, {2} pin
    this.Text("Cyberbane-Whereabouts-WordFromOurCornersIsLying", "Word from our corners: {0} is lying low {1}. Do us all a favour.{2}");
    // {0} a name, {1} where, with its own space in front (" in Kabuki"), or nothing, {2} pin
    this.Text("Cyberbane-Whereabouts-SawEarlierHeardTheyHaveIt", "Saw {0} {1} earlier. Heard they have it in for you.{2}");
    // {0} a name, {1} where, with its own space in front (" in Kabuki"), or nothing, {2} pin
    this.Text("Cyberbane-Whereabouts-YourFriendIsHoledUpYou", "Your friend {0} is holed up {1}. You did not hear it from me.{2}");
    // {0} a Rival's name, {1} where, with its own word ("in Kabuki")
    this.Text("Cyberbane-Whereabouts-MovedOnFromTookTooLong", "{0} moved on from {1}. Took too long.");
    this.Text("Cyberbane-Whereabouts-WhereTheyWere", "where they were");
    this.Text("Cyberbane-Whereabouts-NobodyAtThePlaceYetThey", "nobody at the place yet. They only show while you cannot see the spot: back off a little and look away.");
    this.Text("Cyberbane-Whereabouts-NobodyAtThePlaceYetCome", "nobody at the place yet. Come on foot, out of a fight and off any job, and give it a moment.");
    this.Text("Cyberbane-Whereabouts-NobodyAtThePlaceYetThey-2", "nobody at the place yet: the street is too crowded or the story has the stage. Give it a moment.");
    this.Text("Cyberbane-Whereabouts-NobodyHomeTheyKeepHoursOut", "nobody home. They keep hours: out by day, back here after dark.");
    this.Text("Cyberbane-Whereabouts-RIVAL", "RIVAL");
    this.Text("Cyberbane-Whereabouts-SoSomebodySoldMeOutFine", "So somebody sold me out. Fine. Come and get it.");
    this.Text("Cyberbane-Whereabouts-SoldOut2", "Somebody talked. Fine. I'll be waiting.");
    this.Text("Cyberbane-Whereabouts-SoldOut3", "So now you know where I am. Doesn't scare me. Come on, then.");
    // {0} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-Whereabouts-YouCameGood", "You came. Good. {0}");
    this.Text("Cyberbane-Whereabouts-CameToFinishItYourselfGood", "Came to finish it yourself? Good. Saves me the trip.");
    // {0} a name
    this.Text("Cyberbane-Whereabouts-HeardAboutNeverSawYouComing", "Heard about {0}. Never saw you coming. Clean work.");
    // {0} a name
    this.Text("Cyberbane-Whereabouts-WordIsNeverSawItComing", "Word is {0} never saw it coming.");
    // {0} price
    this.Text("Cyberbane-Whereabouts-LeadMovedOn", "{0} moved on to somewhere quieter, not far from where you were told.");
    this.Text("Cyberbane-Whereabouts-LeadGone", "{0} isn't where we said any more, and nobody's seen where they went.");
    this.Text("Cyberbane-Whereabouts-DealKnown", "Looks like you already know where they are. Keep your eddies.");
    this.Text("Cyberbane-Whereabouts-DealOff", "Deal's off. They're not where I thought any more. Keep your money.");
    this.Text("Cyberbane-Whereabouts-DealBroke", "Come back when you've got {0} eddies.");
    this.Text("Cyberbane-Whereabouts-DealNowhere", "Can't pin them down anywhere near you right now. Keep your money.");
    this.Text("Cyberbane-Whereabouts-NotEnoughEddiesForThatIt", "not enough eddies for that. It costs {0} eddies.");
    this.Text("Cyberbane-Whereabouts-NobodyCouldFindThemFromHere", "nobody could find them from here. Try again somewhere else.");
    // {0} a name, {1} price
    this.Text("Cyberbane-Whereabouts-HeardYouReAskingAfterI", "Heard you're asking after {0}. I know where they sleep. {1} eddies and it's yours.");
    // {0} a name, {1} price
    this.Text("Cyberbane-Whereabouts-WeKnowWhereEbAndYou", "{0}? We know where. {1} eddies, and you didn't get it from us.");
    // {0} a name, {1} price
    this.Text("Cyberbane-Whereabouts-WordIsYouWantEbBuys", "Word is you want {0}. {1} eddies buys you an address.");
    // {0} what the street calls V, capital first letter
    this.Text("Cyberbane-Whereabouts-CompanyIsHere", "Company! {0} is here!");
    this.Text("Cyberbane-Whereabouts-WeVeBeenMadeGoGo", "We've been made. Go, go, tell them!");
    // {0} what the street calls V
    this.Text("Cyberbane-Whereabouts-ThatSIMOutOf", "That's {0}. I'm out of here.");
    // {0} a name as an owner ("Rogue's")
    this.Text("Cyberbane-Whereabouts-OneOfPeopleSawYouComing", "One of {0} people saw you coming and ran to warn them. They've moved, not far.");
    // {0} a name
    this.Text("Cyberbane-Whereabouts-KnowsYouReComingNowTheir", "{0} knows you're coming now: their lookout got away. They're holed up a few streets over.");
    // {0} a name
    this.Text("Cyberbane-Whereabouts-GotWarnedAndWentToGround", "{0} got warned and went to ground. Nobody knows where now.");
    // {0} a name, {1} implant
    this.Text("Cyberbane-Whereabouts-IsInARipperdocSChair", "{0} is in a ripperdoc's chair right now, getting {1} put in for you. Catch them outside when they walk out.");
    // {0} a name, {1} implant
    this.Text("Cyberbane-Whereabouts-WordIsWentUnderTheKnife", "Word is {0} went under the knife: {1}. They're laid up by the ripperdoc's, if you hurry.");
    this.Text("Cyberbane-Whereabouts-TheyLlBeThereAfterDark", " They'll be there after dark.");
  }

  // ---- CombatSignals ---------------------------------------------------------------------------------------
  protected func DefineCombatSignals() -> Void {
    this.Text("Cyberbane-CombatSignals-YouShotSomebodyWithTheirHands", "You killed somebody who had given up. People saw.");
    // {0} V's place on the street, a name
    this.Text("Cyberbane-CombatSignals-PeopleHaveStoppedAskingWhoYou", "People have stopped asking who you are. On the street you are {0} now.");
    this.Text("Cyberbane-CombatSignals-YouTookDownSomebodyWhoMattered", "You took down somebody who mattered. That will be around by morning.");
    this.Text("Cyberbane-CombatSignals-YouPutDownAMaxTacOperative", "You put down a MaxTac operative. Nobody does that twice and stays quiet.");
  }

  // ---- Concealment -----------------------------------------------------------------------------------------
  protected func DefineConcealment() -> Void {
    this.Text("Cyberbane-Concealment-ItsDisguiseClassIsNotIn", "its disguise class is not in this build");
    this.Text("Cyberbane-Concealment-IsDisguiseReady", " IsDisguiseReady");
    this.Text("Cyberbane-Concealment-IsFaceDisguiseEnabled", " IsFaceDisguiseEnabled");
    this.Text("Cyberbane-Concealment-IsAffiliationDisguiseEnabled", " IsAffiliationDisguiseEnabled");
    this.Text("Cyberbane-Concealment-DisguiseScore", " DisguiseScore");
    this.Text("Cyberbane-Concealment-Cover", " Cover");
    this.Text("Cyberbane-Concealment-CoverScore", " CoverScore");
    // {0} missing
    this.Text("Cyberbane-Concealment-ItHasNeitherAFaceReading", "it has neither a face reading nor a gang reading Cyberbane can ask for (missing:{0})");
    this.Text("Cyberbane-Concealment-ItsDisguiseSystemIsNotRunning", "its disguise system is not running");
    this.Text("Cyberbane-Concealment-ItHasNotReadYourOutfit", "it has not read your outfit yet");
  }

  // ---- Bounty ----------------------------------------------------------------------------------------------
  protected func DefineBounty() -> Void {
    this.Text("Cyberbane-Bounty-HeavyGuns", "heavy guns");
    this.Text("Cyberbane-Bounty-ACyberdeck", "a cyberdeck");
    this.Text("Cyberbane-Bounty-ALongRifle", "a long rifle");
    this.Text("Cyberbane-Bounty-APistolAndPatience", "a pistol and patience");
    this.Text("Cyberbane-Bounty-Patient", "patient");
    this.Text("Cyberbane-Bounty-Reckless", "reckless");
    this.Text("Cyberbane-Bounty-WorksNights", "works nights");
    this.Text("Cyberbane-Bounty-AProfessional", "a professional");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Bounty-WhoeverPutThePriceOnYou", "Whoever put the price on you is dead. {0}'s money died with them. The board's clean.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Bounty-NoMorePriceOnYourHead", "No more price on your head: {0} isn't around to pay it.");
    this.Text("Cyberbane-Bounty-PaidYourNameSOffThe", "Paid. Your name's off the board. Anybody still coming is coming on their own time.");
    this.Text("Cyberbane-Bounty-MoneyTalksTheContractSWithdrawn", "Money talks. The contract's withdrawn.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Bounty-ThePricePutOnYouIs", "The price {0} put on you is gone. Nobody's collecting.");
    this.Text("Cyberbane-Bounty-YourNameSOffTheBoard", "Your name's off the board. Whoever was paying stopped paying.");
    this.Text("Cyberbane-Bounty-TheBoard", "The board");
    this.Text("Cyberbane-Bounty-WeToldYouToStop", "We told you to stop. ");
    // {0} warned, {1} amount
    this.Text("Cyberbane-Bounty-AContractHasBeenOpenedOn", "{0}A contract has been opened on you. {1} eddies, payable to whoever closes it. It can also be withdrawn, for a price. Think about which you'd rather.");
    // {0} you, {1} amount, {2} the gang ("the Mox")
    this.Text("Cyberbane-Bounty-ThereSAPriceOnYour", "There's a price on your head, {0}. {1} eddies from {2}, and the board's already arguing about who takes it.");
    // {0} the gang ("the Mox"), capital first letter, {1} amount, {2} here
    this.Text("Cyberbane-Bounty-PutEbOnYouEverySolo", "{0} put {1} eddies on you. Every solo in {2} just read your name off the board.");
    // {0} the gang ("the Mox"), {1} amount, {2} here
    this.Text("Cyberbane-Bounty-WordIsWouldPayToSee", "Word is {0} would pay {1} to see you dead. Watch who's watching you in {2}.");
    // {0} amount, {1} you
    this.Text("Cyberbane-Bounty-EddiesOnThatSMoreThan", "{0} eddies on {1}. That's more than most people see in a year, and every gun for hire knows it.");
    // {0} price
    this.Text("Cyberbane-Bounty-NotEnoughEddiesToClearThe", "not enough eddies to clear the price any more. It costs {0} eddies.");
    this.Text("Cyberbane-Bounty-BOUNTYHUNTER", "BOUNTY HUNTER");
    this.Text("Cyberbane-Bounty-BroughtAFriend", " Brought a friend.");
    this.Text("Cyberbane-Bounty-YouReNotEvenOnThe", "You're not even on the board yet. After you, I'm one step higher.");
    // {0} a number, {1} rank
    this.Text("Cyberbane-Bounty-YouReNumberIMNumber", "You're number {0}. I'm number {1}. That changes tonight.");
    // {0} a number
    this.Text("Cyberbane-Bounty-NumberOnTheBoardSomebodyHas", "Number {0} on the board. Somebody has to take it off you.");
    // {0} a bounty hunter's name, {1} rank
    this.Text("Cyberbane-Bounty-Rank", "{0} (rank {1})");
    // {0} an amount of eddies, {1} you, {2} standing, {3} pair
    this.Text("Cyberbane-Bounty-EddiesSaysIFindYouNothing", "{0} eddies says I find you, {1}. Nothing personal. {2}{3}");
    // {0} who put up the price as an owner ("Rogue's"), {1} the hunter's trait, {2}
    // CBHunterKindWord(seed), {3} pair
    this.Text("Cyberbane-Bounty-ITookContractIWorkWith", "I took {0} contract. I work {1}, with {2}. You'll see.{3}");
    // {0} the district ("Kabuki"), {1} an amount of eddies, {2} pair
    this.Text("Cyberbane-Bounty-DonTBotherLeavingIVe", "Don't bother leaving {0}. I've got your face and {1} reasons.{2}");
    // {0} when, {1} you, {2} pair
    this.Text("Cyberbane-Bounty-ILikeWorkingSeeYouSoon", "I like working {0}. See you soon, {1}.{2}");
    // {0} you, {1} standing, {2} pair
    this.Text("Cyberbane-Bounty-SeeYouSoon", "See you soon, {0}. {1}{2}");
    // {0} a name
    this.Text("Cyberbane-Bounty-WasNumberOneOnTheHunters", "{0} was number one on the hunters' ladder. Now you are. The most dangerous merc in Night City, and every solo with a gun knows it.");
    this.Text("Cyberbane-Bounty-TopOfTheBoardNobodyIn", "Top of the board. Nobody in this city is worth more to kill, or harder to.");
    // {0} a name, {1} the district ("Kabuki"), {2} after
    this.Text("Cyberbane-Bounty-CameForYouInAndLost", "{0} came for you in {1} and lost. You're number {2} on the hunters' ladder now.");
    // {0} a bounty hunter's handle, {1} after
    this.Text("Cyberbane-Bounty-TheBoardSBeenRewrittenYou", "The board's been rewritten: you took {0}'s place. Number {1}.");
    // {0} rank, {1} when, with its own space in front (" tonight"), or nothing
    this.Text("Cyberbane-Bounty-SolosAreTalkingYouBeatA", "Solos are talking. You beat a rank {0}{1}, and that makes you one.");
    // {0} a bounty hunter's handle, capital first letter, {1} after
    this.Text("Cyberbane-Bounty-WonTBeCollectingAnythingNow", "{0} won't be collecting anything now. Number {1} on the board is you.");
    // {0} a name, {1} the gang ("the Mox")
    this.Text("Cyberbane-Bounty-YouLeftBreathingTheyReOff", "You left {0} breathing. They're off the board: word is they've signed on with {1} under a new name, and they want you for themselves.");
    // {0} a number
    this.Text("Cyberbane-Bounty-BOUNTYHUNTERRANK", "BOUNTY HUNTER, RANK {0}");
    // {0} amount, {1} who put up the price, {2} an amount of eddies
    this.Text("Cyberbane-Bounty-APriceOnYourHeadEddies", "A price on your head: {0} eddies from {1}. Pay {2} eddies to have it withdrawn, or kill whoever put it up.");
    // {0} a number
    this.Text("Cyberbane-Bounty-YouAreNumberOnTheHunters", "You are number {0} on the hunters' ladder.");
    this.Text("Cyberbane-Bounty-YouAreNotOnTheHunters", "You are not on the hunters' ladder yet.");
    // {0} a bounty hunter's name, {1} a number, {2} the hunter's trait, {3} what kind of hunter
    this.Text("Cyberbane-Bounty-NextToComeForYouRank", " Next to come for you: {0}, rank {1}, {2}, with {3}.");
    this.Text("Cyberbane-Bounty-YouVeCostUsMoreThis", "You've cost us more this month than our security budget allows. This is the only courtesy call you get. Stop.");
    this.Text("Cyberbane-Bounty-WeKnowYourNameWeD", "We know your name. We'd rather not have to put a price on it. Keep away from our people.");
    // {0} what the street calls V, {1} the leader's name, {2} the gang ("the Mox"), {3} pay
    // {0} pay
  }

  // ---- Clashes ---------------------------------------------------------------------------------------------
  protected func DefineClashes() -> Void {
    // {0} the one who won, {1} the gang that lost, {2} here, {3} the one who won
    this.Text("Cyberbane-Clashes-DidYouSeeThatAndWent", "Did you see that? {0} and {1} went at it right here in {2}. {3} walked away.");
    // {0} the gang that lost, capital first letter, {1} the one who won, {2} here
    this.Text("Cyberbane-Clashes-LostACoupleOnTheCorner", "{0} lost a couple on the corner just now. {1} are pushing into {2}.");
    // {0} here, {1} when, with its own space in front (" tonight"), or nothing, {2} the one who won
    this.Text("Cyberbane-Clashes-GangTroubleInCameOutOf", "Gang trouble in {0}{1}. {2} came out of it on top.");
    // {0} the one who won, {1} the gang that lost, {2} here
    this.Text("Cyberbane-Clashes-ThatWasAndWhoeverHoldsNext", "That was {0} and {1}. Whoever holds {2} next week, it won't be quiet.");
  }

  // ---- ClearedStreets --------------------------------------------------------------------------------------
  protected func DefineClearedStreets() -> Void {
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-ClearedStreets-NobodyFromWillStandOnThat", "Nobody from {0} will stand on that corner for a while. Not after what you did there.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-ClearedStreets-AreGivingThatBlockAWide", "{0} are giving that block a wide berth. Can't say I blame them.");
  }

  // ---- FactionApex -----------------------------------------------------------------------------------------
  protected func DefineFactionApex() -> Void {
    this.Text("Cyberbane-FactionApex-TheirBest", "Their best");
    // {0} a name
    this.Text("Cyberbane-FactionApex-IsComingForYouAndNot", "{0} is coming for you, and not alone. Four of ours.");
  }

  // ---- Hangouts --------------------------------------------------------------------------------------------
  protected func DefineHangouts() -> Void {
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hangouts-HangingOut", "{0}, hanging out");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hangouts-SomeOfTheHangOutRound", "Some of the {0} hang out round the corner, if you're looking for them.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hangouts-LookingForAFewOfThem", "Looking for {0}? A few of them are a street over. Usually are, this time of day.");
  }

  // ---- HitSquad --------------------------------------------------------------------------------------------
  protected func DefineHitSquad() -> Void {
    // {0} team
    this.Text("Cyberbane-HitSquad-WithTheirApexSquad", " with their apex squad ({0})");
  }

  // ---- Hunt ------------------------------------------------------------------------------------------------
  protected func DefineHunt() -> Void {
    this.Text("Cyberbane-Hunt-THREATENDED", "THREAT ENDED");
    this.Text("Cyberbane-Hunt-ACarOnItsWay", ", a car on its way");
    this.Text("Cyberbane-Hunt-ANAMEHERE", "A NAME HERE");
    this.Text("Cyberbane-Hunt-KNOWNHERE", "KNOWN HERE");
    this.Text("Cyberbane-Hunt-TALKEDABOUTHERE", "TALKED ABOUT HERE");
    this.Text("Cyberbane-Hunt-UNKNOWNHERE", "UNKNOWN HERE");
    // {0} the gang's short name, {1} a number
    this.Text("Cyberbane-Hunt-OPENSEASONHLEFT", "OPEN SEASON: {0}   -   {1}H LEFT");
    // {0} the gang's short name
    this.Text("Cyberbane-Hunt-ATRACKERONYOU", "A TRACKER ON YOU: {0}");
    // {0} a length of time ("2h"), in capitals
    this.Text("Cyberbane-Hunt-ASCOUTHASSEENYOUCALLING", "A SCOUT HAS SEEN YOU: CALLING IT IN   -   {0}");
    // {0} who is coming, {1} a length of time ("2h"), in capitals
    this.Text("Cyberbane-Hunt-APRICEONYOURHEADON", "A PRICE ON YOUR HEAD: {0}   -   ON THEIR WAY {1}");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hunt-HUNTED", "HUNTED: {0}");
    this.Text("Cyberbane-Hunt-HUNTED-2", "HUNTED");
    this.Text("Cyberbane-Hunt-SOMEBODY", "SOMEBODY");
    // {0} what they put in or carry, {1} a length of time ("2h"), in capitals
    this.Text("Cyberbane-Hunt-HUNTEDONTHEIRWAY", "HUNTED: {0}   -   ON THEIR WAY {1}");
    this.Text("Cyberbane-Hunt-HUNTEDONYOURTRAIL", "HUNTED: {0}   -   ON YOUR TRAIL {1}");
    this.Text("Cyberbane-Hunt-HUNTEDCLOSE", "HUNTED: {0}   -   CLOSE");
    // {0} the name of who is after V
    this.Text("Cyberbane-Hunt-TRACKED", "TRACKED: {0}");
    // {0} head
    this.Text("Cyberbane-Hunt-THEYHAVEYOU", "{0}   -   THEY HAVE YOU");
    // {0} head
    this.Text("Cyberbane-Hunt-SPOTTED", "{0}   -   SPOTTED");
    // {0} head
    this.Text("Cyberbane-Hunt-LOSINGYOURTRAIL", "{0}   -   LOSING YOUR TRAIL");
    // {0} head
    this.Text("Cyberbane-Hunt-SEARCHINGFORYOU", "{0}   -   SEARCHING FOR YOU");
    this.Text("Cyberbane-Hunt-YourOpticsFlickerSomebodyIsTracing", "your optics flicker. Somebody is tracing you through the Net.");
    // {0} where, {1} coming
    this.Text("Cyberbane-Hunt-EverybodyWeHaveIsComingFor", "Everybody we have is coming for you. Somebody saw you in {0}. {1}");
    // {0} where, {1} coming
    this.Text("Cyberbane-Hunt-YouAreOnOurStreetsIn", "You are on our streets in {0}. {1}");
    // {0} coming, {1} where
    this.Text("Cyberbane-Hunt-WeHearYouAreIn", "{0} We hear you are in {1}.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hunt-FourOfSBest", "Four of the best {0} have");
    this.Text("Cyberbane-Hunt-YouBeatOurBestOnceThat", " You beat our best once. That was luck.");
    // {0} beaten
    this.Text("Cyberbane-Hunt-YouVeBeatenOurBestTimes", " You've beaten our best {0} times. Not this one.");
    // {0} a name, {1} where the hunt is, a line, {2} record
    this.Text("Cyberbane-Hunt-AndThreeOfOursAreOn", "{0} and three of ours are on the road. Last we heard you were in {1}.{2}");
    // {0} where
    this.Text("Cyberbane-Hunt-HeardYouAreInIAm", "Heard you're in {0}. I'm coming.");
    // {0} a district
    this.Text("Cyberbane-Hunt-HeardYouAreIn2", "Somebody saw you in {0}. Don't bother running.");
    this.Text("Cyberbane-Hunt-HeardYouAreIn3", "{0}, huh? Stay right there. I'm on my way.");
    // {0} where
    this.Text("Cyberbane-Hunt-IPutYouDownOnceHeard", "I put you down once. Heard you are in {0}. Let's do it again.");
    // {0} where
    this.Text("Cyberbane-Hunt-YouLetMeLiveBadCall", "You let me live. Bad call. I know you are in {0}.");
    // {0} where
    this.Text("Cyberbane-Hunt-StillBreathingBothOfUsNot", "Still breathing, both of us. Not for long. You are in {0}, right?");
    this.Text("Cyberbane-Hunt-SCOUT", "SCOUT");
    this.Text("Cyberbane-Hunt-SomebodyIsWalkingYourBlockAsking", "Somebody is walking your block asking questions. Just one, for now.");
    this.Text("Cyberbane-Hunt-OurGuyStoppedAnsweringWeWill", "Our guy stopped answering. We will find you another way.");
    this.Text("Cyberbane-Hunt-OurScoutLostYouYouWon", "Our scout lost you. You won't get that lucky twice.");
    this.Text("Cyberbane-Hunt-OurEyesLostYouInThe", "Our eyes lost you in the crowd. We'll find you another day.");
    // {0} a line about your crew coming
    this.Text("Cyberbane-Hunt-OurScoutHasEyesOnYou", "Our scout has eyes on you. {0}");
  }

  // ---- HuntGrows -------------------------------------------------------------------------------------------
  protected func DefineHuntGrows() -> Void {
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-HuntGrows-YouSurvivedOpenSeasonAWhole", "You survived {0} open season. A whole day of their best, and you're still standing. They're scared now.");
    // {0} the gang  as an owner ("the Mox's"), capital first letter
    this.Text("Cyberbane-HuntGrows-YouKilledTheOneWhoCalled", "You killed the one who called it. {0} open season is over.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-HuntGrows-SomethingJustPingedInYourCyberdeck", "something just pinged in your cyberdeck: {0} planted a tracker. Spend a minute somewhere safe to dig it out.");
    this.Text("Cyberbane-HuntGrows-TheTrackerSGoneNobodyKnows", "the tracker's gone. Nobody knows where you are.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-HuntGrows-OpenSeasonEveryOneOfKnows", "Open season. Every one of {0} knows your face, and we're coming every hour for the next twenty-four. Run.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-HuntGrows-CarFullOfJustParkedUp", "Car full of {0} just parked up the road, engine running. They're waiting for you.");
  }

  // ---- Hunted ----------------------------------------------------------------------------------------------
  protected func DefineHunted() -> Void {
    this.Text("Cyberbane-Hunted-StillHotAboutYou", "still hot about you");
    this.Text("Cyberbane-Hunted-CoolingOff", "cooling off");
    this.Text("Cyberbane-Hunted-WhoeverWasAfterYouLostYou", "Whoever was after you lost you when you changed. They're looking for somebody else now.");
    this.Text("Cyberbane-Hunted-WhoeverWasAfterYouLostYour", "Whoever was after you lost your trail when you crossed over.");
    // {0} price
    this.Text("Cyberbane-Hunted-PayEbTellThemYouDidn", "[Pay {0} eddies: you never found me] I'll make it worth your while.");
    this.Text("Cyberbane-Hunted-FindWhatIMJustWalking", "Find what? I'm just walking.");
    this.Text("Cyberbane-Hunted-ThatDoesnTBuyMySilence", "That doesn't buy my silence.");
    this.Text("Cyberbane-Hunted-NeverSawYouNobodyHereBut", "Never saw you. Nobody here but me.");
    this.Text("Cyberbane-Hunted-YouWereNeverHereGoodDoing", "You were never here. Good doing business.");
    this.Text("Cyberbane-Hunted-ILlTellThemTheTrail", "I'll tell them the trail went cold. Don't make me a liar.");
  }

  // ---- LivingStreet ----------------------------------------------------------------------------------------
  protected func DefineLivingStreet() -> Void {
    this.Text("Cyberbane-LivingStreet-Now", "now");
    // {0} a time of day ("04:45")
    this.Text("Cyberbane-LivingStreet-Today", "{0} today");
    // {0} a time of day ("04:45")
    this.Text("Cyberbane-LivingStreet-Tomorrow", "{0} tomorrow");
    // {0} an entry of the log
    this.Text("Cyberbane-LivingStreet-LastYouHeard", "Last you heard: {0}");
    // {0} the gang  as an owner ("the Mox's"), capital first letter
    this.Text("Cyberbane-LivingStreet-TakeMadeItToTheDrop", "{0} take made it to the drop. Next week, maybe.");
    this.Text("Cyberbane-LivingStreet-VIsSomewhereTheStoryA", "V is somewhere the story, a job, a safe place or home ground keeps quiet");
    this.Text("Cyberbane-LivingStreet-VIsInAFight", "V is in a fight");
    this.Text("Cyberbane-LivingStreet-VIsInACar", "V is in a car");
    this.Text("Cyberbane-LivingStreet-VIsIndoors", "V is indoors");
    this.Text("Cyberbane-LivingStreet-SomebodyIsOutHuntingV", "somebody is out hunting V");
    this.Text("Cyberbane-LivingStreet-SomebodyIsOnTheirWayFor", "somebody is on their way for V");
    this.Text("Cyberbane-LivingStreet-VSDistrictIsNotKnown", "V's district is not known yet");
    // {0} the gang  as an owner ("the Mox's"), capital first letter
    this.Text("Cyberbane-LivingStreet-DropTheTakeIsHeadedHere", "{0} drop: the take is headed here");
    this.Text("Cyberbane-LivingStreet-OneLookout", "One lookout.");
    this.Text("Cyberbane-LivingStreet-NobodyWatchingHisBack", "Nobody watching his back.");
    // {0} the gang  as an owner ("the Mox's"), capital first letter, {1} watch
    this.Text("Cyberbane-LivingStreet-BagmanIsWalkingTheWeekS", "{0} bagman is walking the week's take to their drop. {1} Heavy pockets. I marked the drop.");
    // {0} the gang  as an owner ("the Mox's"), capital first letter, {1} watch
    this.Text("Cyberbane-LivingStreet-BagmanIsDoingTheRoundsNear", "{0} bagman is doing the rounds near you with the week's take. {1} Heavy pockets.");
    // {0} take
    this.Text("Cyberbane-LivingStreet-YouTookTheBagEb", "you took the bag: {0} eddies.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-LivingStreet-SomebodyRobbedBagmanWordIsIt", "Somebody robbed {0} bagman. Word is it was you.");
    this.Text("Cyberbane-LivingStreet-NotRightNowComeBackAnother", "Not right now. Come back another time.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-LivingStreet-AFavourForRunOffThe", "A favour for {0}: run off the {1} lookout");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-LivingStreet-OneOfLookoutsIsWatchingOur", "One of {0} lookouts is watching our corner, a couple of streets over. Run them off. Marked it for you.");
    // {0} place
    this.Text("Cyberbane-LivingStreet-SomebodyInOwesUsAndKeeps", "Somebody in {0} owes us and keeps forgetting. Go and collect. Lean on them, and if they swing, fists only: nobody pays from a body bag. I marked it for you.");
    this.Text("Cyberbane-LivingStreet-NothingThatNeedsYouTodayAsk", "Nothing that needs you today. Ask me again sometime.");
    // {0} the gang ("the Mox"), {1} place
    this.Text("Cyberbane-LivingStreet-AFavourForCollectADebt", "A favour for {0}: collect a debt in {1}");
    this.Text("Cyberbane-LivingStreet-OwesMoney", "Owes money");
    this.Text("Cyberbane-LivingStreet-PayThoseThievesComeAndTake", "Pay those thieves? Come and take it, then.");
    this.Text("Cyberbane-LivingStreet-IMNotPayingYouWant", "I'm not paying. You want it, earn it.");
    this.Text("Cyberbane-LivingStreet-FistsThenWinnerKeepsTheMoney", "Fists, then. Winner keeps the money.");
    this.Text("Cyberbane-LivingStreet-YouKilledThemNobodyPaysFrom", "You killed them? Nobody pays from a body bag. The money's gone, and so is our patience.");
    this.Text("Cyberbane-LivingStreet-ForgetItSomebodyGotToThem", "Forget it. Somebody got to them before you did, and a body doesn't pay.");
    this.Text("Cyberbane-LivingStreet-HeardTheyPutYouOnThe", "Heard they put you on the ground. Forget the money.");
    this.Text("Cyberbane-LivingStreet-TheyReStillNotPayingForget", "They're still not paying. Forget it.");
    this.Text("Cyberbane-LivingStreet-ForgetItTheyPaidUpBefore", "Forget it. They paid up before you got to them.");
    this.Text("Cyberbane-LivingStreet-ForgetItTheLookoutSGone", "Forget it. The lookout's gone. Somebody else ran them off.");
    // {0} a tip as a written message, a sentence
    this.Text("Cyberbane-LivingStreet-AndSomethingExtra", " And something extra: {0}");
    // {0} pay, {1} tip
    this.Text("Cyberbane-LivingStreet-HeardYouHadToPutThem", "Heard you had to put them on the ground. They paid. {0} eddies, and you've got friends here.{1}");
    // {0} pay, {1} tip
    this.Text("Cyberbane-LivingStreet-SawWhatYouDidEbAnd", "Saw what you did. {0} eddies, and you've got friends here.{1}");
    // {0} next
    this.Text("Cyberbane-LivingStreet-TheyGaveUpANameBefore", "They gave up a name before they paid: somebody in {0} owes us too. Same deal. I marked it.");
    this.Text("Cyberbane-LivingStreet-WeReSquareForTodayNext", "We're square for today. Next time it's you and me.");
    this.Text("Cyberbane-LivingStreet-DonTThankMeNobodyElse", "Don't thank me. Nobody else gets to kill you. That's mine.");
    this.Text("Cyberbane-LivingStreet-EnjoyItTheNextFightS", "Enjoy it. The next fight's ours, and I won't be on your side.");
    this.Text("Cyberbane-LivingStreet-NobodyKillsYouButMeKeep", "Nobody kills you but me. Keep your head down.");
    this.Text("Cyberbane-LivingStreet-NobodyKillsThisOneButMe", "Nobody kills this one but me!");
    this.Text("Cyberbane-LivingStreet-BackOffThisMercSMine", "Back off! This merc's mine!");
  }

  // ---- Loot ------------------------------------------------------------------------------------------------
  protected func DefineLoot() -> Void {
    // {0} line, {1} amount
    this.Text("Cyberbane-Loot-EbFromUs", "{0} {1} eddies, from us.");
    // {0} line, {1} amount
    this.Text("Cyberbane-Loot-SomebodyWantedThatDoneEb", "{0} Somebody wanted that done. {1} eddies.");
    this.Text("Cyberbane-Loot-ThatOne", "That one");
    // {0} a name
    this.Text("Cyberbane-Loot-HeardYouPutInTheGround", "Heard you put {0} in the ground.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Loot-YouTookApartTheBestOf", "You took apart the best of {0}.");
    this.Text("Cyberbane-Loot-YouTookApartTheirBest", "You took apart their best.");
  }

  // ---- Queue -----------------------------------------------------------------------------------------------
  protected func DefineQueue() -> Void {
    // {0} spawning + standing, {1} a number, {2} spawning, {3} standing, {4} parts
    this.Text("Cyberbane-Queue-OfTakenStillSpawningStanding", "{0} of {1} taken: {2} still spawning, {3} standing [{4}]");
    this.Text("Cyberbane-Queue-OurPeopleAreOnTheirWay", "Our people are on their way.");
    // {0} a name, {1} count
    this.Text("Cyberbane-Queue-AndThreeOfOurBestAre", "{0} and three of our best are on their way. {1} more of ours with them.");
    // {0} count
    this.Text("Cyberbane-Queue-OfOursAreOnTheirWay", "{0} of ours are on their way.");
    this.Text("Cyberbane-Queue-RivalsAreOffInModSettings", "Rivals are off in Mod Settings");
    this.Text("Cyberbane-Queue-NoneOfYourRivalsCanCome", "none of your Rivals can come right now");
    this.Text("Cyberbane-Queue-NobodyHasAGrudgeAgainstYou", "nobody has a grudge against you yet");
    // {0} another mod's name
    this.Text("Cyberbane-Queue-SendsTheGangsPeople", "{0} sends the gangs' people");
    this.Text("Cyberbane-Queue-CrewsAreOffInModSettings", "crews are off in Mod Settings (Hit squads)");
    this.Text("Cyberbane-Queue-NoGangIsAngryEnoughTo", "no gang is angry enough to send its best");
    this.Text("Cyberbane-Queue-NoGangIsAfterYou", "no gang is after you");
    this.Text("Cyberbane-Queue-APEXSQUAD", "APEX SQUAD");
    this.Text("Cyberbane-Queue-TheyHireKillersInsteadOfSending", "they hire killers instead of sending their own");
    this.Text("Cyberbane-Queue-ReadyToSendTheirBest", "ready to send their best");
    // {0} why
    this.Text("Cyberbane-Queue-TheirBestWaits", "their best waits: {0}");
    // {0} cred
    this.Text("Cyberbane-Queue-TheirBestComeOnceYourStreet", "their best come once your Street Cred reaches {0}");
    // {0} a number
    this.Text("Cyberbane-Queue-ApexSquadInKills", "apex squad in {0} kills");
    // {0} a number
    this.Text("Cyberbane-Queue-BeatACrewOrMoreKills", "beat a crew, or {0} more kills");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Queue-HeardYouDealtWithThatCrew", "Heard you dealt with that crew of {0}.");
    this.Text("Cyberbane-Queue-HeardYouDealtWithThatCrew-2", "Heard you dealt with that crew.");
    // {0} a name
    this.Text("Cyberbane-Queue-ThatWasOurCrewNextTime", "That was our crew. Next time it is {0}, and three more like them.");
    // {0} a name
    this.Text("Cyberbane-Queue-ThatWasOurCrewKeepIt", "That was our crew. Keep it up and you meet {0}.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Queue-HadSomebodyWatchingForYouNot", "{0} had somebody watching for you. Not any more.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Queue-AreAskingAboutYouAndNot", "{0} are asking about you, and not their usual people.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Queue-HasBeenAskingAroundAboutYou", "{0} has been asking around about you.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Queue-SomebodyFromWasAskingWhereYou", "Somebody from {0} was asking where you drink.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Queue-AreAskingQuestionsAboutYou", "{0} are asking questions about you.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Queue-YourNameCameUpWithThey", "Your name came up with {0}. They want to know where you are.");
    this.Text("Cyberbane-Queue-CREW", "CREW");
    this.Text("Cyberbane-Queue-APEXCREW", "APEX CREW");
    this.Text("Cyberbane-Queue-HEAVYCREW", "HEAVY CREW");
    this.Text("Cyberbane-Queue-One", "One");
    this.Text("Cyberbane-Queue-Two", "Two");
    this.Text("Cyberbane-Queue-Three", "Three");
    this.Text("Cyberbane-Queue-Four", "Four");
    this.Text("Cyberbane-Queue-Five", "Five");
    this.Text("Cyberbane-Queue-Six", "Six");
    this.Text("Cyberbane-Queue-Seven", "Seven");
    this.Text("Cyberbane-Queue-Eight", "Eight");
    // {0} another mod's name
    this.Text("Cyberbane-Queue-SendsTheGangs", "{0} sends the gangs");
    this.Text("Cyberbane-Queue-TooBrokenForTheirBest", "too broken to send their best");
    this.Text("Cyberbane-Queue-ApexSquadsAreOffInMod", "apex squads are off in Mod Settings");
    this.Text("Cyberbane-Queue-AnotherGangSBestGoesFirst", "another gang's best goes first");
    this.Text("Cyberbane-Queue-OneSquadIsAlreadyOut", "one squad is already out");
    // {0} why it is held back
    this.Text("Cyberbane-Queue-HeldWhile", "held while {0}");
    this.Text("Cyberbane-Queue-NoneLeftToday", "none left today");
  }

  // ---- RivalEncounter --------------------------------------------------------------------------------------
  protected func DefineRivalEncounter() -> Void {
    this.Text("Cyberbane-RivalEncounter-CanTStopHearingYouCan", "Can't stop hearing you. Can't stop. Coming now.");
    this.Text("Cyberbane-RivalEncounter-FoundYouAgainYouKnowHow", "Found you again. You know how this went last time.");
    this.Text("Cyberbane-RivalEncounter-YouShouldHaveFinishedItWhen", "You should have finished it when you had the chance. I'm close.");
    this.Text("Cyberbane-RivalEncounter-YouLetMeWalkICame", "You let me walk. I came back. I'm close.");
    this.Text("Cyberbane-RivalEncounter-FoundYouLookAround", "Found you. Look around.");
    this.Text("Cyberbane-RivalEncounter-Found2", "There you are.");
    this.Text("Cyberbane-RivalEncounter-Found3", "Took me a while. Turn around.");
    this.Text("Cyberbane-RivalEncounter-Found4", "You're a hard one to find. Not hard enough.");
    this.Text("Cyberbane-RivalEncounter-RunThenIFoundYouOnce", "Run, then. I found you once and I will find you again.");
    this.Text("Cyberbane-RivalEncounter-EveryTimeYouRunIGet", "Every time you run I get better at this. Think about that.");
    this.Text("Cyberbane-RivalEncounter-LostMeForNow", "Lost me. For now.");
    this.Text("Cyberbane-RivalEncounter-KeepRunningIKnowWhereYou", "Keep running. I know where you sleep.");
    this.Text("Cyberbane-RivalEncounter-NextTimeIBringMore", "Next time I bring more.");
    this.Text("Cyberbane-RivalEncounter-SamePlaceAsLastTimeIt", "Same place as last time. It still hurts. You are going to pay for that.");
    this.Text("Cyberbane-RivalEncounter-YouLeftAMarkIWill", "You left a mark. I will remember it every time I look.");
    this.Text("Cyberbane-RivalEncounter-CloseNotCloseEnoughSeeYou", "Close. Not close enough. See you soon.");
    // {0} names, {1} the gang ("the Mox")
    this.Text("Cyberbane-RivalEncounter-And", "{0} and {1}");
    // {0} names
    this.Text("Cyberbane-RivalEncounter-NotComingAloneThisTimeWanted", "Not coming alone this time. {0} wanted a piece of you too.");
  }

  // ---- Spawner ---------------------------------------------------------------------------------------------
  protected func DefineSpawner() -> Void {
    this.Text("Cyberbane-Spawner-LOSTTHEM", "LOST THEM");
    this.Text("Cyberbane-Spawner-RanDidYouEverybodyIsGoing", "Ran, did you. Everybody is going to hear about that.");
    this.Text("Cyberbane-Spawner-TheyLostYouDoNotGo", "They lost you. Don't go back the way you came.");
    this.Text("Cyberbane-Spawner-TheyLostYou2", "You shook them. Take the long way home.");
    this.Text("Cyberbane-Spawner-TheyLostYou3", "They've lost your trail. Keep it that way.");
  }

  // ---- StreetEvents ----------------------------------------------------------------------------------------
  protected func DefineStreetEvents() -> Void {
    // A notice: an event already on the map is called off because its gang went to war with V's crew. {0}: the gang.
    this.Text("Cyberbane-StreetEvents-OffForTheWar", "{0} called off their business: they are at war with your crew.");
    this.Text("Cyberbane-StreetEvents-Now", ", now");
    // {0} when
    this.Text("Cyberbane-StreetEvents-Around", ", around {0}");
    // {0} the place
    this.Text("Cyberbane-StreetEvents-By", "by {0}");
    this.Text("Cyberbane-StreetEvents-NearHere", "near here");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-OverMoneyOwe", "over money {0} owe {1}");
    // {0} the gang  as an owner ("the Mox's"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-OverOneOfPeopleKilled", "over one of {0} people {1} killed");
    this.Text("Cyberbane-StreetEvents-OverAStreetTheyBothWant", "over a street they both want");
    this.Text("Cyberbane-StreetEvents-AndTheTalkIsAboutYou", "and the talk is about you");
    this.Text("Cyberbane-StreetEvents-OverOldBusiness", "over old business");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-AndMadeTheirDealNobodyStopped", "{0} and {1} made their deal. Nobody stopped them.");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-PaidWhatTheyOwedTheirWar", "{0} paid {1} what they owed. Their war chest is lighter for it.");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-AndSettledTheKillingWithMoney", "{0} and {1} settled the killing with money. For now.");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-TheSitDownOverTheKilling", "The sit-down over the killing went bad. {0} and {1} bled each other on the way out.");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-AndCarvedUpTheStreetBetween", "{0} and {1} carved up the street between them.");
    // {0} the gang ("the Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-AndCameOutOfItWith", "{0} and {1} came out of it with a deal about you. They're working together for a while.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-AFuneral", "{0}: a funeral");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-Celebrating", "{0} celebrating");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-AnInitiation", "{0}: an initiation");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-Recruiting", "{0} recruiting");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-AndGuns", "{0} and {1}: guns");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-AnExecution", "{0}: an execution");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-Against", "{0} against {1}");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-AHunt", "{0}: a hunt");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-ARacket", "{0}: a racket");
    // The Guide lines for street events: {0} the gang ("The Mox"), {1} the other gang
    this.Text("Cyberbane-StreetEvents-GuideRacket", "{0} are counting their take here. Take them down and the cash is yours; leave them be and they get richer.");
    this.Text("Cyberbane-StreetEvents-GuideDeal", "{0} are buying guns here. Break it up and the crate is yours.");
    this.Text("Cyberbane-StreetEvents-GuideExecution", "{0} are about to execute somebody here. Stop them and their prisoner walks free.");
    this.Text("Cyberbane-StreetEvents-GuideFugitive", "{0} are hunting somebody who crossed them. Get to them first and they live.");
    this.Text("Cyberbane-StreetEvents-GuideFrontLine", "{0} and {1} are fighting over these streets. Back a side, or let them bleed each other.");
    this.Text("Cyberbane-StreetEvents-GuideFuneral", "{0} are burying one of their own. Leave them in peace, or crash it and they won't forget it.");
    this.Text("Cyberbane-StreetEvents-GuideGathering", "{0} are gathered here. Leave them be and they come out stronger; break it up and they lose people and face.");
    this.Text("Cyberbane-StreetEvents-GuideMeeting", "{0} and {1} are meeting here. Watch from a distance, stand with one side, or break it up.");
    // {0} the place
    this.Text("Cyberbane-StreetEvents-Past", "past {0}");
    this.Text("Cyberbane-StreetEvents-PastHere", "past here");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} where, {3} when, {4} what the meeting is about
    this.Text("Cyberbane-StreetEvents-AndAreSittingDownAroundCrash", "{0} and {1} are having a sit-down {2} around {3}, {4}. Figured you'd find that interesting.");
    // the same slots: {0} a (first word), {1} the other gang, {2} where, {3} when, {4} what it's about
    this.Text("Cyberbane-StreetEvents-SitDownWord2", "Heard it from a guy who heard it: {0} and {1} are meeting {2} around {3}, {4}.");
    this.Text("Cyberbane-StreetEvents-SitDownWord3", "Keep this between us. {0} and {1} sit down {2} around {3}, {4}. Could get tense.");
    this.Text("Cyberbane-StreetEvents-TheOneYouPutDown", " The one you put down.");
    // {0} the gang ("the Mox"), {1} where, {2} when, {3} whose it is
    this.Text("Cyberbane-StreetEvents-AreBuryingOneOfTheirsAround", "{0} are burying one of theirs {1} around {2}.{3}");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-FuneralForOneOfGoPay", "There's a funeral for one of {0} {1}, {2}. Meant to be a quiet one.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-AreCelebratingAroundTheyTookSome", "{0} are celebrating {1} around {2}. They took some streets and they want everybody to know.");
    // {0} where, {1} when, {2} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-PartyAreDrinkingToAWin", "There's a party {0}, {1}. {2} are drinking to a win, and they're not keeping it down.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-AreBloodingNewRecruitsAroundSomebody", "{0} are blooding new recruits {1} around {2}. Somebody's going to get hurt.");
    // {0} where, {1} when, {2} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-InitiationWantTheirNewKidsTo", "Some kids are getting jumped in {0}, {1}. {2} want them to prove something.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-AreSigningUpNewBloodAround", "{0} are signing up new blood {1} around {2}. Expect more of them on these streets after.");
    // {0} where, {1} when, {2} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-RecruitingDriveWantBodies", "There's a recruiting drive {0}, {1}. {2} will take anybody with a pulse.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} where, {3} when
    this.Text("Cyberbane-StreetEvents-AreBuyingGunsFromAroundCrash", "{0} are buying guns off {1} {2} around {3}. A whole crate of them, if the talk's true.");
    // {0} where, {1} when, {2} the gang ("the Mox"), {3} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-ArmsDealAndHeavyCratesLight", "There's an arms deal going down {0}, {1}, between {2} and {3}. Heavy crates, and I hear the guard's light.");
    // {0} the gang ("the Mox"), capital first letter, {1} the other gang, {2} where, {3} when
    this.Text("Cyberbane-StreetEvents-ArmsDealWord3", "{0} have a shipment coming in from {1} {2} around {3}. Nobody's supposed to know.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} where, {3} when
    this.Text("Cyberbane-StreetEvents-CaughtOneOfAndThePoor", "{0} caught one of {1}. Word is the poor soul gets a bullet {2} around {3}.");
    // {0} where, {1} when, {2} the gang ("the Mox"), {3} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-ExecutionWantEverybodyToWatchOne", "{2} are making an example of one of {3} {0}, {1}. They want an audience.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} where, {3} when
    this.Text("Cyberbane-StreetEvents-AndAreGoingToWarOn", "{0} and {1} are going to have it out on a street {2} around {3}. Whoever's left standing gets the block.");
    // {0} where, {1} when, {2} the gang ("the Mox"), {3} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-StreetFightAgainstPickASide", "There's going to be a street fight {0}, {1}: {2} against {3}. I'd keep my head down, if I were you.");
    // {0} the gang ("the Mox"), capital first letter, {1} the other gang, {2} where, {3} when
    this.Text("Cyberbane-StreetEvents-FrontLineWord3", "{0} have had it with {1}. They're settling it {2} around {3}, and nobody's bringing a lawyer.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} past, {3} when
    this.Text("Cyberbane-StreetEvents-AreHuntingSomebodyOfWhoCrossed", "{0} are hunting somebody from {1} who crossed them. Last I heard, the runner's heading {2} around {3}.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-SomebodySRunningFromHelpThe", "Somebody's running from {0} {1}, {2}. Poor bastard won't get far alone.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-WordIsRunARacketCollecting", "Word is {0} run a racket {1}, and they collect around {2}. That's a lot of cash in one place.");
    // {0} the gang ("the Mox"), {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-CollectTheirTakeAroundNobodyS", "{0} collect their take {1} around {2}. Nobody's ever robbed them. Yet.");
    // {0} the gang ("the Mox"), capital first letter, {1} where, {2} when
    this.Text("Cyberbane-StreetEvents-RacketWord3", "Every week, same spot: {0} count their money {1} around {2}. Like clockwork.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-YouHearAreBuryingOneOf", "You hear {0} are burying one of theirs later? Somebody should send flowers.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-StayOffThatBlockLaterAre", "Stay off that block later. {0} are partying, and they get loud.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-SomeKidSGettingJumpedInto", "Some kid's getting jumped into {0} later. Poor bastard. Or poor whoever.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-AreLookingForNewBloodMy", "{0} are looking for new blood. My cousin's thinking about it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-CratesCameInOffATruck", "Crates came in off a truck for {0}. Guns, people say.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-StreetEvents-DonTGoNearCollectionSpot", "Don't go near {0} collection spot later. They count the take there.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-AreExecutingSomebodyLaterInThe", "{0} are executing somebody later. In the open. To make a point.");
    // {0} the gang ("the Mox"), capital first letter, {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-StayHomeLaterAndAreGoing", "Stay home later. {0} and {1} are going to settle it in the street.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-SomebodyCrossedTheyReRunningThe", "Somebody crossed {0}. They're running the poor soul down later.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-HeardAndAreMeetingCouldGo", "Heard {0} and {1} are meeting. Could go either way.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-WereWaitingForYouOnThe", "{0} were waiting for you on the way to your job. You walked through them.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-YouCrashedTheSitDownBetween", "You crashed the sit-down between {0} and {1}. {2} took it worst.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-YouCrashedTheSitDownBetween-2", "You crashed the sit-down between {0} and {1}. Neither of them will forget it.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-YouShotUpAFuneralWill", "You shot up a funeral. {0} will never forgive that. Nobody will forget it.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-StreetEvents-YouHitFuneralEvenPeopleWho", "You hit {0} funeral. Even people who hate them think that was low.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-YouTookTheGunsWereBuying", "You took the guns {0} were buying. The crate's yours, and so is their grudge.");
    // {0} take
    this.Text("Cyberbane-StreetEvents-YouTookTheirTakeEb", "you took their take: {0} eddies.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-StreetEvents-YouHitRacketWordIsThey", "You hit {0} racket. Word is they're counting what's left.");
    // {0} the gang  as an owner ("the Mox's"), {1} what it was ("deal", "funeral")
    this.Text("Cyberbane-StreetEvents-YouBrokeUpTheyFeltThat", "You broke up {0} {1}. They felt that.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-WhateverHadPlannedNearThereYou", "Whatever {0} had planned near there, you ended it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-WhateverStartedNearThereItFizzled", "Whatever {0} started near there, it fizzled out. Nobody won.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-BuriedTheirDeadTheySaidYour", "{0} buried their dead. They said your name at the grave.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-BuriedTheirDeadQuietlyAndAmong", "{0} buried their dead. Quietly, and among their own.");
    // {0} the gang ("the Mox"), capital first letter, {1} what it was ("deal", "funeral")
    this.Text("Cyberbane-StreetEvents-GotTheirDoneTheyReStronger", "{0} got their {1} done. They're stronger for it.");
    // {0} the gang  as an owner ("the Mox's"), {1} what it was ("deal", "funeral")
    this.Text("Cyberbane-StreetEvents-NobodyStoppedThereAreMoreOf", "Nobody stopped {0} {1}. There are more of them on the street now.");
    this.Text("Cyberbane-StreetEvents-Party", "party");
    this.Text("Cyberbane-StreetEvents-Initiation", "initiation");
    this.Text("Cyberbane-StreetEvents-Deal", "deal");
    this.Text("Cyberbane-StreetEvents-Collection", "collection");
    this.Text("Cyberbane-StreetEvents-Business", "business");
    this.Text("Cyberbane-StreetEvents-SideIMWithYou", "[Side] All right, I'm with you.");
    // Corporate contracts. Offer: {0} whose people the mark is, {1} the place, {2} eddies. Pin: {0} the client, {1} the mark's people.
    // {0} the client, {1} the mark's people
    this.Text("Cyberbane-Contracts-Pin", "Contract for {0}: somebody from {1}");
    // Texts from your crew: {0} the corporation, {1} eddies
    this.Text("Cyberbane-Api6-HeadhuntRefused", "{0} made me an offer to walk. Told them where to put it. I'm with you.");
    this.Text("Cyberbane-Api6-HeadhuntTaken", "{0} made me an offer I can't turn down. I'm out. No hard feelings, boss.");
    this.Text("Cyberbane-Api6-JobGoing", "Got work from {0}. Back when it's done.");
    this.Text("Cyberbane-Api6-JobDone", "Job for {0}'s done. {1} eddies in the fund.");
    this.Text("Cyberbane-Api6-JobMissed", "Job for {0} went sideways. I got out, mostly. Need a few days.");
    // {0} the corporation, {1} its message
    this.Text("Cyberbane-Bianca-Relay", "Passing this on from {0}: {1}");
    this.Text("Cyberbane-Bianca-Relay2", "{0} asked me to pass this along, word for word: {1}");
    // Both offers: {0} the client, {1} the mark's people, {2} the district, {3} eddies
    this.Text("Cyberbane-Bianca-Offer1", "Bianca. {0} has a problem: somebody from {1}, in {2}, two guards, and not leaving on their own. {3} eddies when it's handled. I've marked it for you.");
    this.Text("Cyberbane-Bianca-Offer2", "Work from {0}, if you're free. One of {1}'s people is in {2} with two guards. They'd like that to stop being true. {3} eddies. It's on your map.");
    // {0} the client, {1} eddies
    this.Text("Cyberbane-Bianca-Done1", "{0} is pleased. {1} eddies, cleared and untraceable. Pleased clients are good for both of us.");
    this.Text("Cyberbane-Bianca-Done2", "Payment's through: {1} eddies from {0}. Your name just went on a very short list.");
    this.Text("Cyberbane-Bianca-Lost", "Somebody else closed that file before you got there. Nothing owed. There'll be others.");
    this.Text("Cyberbane-Bianca-Expired", "The window on that one's closed. I'll call when there's more.");
    // {0} V, {1} the target, {2} their gang, {3} eddies, {4} the corporation
    this.Text("Cyberbane-Bianca-LeaderOffer", "A proposal for {0}, from {4}. {1} of {2} has become an obstacle to their interests. Kill them yourself within the week and {3} eddies are yours. As far as anyone knows, we never spoke.");
    // {0} eddies, {1} the corporation, capital first letter
    this.Text("Cyberbane-Bianca-LeaderDone", "{1} calls it satisfactory, which from them is a standing ovation. {0} eddies transferred. They may call again.");
    // {0} the corporation
    this.Text("Cyberbane-Bianca-CorpTurned", "Off the record: {0} has stopped sending lawyers about you. Their own people are coming now. Watch the cars that slow down. You didn't hear it from me.");
    this.Text("Cyberbane-Tracking-ContractMark", "Contract for {0}");
    this.Text("Cyberbane-Tracking-AContractMark", "A contract");
    this.Text("Cyberbane-Tracking-ContractGuard", "{0} bodyguard");
    this.Text("Cyberbane-Tracking-ContractNote", "A contract: put the target down. The guards will fight.");
    this.Text("Cyberbane-StreetEvents-SidedByDeed", "{0} take that as you standing with them. They fight beside you until it's done.");
    this.Text("Cyberbane-StreetEvents-SitDownWentBad", "The sit-down between {0} and {1} ended in shooting. Nobody made a deal.");
    this.Text("Cyberbane-StreetEvents-RespectsIMSorryForYour", "[Respects] I'm so sorry.");
    this.Text("Cyberbane-StreetEvents-YouAlreadySaidYourPiece", "You already said your piece.");
    this.Text("Cyberbane-StreetEvents-DidnTExpectYouHereThanks", "Didn't expect you here. Thanks for coming.");
    this.Text("Cyberbane-StreetEvents-YouDidnTHaveToCome", "You didn't have to come. It's noticed.");
    this.Text("Cyberbane-StreetEvents-KindOfYouSayYourPiece", "Kind of you. Say your piece and go.");
    this.Text("Cyberbane-StreetEvents-YouVeGotSomeNerveBut", "You've got some nerve. But you came. That counts for something.");
    this.Text("Cyberbane-StreetEvents-TheyDHaveSpatAtYou", "They'd have spat at you. I won't. Not today.");
    this.Text("Cyberbane-StreetEvents-ComingHereTookGutsSayWhat", "Coming here took guts. Say what you came to say and go.");
    this.Text("Cyberbane-StreetEvents-TooLateForThatFindCover", "Too late for that. Find cover.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-ThenStayCloseAreAboutTo", "Then stay close. {0} are about to find out.");
    this.Text("Cyberbane-StreetEvents-GoodWeHitThemNowDon", "Good. We hit them now. Don't miss.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-WithYouOnOurSideAre", "With you on our side? {0} are done.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-YouPutDownTheOneWere", "You put down the one {0} were hunting. They'll thank you, in their way.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-StreetEvents-YouDidKillingForThem", "You did {0} killing for them.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-RanDownTheOneTheyWere", "{0} ran down the one they were after.");
    // {0} the gang ("the Mox"), capital first letter, {1} the other gang
    this.Text("Cyberbane-StreetEvents-ExecutedOneOfEverybodySaw", "{0} executed one of {1}. Everybody saw.");
    // {0} the gang ("the Mox"), {1} the other gang, capital first letter
    this.Text("Cyberbane-StreetEvents-YouStoodBetweenAndTheOne", "You stood between {0} and the one they were hunting. {1} heard.");
    // {0} the gang  as an owner ("the Mox's"), {1} the other gang, capital first letter
    this.Text("Cyberbane-StreetEvents-YouStoppedExecutionWonTForget", "You stopped {0} execution. {1} won't forget it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-TheOneWereHuntingFoughtThem", "The one {0} were hunting fought them off.");
    // {0} the gang , capital first letter as an owner ("the Mox's")
    this.Text("Cyberbane-StreetEvents-PrisonerTurnedTheTablesOnThem", "{0} prisoner turned the tables on them.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-TheOneWereHuntingGotAway", "The one {0} were hunting got away. Not your doing.");
    // Both: {0} and {1} the two gangs
    this.Text("Cyberbane-StreetEvents-FightCameToNothing", "{0} and {1} never got to each other. The fight came to nothing.");
    this.Text("Cyberbane-StreetEvents-FightBothDown", "{0} and {1} put each other down. Nobody holds the street.");
    // {0} the gang ("the Mox"), {1} pay
    this.Text("Cyberbane-StreetEvents-YouStoodWithAndTheStreet", "You stood with {0}, and the street is theirs. {1} eddies, and friends who saw it.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-YouStoodWithAndTheyLost", "You stood with {0}, and they lost the street. {1} will remember whose side you were on.");
    // {0} the gang ("the Mox"), capital first letter, {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-WonTheStreetFightAgainstThe", "{0} won the street fight against {1}. The ground is theirs.");
    // A street fight one side lost by breaking and running. {0} the gang that ran, {1} the gang that won
    this.Text("Cyberbane-StreetEvents-RoutWon", "{0} broke and ran, and {1} hold the street.");
    this.Text("Cyberbane-StreetEvents-IOweYouIOweYou", "I owe you. I owe you my life, merc.");
    this.Text("Cyberbane-StreetEvents-DonTKnowWhyYouDid", "Don't know why you did that. Thanks.");
    this.Text("Cyberbane-StreetEvents-IWonTForgetThisMy", "I won't forget this. My people won't either.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-YouKilledBothOfThemAre", "You killed both of them. {0} are tearing themselves apart.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-StreetEvents-TheChairSMineYouMade", "The chair's mine. You made that happen. {0} won't forget it, and neither will I.");
    // {0} the gang ("the Mox"), {1} a Rival's name
    this.Text("Cyberbane-StreetEvents-IRunNowDoesnTThink", "I run {0} now. {1} doesn't think so. Kill them and I'll remember who helped.");
    // {0} the heir's name, {1} the gang ("the Mox")
    this.Text("Cyberbane-StreetEvents-TookAChairThatShouldBe", "{0} took a chair that should be mine. Kill them, and {1} are your friends.");
  }

  // ---- StreetStories ---------------------------------------------------------------------------------------
  protected func DefineStreetStories() -> Void {
    // {0} a Rival's name
    this.Text("Cyberbane-StreetStories-IMTellingYouReComing", "I'm telling {0} you're coming!");
    this.Text("Cyberbane-StreetStories-YouLlNeverFindThemNow", "You'll never find them now!");
    // {0} a Rival's name
    this.Text("Cyberbane-StreetStories-WhoeverYouLeanedOnRanAhead", "Whoever you leaned on ran ahead. {0} moved, and not far. The pin's where they went.");
    // {0} a name
    this.Text("Cyberbane-StreetStories-AskYouSawWhere", "[You saw {0}?] Where'd it happen?");
    // {0} price
    this.Text("Cyberbane-StreetStories-PayEbYouNeverSawMe", "[Pay {0} eddies: you never saw me] I'll make it worth your while.");
    this.Text("Cyberbane-StreetStories-ThenIRememberEverything", "Then I remember everything.");
    this.Text("Cyberbane-StreetStories-NeverSawYouNeverSawThem", "Never saw you. Never saw them either.");
    this.Text("Cyberbane-StreetStories-WhatFaceIMBadWith", "What face? I'm bad with faces.");
    this.Text("Cyberbane-StreetStories-RoundTheBackPastTheBins", "Round the back, past the bins. Their lookouts watch the front. Go quiet and nobody sees you coming.");
    this.Text("Cyberbane-StreetStories-TheyReThereAllRightCome", "They're there, all right. Come at it from the side street: their people only watch the main way in.");
    this.Text("Cyberbane-StreetStories-NobodyCameForItTheMoney", "Nobody came for it. The money's back where it belongs.");
    this.Text("Cyberbane-StreetStories-ThereWasNeverAnyMoneyLook", "There was never any money. Look around.");
    this.Text("Cyberbane-StreetStories-YouReallyCameWeReComing", "You really came. We're coming too.");
    // {0} an amount of eddies
    this.Text("Cyberbane-StreetStories-TheBagWasWhereTheySaid", "the bag was where they said: {0} eddies.");
    // A note: the place a drop, a debtor or a calling card was left has no way in any more, so it is just outside.
    this.Text("Cyberbane-StreetStories-DropMovedOutside", "there's no way in there any more. It's just outside instead: the pin has moved.");
  }

  // ---- Wannabe ---------------------------------------------------------------------------------------------
  protected func DefineWannabe() -> Void {
    this.Text("Cyberbane-Wannabe-Wannabe", "Wannabe");
    // {0} you
    this.Text("Cyberbane-Wannabe-YouReDonTLookLike", "You're {0}? Don't look like much. Put 'em up.");
    this.Text("Cyberbane-Wannabe-EverybodySaysYouReTheReal", "Everybody says you're the real thing. Let's find out. Hands only.");
    this.Text("Cyberbane-Wannabe-NoGunsNoChromeTricksJust", "No guns, no chrome tricks. Just you and me. Come on.");
    this.Text("Cyberbane-Wannabe-BeatYouAndIMSomebody", "Beat you and I'm somebody. Ready?");
    this.Text("Cyberbane-Wannabe-MyCrewSWatchingDonT", "My crew's watching. Don't make me look bad, legend.");
    this.Text("Cyberbane-Wannabe-AKidCameAtYouWith", "A kid came at you with bare fists and you shot them. People saw.");
    this.Text("Cyberbane-Wannabe-BringingAGunToAFistfight", "Bringing a gun to a fistfight. With a kid. That's going round.");
    this.Text("Cyberbane-Wannabe-WannabeSFriend", "Wannabe's friend");
    this.Text("Cyberbane-Wannabe-GetUpHeSNotGetting", "Get up! ...He's not getting up. Let's go.");
    this.Text("Cyberbane-Wannabe-ToldHimToldHimItWas", "Told him. Told him it was a bad idea.");
    this.Text("Cyberbane-Wannabe-NobodySGonnaBelieveThisI", "Nobody's gonna believe this. I barely believe it.");
    this.Text("Cyberbane-Wannabe-ThatKidWhoSquaredUpTo", "That kid who squared up to you didn't get up. Ever. Half the block saw it.");
    this.Text("Cyberbane-Wannabe-AKidWantedAFistfightWith", "A kid wanted a fistfight with you and ended up in a body bag. People are talking.");
    this.Text("Cyberbane-Wannabe-ThatKidWhoSquaredUpTo-2", "That kid who squared up to you? Out cold. Half the block saw it.");
    this.Text("Cyberbane-Wannabe-SomebodyTriedToMakeTheirName", "Somebody tried to make their name off you. Now they're famous for the wrong reason.");
    this.Text("Cyberbane-Wannabe-TheKidWantedAStoryGot", "The kid wanted a story. Got one. Lost it.");
    this.Text("Cyberbane-Wannabe-YouSeeThatYouSEEThat", "You see that? You SEE that? Wait till everybody hears.");
    this.Text("Cyberbane-Wannabe-LegendMyAssComeOnLet", "Legend my ass. Come on, let's tell the block.");
    this.Text("Cyberbane-Wannabe-ThatSItThatSThe", "That's it? That's the legend? I'm telling everybody.");
    this.Text("Cyberbane-Wannabe-StayDownIMSomebodyNow", "Stay down. I'm somebody now.");
    this.Text("Cyberbane-Wannabe-ThoughtYouDBeHarderThanks", "Thought you'd be harder. Thanks for the story.");
    this.Text("Cyberbane-Wannabe-TheKidSTellingEverybodyYou", "The kid's telling everybody you wouldn't fight. Nobody who matters believes it.");
    this.Text("Cyberbane-Wannabe-YouWalkedAwayFromSomeKid", "You walked away from some kid's fistfight. Smart, or scared, depending who's telling it.");
  }

  // ---- BossBar ---------------------------------------------------------------------------------------------
  protected func DefineBossBar() -> Void {
    this.Text("Cyberbane-BossBar-HUNTINGYOU", "HUNTING YOU");
  }

  // ---- HubTab ----------------------------------------------------------------------------------------------
  protected func DefineHubTab() -> Void {
    this.Text("Cyberbane-HubTab-CYBERBANE", "CYBERBANE");
  }

  // ---- HubWeb ----------------------------------------------------------------------------------------------
  protected func DefineHubWeb() -> Void {
    this.Text("Cyberbane-HubWeb-OPENSEASON", "OPEN SEASON");
    this.Text("Cyberbane-HubWeb-TRACKER", "TRACKER");
    this.Text("Cyberbane-HubWeb-APRICEONYOU", "A PRICE ON YOU");
    this.Text("Cyberbane-HubWeb-PAYUP", "PAY UP");
    this.Text("Cyberbane-HubWeb-BACKED", "BACKED");
    this.Text("Cyberbane-HubWeb-SAFEPASSAGE", "SAFE PASSAGE");
    this.Text("Cyberbane-HubWeb-PEACEPAID", "PEACE PAID");
    this.Text("Cyberbane-HubWeb-PAIDOFF", "YOU PAY THEM");
    this.Text("Cyberbane-HubWeb-TRUCE", "TRUCE");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Truce-Begins", "{0} won't come after you for a day. You stood with them.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Truce-Broken", "You killed one of theirs. {0} are done with the truce.");
    this.Text("Cyberbane-HubWeb-OFF", "OFF");
    // {0} a name
    this.Text("Cyberbane-HubWeb-FoughtInTheStreetToday", "Fought {0} in the street today.");
    // {0} a name
    this.Text("Cyberbane-HubWeb-AtWarWithOverADistrict", "At war with {0} over a district.");
    // {0} a name, {1} left
    this.Text("Cyberbane-HubWeb-InATruceWithAgainstYou", "In a truce with {0} against you, {1} hours left.");
    // {0} a name
    this.Text("Cyberbane-HubWeb-InATruceWithAgainstYou-2", "In a truce with {0} against you.");
    // {0} a name
    this.Text("Cyberbane-HubWeb-SetOnByALieOf", "Set on {0} by a lie of yours.");
    this.Text("Cyberbane-HubWeb-EachCardIsAGangWhat", "Each card is a gang, from red (out for blood) to green (on your side); the ones after you come first.\nClick a gang for how the others stand with it, and to pay it off.");
    // {0} other
    this.Text("Cyberbane-HubWeb-FoughtToday", "Fought {0} today");
    // {0} other
    this.Text("Cyberbane-HubWeb-AddOnPages", " Your add-ons keep pages of their own here: Show as a list.");
    this.Text("Cyberbane-HubWeb-AtWarWith", "At war with {0}");
    // {0} other
    this.Text("Cyberbane-HubWeb-TruceWithAgainstYou", "Truce with {0} against you");
    // {0} other
    this.Text("Cyberbane-HubWeb-YouSetThemOn", "You set them on {0}");
    // {0} other
    this.Text("Cyberbane-HubWeb-OldFeudWith", "Old feud with {0}");
    // {0} other
    this.Text("Cyberbane-HubWeb-NoQuarrelWith", "No quarrel with {0}");
  }

  // ---- Hud -------------------------------------------------------------------------------------------------
  protected func DefineHud() -> Void {
    this.Text("Cyberbane-Hud-AnyMoment", "any moment");
    this.Text("Cyberbane-Hud-Soon", "soon");
    this.Text("Cyberbane-Hud-BeforeLong", "before long");
    this.Text("Cyberbane-Hud-Later", "later");
    // {0} secs
    this.Text("Cyberbane-Hud-S", "{0}s");
    // {0} mins, {1} secs
    this.Text("Cyberbane-Hud-M0S", "{0}m 0{1}s");
    // {0} mins, {1} secs
    this.Text("Cyberbane-Hud-MS", "{0}m {1}s");
    this.Text("Cyberbane-Hud-STANDING", "STANDING");
    this.Text("Cyberbane-Hud-GANGS", "GANGS");
    this.Text("Cyberbane-Hud-RIVALS", "RIVALS");
    this.Text("Cyberbane-Hud-TITLES", "TITLES");
    this.Text("Cyberbane-Hud-HISTORY", "HISTORY");
    this.Text("Cyberbane-Hud-WhoYouAreInThisCity", "Who you are in this city, and what is on its way to you.");
    this.Text("Cyberbane-Hud-WhatEachGangThinksOfYou", "What each gang thinks of you. Click one to see more, or to pay them off.");
    this.Text("Cyberbane-Hud-ThePeopleWhoHaveSurvivedYou", "The people who have survived you and are still looking. Click one for their file.");
    this.Text("Cyberbane-Hud-ThePeopleWhoWorkForYou", "The people who work for you: who is ready, who is restless, and what they are owed.");
    this.Text("Cyberbane-Hud-WhatTheStreetCallsYouAnd", "What the street calls you and what it gets you. Click any title to read it, or go by one you have earned.");
    this.Text("Cyberbane-Hud-TheLedgerWhatYouDidWhere", "The ledger: what you did, where, and who it was.");
    this.Text("Cyberbane-Hud-Up", "Up");
    this.Text("Cyberbane-Hud-Down", "Down");
    this.Text("Cyberbane-Hud-ClickAScreenOrARow", "Click a screen or a row for more      LB / RB on a controller      Esc / B: back");
    this.Text("Cyberbane-Hud-ModSettings", "Mod Settings");
    // {0} a number, {1} last, {2} total
    this.Text("Cyberbane-Hud-Of", "{0}-{1} of {2}");
    this.Text("Cyberbane-Hud-TheLastStartOverIsUndone", "the last Start over is undone. Load a save from before it to have its reputation, Rivals, crew and titles back.");
    this.Text("Cyberbane-Hud-AGangCrew", "A gang crew");
    this.Text("Cyberbane-Hud-AnApexSquad", "An apex squad");
    this.Text("Cyberbane-Hud-HeadingHome", "Heading home");
    // {0} out
    this.Text("Cyberbane-Hud-WithYouNow", "{0} with you now");
    // {0} ready, {1} a number
    this.Text("Cyberbane-Hud-OfReadyToCall", "{0} of {1} ready to call");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-OwedEb", "owed {0} eddies");
    this.Text("Cyberbane-Hud-HowWidelyNightCityKnowsYour", "How widely Night City knows your name.");
    // {0} a number
    this.Text("Cyberbane-Hud-HeldDownByYourStreetCred", "Held down by your low Street Cred. What you have done is worth {0}.");
    this.Text("Cyberbane-Hud-HeldHereByYourStreetCred", "Held here by your Street Cred. What you have done counts {0} so far.");
    // {0} a number
    this.Text("Cyberbane-Hud-HowFrighteningYouAreTheStreet", "How frightening you are. The street reads it as {0}: that is what makes people back off.");
    this.Text("Cyberbane-Hud-VisibleChrome", "Visible chrome");
    this.Text("Cyberbane-Hud-Conduct", "Conduct");
    this.Text("Cyberbane-Hud-LeavingPeopleAliveRaisesItKilling", "Sparing people raises it; killing bystanders, shooting the surrendered and gory kills in front of witnesses lower it.");
    // {0} how the gang sees V
    this.Text("Cyberbane-Hud-Set", "{0} (set)");
    // {0} how the gang sees V: a gang chosen in the Street Allegiance mod.
    this.Text("Cyberbane-Hud-SetByAllegiance", "{0} (Street Allegiance)");
    this.Text("Cyberbane-Hud-Off", "Off");
    this.Text("Cyberbane-Hud-OffHostile", "Off: hostile");
    // {0} another mod's short name
    this.Text("Cyberbane-Hud-Hostile", "{0}: Hostile");
    this.Text("Cyberbane-Hud-SeenHostile", "Seen hostile");
    this.Text("Cyberbane-Hud-PAYINGOFF", "PAYING OFF");
    // {0} a number
    this.Text("Cyberbane-Hud-Fear", "fear {0}");
    // {0} enemy
    this.Text("Cyberbane-Hud-AtWar", "at war: {0}");
    // {0} a number
    this.Text("Cyberbane-Hud-Down-2", "{0} down");
    // {0} the gang ("the Mox"), in capitals, {1} how the gang sees V ("hostile"), {2} an extra piece with its own spacing, often empty
    // "")
    this.Text("Cyberbane-Hud-YouHaveNeverCrossedThemAnd", "{0}   {1}\n{2}You have never crossed them, and they have no opinion of you yet.");
    // {0} an extra sentence with its own space after, often empty, {1} how the gang sees V ("hostile"), {2} a number
    this.Text("Cyberbane-Hud-ToYou", "{0}{1} to you, {2}.\n");
    this.Text("Cyberbane-Hud-SwitchedOffUnderFactionsInMod", "Switched off under Factions in Mod Settings: Cyberbane leaves them alone and keeps your standing for later.\n");
    // {0} how the gang sees V ("hostile"), {1} how the gang sees V ("hostile")
    this.Text("Cyberbane-Hud-SetToUnderHowGangsSee", "Set to {0} under How gangs and corps see you in Mod Settings. What you have earned with them is {1}.\n");
    // {0} how the gang sees V ("hostile"), {1} how the gang sees V ("hostile")
    this.Text("Cyberbane-Hud-SetToByAllegiance", "{0}, because you chose them in Street Allegiance: they send nobody after you, and your crew makes no war on them. What you have earned with them is {1}.\n");
    // {0} another mod's name
    this.Text("Cyberbane-Hud-DecidesWhetherTheyAreHostileAnd", "{0} decides whether they are hostile, and Cyberbane follows it.\n");
    // {0} another mod's name, {1} why it could not be asked
    this.Text("Cyberbane-Hud-DecidesWhetherTheyAreHostileBut", "{0} decides whether they are hostile but could not be asked ({1}), so Cyberbane goes by what their people do until it answers.\n");
    // {0} another mod's name
    this.Text("Cyberbane-Hud-HasThemHostileOnSightTheir", "{0} has them hostile on sight, apart from your standing here. Nothing here changes it.\n");
    this.Text("Cyberbane-Hud-TheirPeopleHaveBeenHostileTo", "Their people are hostile to you on sight because of another mod or the game itself, not Cyberbane. Nothing here changes it.\n");
    // {0} leader
    this.Text("Cyberbane-Hud-LedBy", "Led by {0}.\n");
    // {0} enemy, {1} enemy
    this.Text("Cyberbane-Hud-AtWarWithHurtingIsHow", "At war with {0}. Hurting {1} is how this gang comes to like you.\n");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-OfTheirsDownTheyFearYou", "{0} of theirs down. They fear you at {1} of 100.\n");
    this.Text("Cyberbane-Hud-TheyAreBrokenTheirPeopleFear", "They are broken: their people fear you, they send nobody unless you have just hurt them, and they would settle for less.\n");
    // {0} held
    this.Text("Cyberbane-Hud-AboutIn10OfTheirPeople", "About {0} in 10 of their people are too afraid of you to act on it. Those you can talk to.\n");
    this.Text("Cyberbane-Hud-NoneOfThemAreAfraidEnough", "None of them are afraid enough of you to hold back.\n");
    // {0} both
    this.Text("Cyberbane-Hud-RightNow", "Right now: {0}.\n");
    // {0} quote
    this.Text("Cyberbane-Hud-Eb", "{0} eddies");
    this.Text("Cyberbane-Hud-WhatTheyAsk", "what they ask");
    // {0} price
    this.Text("Cyberbane-Hud-YouArePayingThemItGoes", "You are paying them {0}: it goes through once you are back in the game, and anything on its way to you is called off.");
    this.Text("Cyberbane-Hud-CancelThePayment", "Cancel the payment");
    // {0} quote, {1} money
    this.Text("Cyberbane-Hud-TheyWillCallItOffFor", "They will call it off for {0} eddies. You have {1} eddies.");
    this.Text("Cyberbane-Hud-ClickAgainToPay", "\nClick again to pay.");
    // {0} quote
    this.Text("Cyberbane-Hud-ConfirmPayEb", "Confirm: pay {0} eddies");
    // {0} quote
    this.Text("Cyberbane-Hud-PayThemOffEb", "Pay them off: {0} eddies");
    this.Text("Cyberbane-Hud-NotEnoughEddies", "Not enough eddies");
    // {0} quiet
    this.Text("Cyberbane-Hud-Quiet", "quiet {0}");
    this.Text("Cyberbane-Hud-NothingYet", "nothing yet");
    this.Text("Cyberbane-Hud-NOGANG", "NO GANG");
    this.Text("Cyberbane-Hud-1Rival", "1 Rival");
    // {0} a number
    this.Text("Cyberbane-Hud-Rivals", "{0} Rivals");
    // {0} a number
    this.Text("Cyberbane-Hud-Rank", "rank {0}");
    this.Text("Cyberbane-Hud-HereNow", "here now");
    this.Text("Cyberbane-Hud-AtTheirPlace", "at their place");
    // {0} when ("tonight", "in 2 days")
    this.Text("Cyberbane-Hud-Arrives", "arrives {0}");
    this.Text("Cyberbane-Hud-LyingLow", "lying low");
    this.Text("Cyberbane-Hud-YouKnowWhere", "you know where");
    this.Text("Cyberbane-Hud-KeepThem", "Keep them");
    this.Text("Cyberbane-Hud-BuyingAnotherLocation", "Buying another location");
    this.Text("Cyberbane-Hud-ConfirmPutTheWordOut", "Confirm: put the word out");
    // {0} price
    this.Text("Cyberbane-Hud-AskAroundAboutEb", "Ask around: about {0} eddies");
    // {0} price
    this.Text("Cyberbane-Hud-AmbushThemEb", "Ambush them: {0} eddies");
    this.Text("Cyberbane-Hud-HideoutsAreOff", "Hideouts are off");
    this.Text("Cyberbane-Hud-OutAfterYouNow", "Out after you now");
    this.Text("Cyberbane-Hud-YouKnowWhereTheyAre", "You know where they are");
    this.Text("Cyberbane-Hud-TheirFactionIsOff", "Their faction is off");
    this.Text("Cyberbane-Hud-KeepThisOne", "Keep this one");
    this.Text("Cyberbane-Hud-OneOfYourCrew", "One of your crew");
    this.Text("Cyberbane-Hud-OnTheirWayWait", "On their way: wait");
    this.Text("Cyberbane-Hud-ClickAgainToForget", "Click again to forget");
    this.Text("Cyberbane-Hud-ForgetThisRival", "Forget this rival");
    this.Text("Cyberbane-Hud-WordSent", "Called out");
    this.Text("Cyberbane-Hud-SendingWord", "Calling them out");
    this.Text("Cyberbane-Hud-SendWord", "Call them out");
    // {0} count
    this.Text("Cyberbane-Hud-ClickAgainForgetAll", "Click again: forget all {0}");
    this.Text("Cyberbane-Hud-ForgetEveryRival", "Forget every rival");
    // {0} the title V wears
    this.Text("Cyberbane-Hud-Automatic", "Automatic: {0}");
    this.Text("Cyberbane-Hud-Automatic-2", "Automatic");
    this.Text("Cyberbane-Hud-GOINGBY", "GOING BY");
    this.Text("Cyberbane-Hud-EARNED", "EARNED");
    this.Text("Cyberbane-Hud-LOCKED", "LOCKED");
    this.Text("Cyberbane-Hud-EMPTYCHAIR", "EMPTY CHAIR");
    // {0} a Rival's name without the nickname, in capitals
    this.Text("Cyberbane-Hud-NEXT", "NEXT: {0}");
    this.Text("Cyberbane-Hud-NOBODYYET", "NOBODY YET");
    this.Text("Cyberbane-Hud-LEFTNIGHTCITY", "LEFT NIGHT CITY");
    this.Text("Cyberbane-Hud-SQUAREWITHYOU", "SQUARE WITH YOU");
    this.Text("Cyberbane-Hud-KILLEDNOTBYYOU", "KILLED, NOT BY YOU");
    this.Text("Cyberbane-Hud-DEADBYYOURHAND", "DEAD BY YOUR HAND");
    this.Text("Cyberbane-Hud-HuntingYou", "hunting you");
    // {0} a number, {1} an extra piece with its own spacing, often empty, in capitals
    this.Text("Cyberbane-Hud-RANK", "RANK {0}  {1}");
    // {0} a number
    this.Text("Cyberbane-Hud-YourOldestGrudgeMetTimes", "Your oldest grudge: met {0} times");
    // {0} a number, {1} a number, {2} a number
    this.Text("Cyberbane-Hud-MetRanSpared", "Met {0}, ran {1}, spared {2}");
    this.Text("Cyberbane-Hud-NeverMetYou", "Never met you");
    this.Text("Cyberbane-Hud-RUNSWITHYOU", "RUNS WITH YOU");
    this.Text("Cyberbane-Hud-TheyRunWithYou", "They run with your crew now.");
    this.Text("Cyberbane-Hud-NEXTGANG", "NEXT GANG");
    this.Text("Cyberbane-Hud-YOU", "YOU");
    this.Text("Cyberbane-Hud-NoRivalsYet", "No Rivals yet");
    this.Text("Cyberbane-Hud-NoGang", "No gang");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-OF", "  ({0} OF {1})");
    this.Text("Cyberbane-Hud-LIEUTENANTS", "LIEUTENANTS");
    this.Text("Cyberbane-Hud-THEREST", "THE REST");
    this.Text("Cyberbane-Hud-THEFALLEN", "THE FALLEN");
    this.Text("Cyberbane-Hud-WAR", "WAR");
    this.Text("Cyberbane-Hud-WARS", "WARS");
    // {0} wars, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-Hud-WON", "  /  {0} {1} WON");
    // {0} a number, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-Hud-ONTHEROSTER", "{0} ON THE ROSTER{1}");
    // {0} how the gang sees them ("friendly"), {1} the gang as it shows in the phone
    this.Text("Cyberbane-Hud-With", "{0} with {1}");
    this.Text("Cyberbane-Hud-NoGangHoldsAGrudgeYet", "No gang holds a grudge yet");
    // {0} the gang as it shows in the phone, capital first letter, {1} a number
    this.Text("Cyberbane-Hud-Hold", "{0} hold {1}%");
    this.Text("Cyberbane-Hud-NobodyHoldsIt", "Nobody holds it");
    // {0} a number
    this.Text("Cyberbane-Hud-Renown", "Renown {0}");
    this.Text("Cyberbane-Hud-OnePutDownHere", "One put down here");
    // {0} kills
    this.Text("Cyberbane-Hud-PutDownHere", "{0} put down here");
    this.Text("Cyberbane-Hud-NothingYet-2", "Nothing yet");
    this.Text("Cyberbane-Hud-EachCardIsADistrictAnd", "Each card is a district and its holder, coloured by how they treat you: green friendly, amber hostile, red out for blood. The bar is how firmly they hold it.\nClick a district for who else wants it.");
    this.Text("Cyberbane-Hud-EachCardIsADistrictAnd-2", "Each card is a district and how far your name carries there: red a legend, amber known, cyan heard of.\nClick a district for what you have done there.");
    this.Text("Cyberbane-Hud-YouAreHere", "   (you are here)");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-HoldIt", "{0} hold it. ");
    // {0} list
    this.Text("Cyberbane-Hud-WhoHasStreetsHere", "Who has streets here: {0}.\n");
    this.Text("Cyberbane-Hud-CrewTopShare", "That's as far as it goes: the gangs who live here always keep a corner, and your crew gets everything a held district gives.\n");
    this.Text("Cyberbane-Hud-NoGangHasStreetsHere", "No gang has streets here.\n");
    // {0} renown
    this.Text("Cyberbane-Hud-AnswersToYou", "BROKEN, ANSWERS TO YOU");
    this.Text("Cyberbane-Hud-BrokenAnswersToYou", "{0} are broken here and answer to you: nobody comes after you on these streets, and they pay to pass through.\n");
    this.Text("Cyberbane-Hud-NobodyComesHere", "These streets answer to you: nobody comes after you here.\n");
    this.Text("Cyberbane-Hud-YourNameHereOf100", "Your name here: {0} of 100.");
    // {0} peak
    this.Text("Cyberbane-Hud-AtItsHeight", ", at its height {0}");
    // {0} renown, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-Hud-YourRenownHereOf100", "Your renown here: {0} of 100{1}.\n");
    // {0} a number
    this.Text("Cyberbane-Hud-OfThemTheHardWay", ", {0} of them the hard way");
    // {0} a number
    this.Text("Cyberbane-Hud-TakenDownWithoutASound", ", {0} taken down without a sound");
    // {0} quiet
    this.Text("Cyberbane-Hud-TheLastTroubleHereWasAgo", "The last trouble here was {0} ago.");
    this.Text("Cyberbane-Hud-YouHaveNotMadeAnyTrouble", "You have not made any trouble here yet.");
    this.Text("Cyberbane-Hud-SendingThemHomeClickToTake", "Sending them home. Click to take it back");
    this.Text("Cyberbane-Hud-CallingThemClickToTakeIt", "Calling them. Click to take it back");
    this.Text("Cyberbane-Hud-TheyLlAnswerOnceYouRe", "They'll answer once you're back in the game.\n");
    // {0} the first letter of the sentence that says why, {1} the rest of that sentence
    this.Text("Cyberbane-Hud-CanTCallThemNow", "Can't call them now: {0}\n");
    this.Text("Cyberbane-Hud-NothingOnYouRightNowTwo", "Nothing on you right now: two will come and walk with you until you send them home.\n");
    this.Text("Cyberbane-Hud-PayingClickToTakeItBack", "Paying. Click to take it back");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-PayTheCutEb", "Pay the cut: {0} eddies");
    // {0} your crew member's first name
    this.Text("Cyberbane-Hud-OrdersFor", "Orders for {0}");
    this.Text("Cyberbane-Hud-HiringClickToTakeItBack", "Hiring. Click to take it back");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-HireTheSoloEb", "Hire the solo: {0} eddies");
    this.Text("Cyberbane-Hud-ASoloIsOnOfferPick", "A solo is on offer: pick them to hire them.\n");
    // {0} a number
    this.Text("Cyberbane-Hud-WarsYourCrewStartedAndWon", "Wars your crew started and won: {0}.\n");
    this.Text("Cyberbane-Hud-SaveTheName", "Save the name");
    this.Text("Cyberbane-Hud-SaveTheNickname", "Save the nickname");
    this.Text("Cyberbane-Hud-Cancel", "Cancel");
    this.Text("Cyberbane-Hud-TypeANameForYourCrew", "Type a name for your crew (letters, numbers, spaces and - ' . & !, up to 24). Save it empty to go without one.");
    // {0} a name
    this.Text("Cyberbane-Hud-PickAWeaponForItsMods", "Pick a weapon for {0}. Its mods come back to you, and its quality adds to their damage. Take it back any time.");
    // {0} a name, {1} a number
    this.Text("Cyberbane-Hud-PickChromeForFromWhatYou", "Pick chrome for {0} from what you own and don't wear. It goes in for good, up to {1}. Chrome that only helps you is not listed.");
    this.Text("Cyberbane-Hud-YouHaveNoSpareWeaponTo", "No spare weapon to give: everything is equipped.");
    this.Text("Cyberbane-Hud-YouHaveNoSpareChromeThat", "No spare chrome that would help them: what you own is in you, or only helps you.");
    this.Text("Cyberbane-Hud-NoGangToGoToWar", "No gang to go to war on: every gang that fields people is friendly with you.");
    this.Text("Cyberbane-Hud-Back", "Back");
    this.Text("Cyberbane-Hud-HandingItBack", "Handing it back...");
    this.Text("Cyberbane-Hud-TakeYourWeaponBack", "Take your weapon back");
    this.Text("Cyberbane-Hud-AWeaponOnItsWay", "A weapon on its way...");
    this.Text("Cyberbane-Hud-GiveThemAWeapon", "Give them a weapon");
    this.Text("Cyberbane-Hud-NothingOfYours", "nothing of yours");
    this.Text("Cyberbane-Hud-ChromeOnItsWay", "Chrome on its way...");
    this.Text("Cyberbane-Hud-HaveChromePutIn", "Have chrome put in");
    this.Text("Cyberbane-Hud-NoRoomForMoreChrome", "No room: take some out first");
    // {0} chrome, {1} a number
    this.Text("Cyberbane-Hud-OfFitted", "{0} of {1} fitted");
    this.Text("Cyberbane-Hud-FullyTrained", "Fully trained");
    // {0} trained, {1} a number
    this.Text("Cyberbane-Hud-OfDone", "{0} of {1} done");
    this.Text("Cyberbane-Hud-OffToTrain", "Off to train...");
    this.Text("Cyberbane-Hud-SendThemToTrain", "Send them to train");
    this.Text("Cyberbane-Hud-HurtNotYet", "hurt: not yet");
    // {0} a number
    this.Text("Cyberbane-Hud-AwayHours", "away {0} hours");
    // {0} cost
    this.Text("Cyberbane-Hud-EB", "{0}EB");
    this.Text("Cyberbane-Hud-SendThemToStartAWar", "Send them to start a war");
    // {0} a crew rank ("soldier")
    this.Text("Cyberbane-Hud-Needs", "needs {0}");
    this.Text("Cyberbane-Hud-OffToWar", "Off to war...");
    this.Text("Cyberbane-Hud-SparringNow", "Sparring now");
    this.Text("Cyberbane-Hud-ComingToSpar", "Coming to spar...");
    this.Text("Cyberbane-Hud-SparWithThem", "Spar with them");
    this.Text("Cyberbane-Hud-PutThemToWorkEarning", "Put them to work earning");
    this.Text("Cyberbane-Hud-PutThemToRecruiting", "Put them to recruiting");
    this.Text("Cyberbane-Hud-StopTheirWork", "Stop their work");
    this.Text("Cyberbane-Hud-TellingThem", "Telling them...");
    // {0} the work they are doing
    this.Text("Cyberbane-Hud-Now", "now: {0}");
    // {0} a number
    this.Text("Cyberbane-Hud-EBADAY", "{0}EB A DAY");
    this.Text("Cyberbane-Hud-LeavingYourCrew", "leaving your crew");
    this.Text("Cyberbane-Hud-ClickAgainToLetGo", "Click again to let go");
    this.Text("Cyberbane-Hud-LetThemGo", "Let them go");
    this.Text("Cyberbane-Hud-WithYouWait", "with you: wait");
    // {0} text
    this.Text("Cyberbane-Hud-WithYouNowOrdersWaitUntil", "With you now: orders wait until they are home.\n{0}");
    this.Text("Cyberbane-Hud-RenameYourCrew", "Rename your crew");
    this.Text("Cyberbane-Hud-NameYourCrew", "Name your crew");
    this.Text("Cyberbane-Hud-NoNameYet", "no name yet");
    this.Text("Cyberbane-Hud-ChangeItsColours", "Change its colours");
    this.Text("Cyberbane-Hud-ClickForTheNext", "click for the next");
    this.Text("Cyberbane-Hud-RememberTheFallen", "Remember the fallen");
    this.Text("Cyberbane-Hud-NobodyYet", "nobody yet");
    this.Text("Cyberbane-Hud-YOURCREW", "YOUR CREW");
    this.Text("Cyberbane-Hud-War", "war");
    this.Text("Cyberbane-Hud-Wars", "wars");
    // {0} wars, {1} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-Hud-Won", ", {0} {1} won.");
    // {0} your crew's name, in capitals, {1} a number, {2} fallen, {3} an extra piece with its own spacing, often empty
    this.Text("Cyberbane-Hud-OnTheRosterFallen", "{0}\n{1} on the roster, {2} fallen{3}\n");
    this.Text("Cyberbane-Hud-NoGangThinksAnythingOfYour", "No gang thinks anything of your crew yet.\n");
    this.Text("Cyberbane-Hud-THEFALLENTheOnesWhoDied", "THE FALLEN\nPick a name to read what is remembered of them.");
    this.Text("Cyberbane-Hud-THEFALLENNobodyFromYourCrew", "THE FALLEN\nNobody from your crew has died yet.");
    this.Text("Cyberbane-Hud-ASoloOnOffer", "a solo on offer");
    // {0} the gang
    this.Text("Cyberbane-Hud-PutForwardBy", "put forward by {0}");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-YOURCREWOF", "YOUR CREW  ({0} OF {1})");
    // {0} who sent them, in capitals
    this.Text("Cyberbane-Hud-ONOFFERFROM", "ON OFFER FROM {0}");
    // {0} what they do in a crew ("netrunner"), in capitals, {1} an amount of eddies
    this.Text("Cyberbane-Hud-EB-2", "{0}  /  {1}EB");
    this.Text("Cyberbane-Hud-ASoloForHire", "A solo for hire");
    this.Text("Cyberbane-Hud-GONE", "GONE");
    this.Text("Cyberbane-Hud-Nobody", "Nobody");
    this.Text("Cyberbane-Hud-ShowAsAList", "Show as a list");
    this.Text("Cyberbane-Hud-PayingItOffClickToTake", "Paying it off. Click to take it back");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-ClickAgainPayEb", "Click again: pay {0} eddies");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-PayOffThePriceOnYou", "Pay off the price on you ({0} eddies)");
    this.Text("Cyberbane-Hud-ClickAgainEraseItAll", "Click again: erase it all");
    this.Text("Cyberbane-Hud-StartOver", "Start over");
    this.Text("Cyberbane-Hud-ShowTheLedger", "Show the ledger");
    this.Text("Cyberbane-Hud-TellMyStory", "Tell my story");
    this.Text("Cyberbane-Hud-ClickAgainUndoIt", "Click again: undo it");
    this.Text("Cyberbane-Hud-UndoTheLastStartOver", "Undo the last Start over");
    // {0} a length of time ("2h")
    this.Text("Cyberbane-Hud-APEXSQUADDRIVING", "APEX SQUAD DRIVING {0}");
    // {0} when ("tonight", "in 2 days")
    this.Text("Cyberbane-Hud-APEXSQUAD", "APEX SQUAD {0}");
    // {0} why
    this.Text("Cyberbane-Hud-HELD", "HELD: {0}");
    this.Text("Cyberbane-Hud-CREWHELDUP", "CREW HELD UP");
    // {0} a length of time ("2h")
    this.Text("Cyberbane-Hud-CREWINBOUND", "CREW INBOUND {0}");
    // {0} when ("tonight", "in 2 days")
    this.Text("Cyberbane-Hud-CREW", "CREW {0}");
    this.Text("Cyberbane-Hud-SwitchedOffUnderFactionsInMod-2", "Switched off under Factions in Mod Settings: there is nothing to pay them for.");
    this.Text("Cyberbane-Hud-HowTheyTreatYouIsSet", "How they treat you is set under How gangs and corps see you in Mod Settings, so money changes nothing.");
    this.Text("Cyberbane-Hud-AllegianceDecides", "Street Allegiance decides how they treat you, so money changes nothing.");
    this.Text("Cyberbane-Hud-NobodyHereTakesMoneyToForget", "Nobody here takes money to forget you. Corporations and the law cannot be bought off.");
    this.Text("Cyberbane-Hud-TheyLikeYouFriendlyGangsCut", "They like you. Friendly gangs cut their prices on their own turf and warn you when their enemies come for you.");
    this.Text("Cyberbane-Hud-TheyAreNotHostileSoThere", "They are not hostile, so there is nothing to pay them for.");
    this.Text("Cyberbane-Hud-NoTitleYet", "No title yet");
    // {0} the gang ("the Mox"), {1} a number as a word ("three")
    this.Text("Cyberbane-Hud-HereNowOfThemTogether", "{0}   here now, {1} of them together");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-HereNow-2", "{0}   here now");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-Off-2", "{0}   off");
    // {0} the gang ("the Mox"), {1} held
    this.Text("Cyberbane-Hud-Waiting", "{0}   waiting: {1}");
    // {0} the gang ("the Mox"), {1} a length of time ("2h")
    this.Text("Cyberbane-Hud-Breather", "{0}   breather, {1}");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-EveryRivalIsLyingLow", "{0}   every Rival is lying low");
    this.Text("Cyberbane-Hud-NobodyHasEarnedIt", "   nobody has earned it");
    this.Text("Cyberbane-Hud-NobodyHoldsAGrudge", "   nobody holds a grudge");
    // {0} whose it is, capital first letter
    this.Text("Cyberbane-Hud-IsReadyToMove", "{0} is ready to move");
    this.Text("Cyberbane-Hud-Ready", "ready");
    // {0} whose it is, capital first letter
    this.Text("Cyberbane-Hud-Moves", "{0} moves ");
    this.Text("Cyberbane-Hud-Next", "next ");
    // {0} a length of time ("2h")
    this.Text("Cyberbane-Hud-InAbout", "in about {0}");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} held, {3} what else holds it, with its own spacing, often empty
    this.Text("Cyberbane-Hud-Waiting-2", "{0}   {1}  waiting: {2}{3}");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} why, {3} tail
    this.Text("Cyberbane-Hud-Held", "{0}   {1}  held: {2}{3}");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox"), {2} tail
    this.Text("Cyberbane-Hud-AnyMoment-2", "{0}   {1}  any moment{2}");
    // {0} a number
    this.Text("Cyberbane-Hud-H", "{0}h");
    // {0} a number
    this.Text("Cyberbane-Hud-M", "{0}m");
    this.Text("Cyberbane-Hud-Off-3", "   (off)");
    this.Text("Cyberbane-Hud-RightNowCyberbaneIsSwitchedOff", "Right now: Cyberbane is switched off in Mod Settings (Enabled, under General), so nothing reacts.");
    this.Text("Cyberbane-Hud-RightNowCrowdReactionsAreSwitched", "Right now: Civilian reactions is switched off in Mod Settings (under Crowds and morale).");
    this.Text("Cyberbane-Hud-RightNowTheGameCallsThis", "Right now: the game calls this a safe area, so nobody here reacts. Step outside.");
    this.Text("Cyberbane-Hud-RightNowCyberbaneIsNotTracking", "Right now: Cyberbane is not tracking anybody nearby, so nobody can react yet.");
    // {0} a number
    this.Text("Cyberbane-Hud-RightNowYourFaceIsCovered", "Right now: your face is covered, so nobody can place you and nobody reacts. ({0} tracked)");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-RightNowPeopleRunWhenYou", "Right now: people run when you come within {0} metres. ({1} tracked)");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-RightNowPeopleFreezeWithTheir", "Right now people freeze within {0} metres and step aside further out ({1} tracked).");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-RightNowPeopleFlinchAndStep", "Right now: people flinch and step out of your way within {0} metres. ({1} tracked)");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-RightNowPeopleLookOverAt", "Right now: people look over at you within {0} metres. ({1} tracked)");
    // {0} need, {1} a number
    this.Text("Cyberbane-Hud-RightNowNobodyLooksTwiceYet", "Right now: nobody looks twice yet, about {0} short. ({1} tracked)");
    this.Text("Cyberbane-Hud-NothingInParticularYet", "nothing in particular yet");
    this.Text("Cyberbane-Hud-YourBodyCount", "your body count");
    this.Text("Cyberbane-Hud-ItFadesWhileYouLieLow", "It fades while you lie low.");
    this.Text("Cyberbane-Hud-AllThatChrome", "all that chrome");
    this.Text("Cyberbane-Hud-LongSleevesTrousersAndAMask", "Long sleeves, trousers and a mask hide most of it.");
    this.Text("Cyberbane-Hud-TheWayYouCarryYourself", "the way you carry yourself");
    this.Text("Cyberbane-Hud-DressDownAndItEases", "Dress down and it eases.");
    this.Text("Cyberbane-Hud-TheThingsYouHaveDone", "the things you have done");
    this.Text("Cyberbane-Hud-TheStoriesFadeWhileYouLie", "The stories fade while you lie low.");
    this.Text("Cyberbane-Hud-TheHeatYouDrawFromThe", "the heat you draw from the law");
    this.Text("Cyberbane-Hud-StayOffTheNCPDSRadar", "Stay off the NCPD's radar and it cools.");
    this.Text("Cyberbane-Hud-PeopleBarelyKnowYouMakeSome", "People barely know you. Make some noise.");
    // {0} what V is feared for, {1} a sentence about it
    this.Text("Cyberbane-Hud-PeopleFearYouMostlyFor", "People fear you mostly for {0}. {1}");
  }

  // ---- Hud (2) -------------------------------------------------------------------------------------------------
  protected func DefineHud2() -> Void {
    this.Text("Cyberbane-Hud-NoGangHasFormedAnOpinion", "No gang has formed an opinion of you yet.\n\nWork in their territory and that changes quickly.");
    this.Text("Cyberbane-Hud-HostileGangsSendCrewsVendettaMeans", "Hostile gangs send crews; a vendetta means their people shoot on sight. Those come first.\n\n");
    this.Text("Cyberbane-Hud-ToBeThoughtWellOfHurt", "To be thought well of: hurt the gang they are at war with, put their people down\n");
    this.Text("Cyberbane-Hud-WithoutKillingThemLetTheirNames", "without killing them, let their names walk, spend time on their streets without\n");
    this.Text("Cyberbane-Hud-TroubleOrWalkUpToTheir", "trouble, or walk up to their people and greet them. Friendly gangs cut their prices on\n");
    this.Text("Cyberbane-Hud-TheirOwnTurfAndWarnYou", "their own turf and warn you when their enemies come for you. To be feared without a\n");
    this.Text("Cyberbane-Hud-BodyIntimidateTheirPeopleSomebodyAfraid", "body: intimidate their people. Somebody afraid enough gives up one of their Rivals.\n\n");
    this.Text("Cyberbane-Hud-ClickAGangToSeeMore", "Click a gang to see more about them, and to pay off one that wants you dead.");
    this.Text("Cyberbane-Hud-YourNameHasNotTravelledTo", "Your name has not travelled to any district yet.");
    this.Text("Cyberbane-Hud-WordSpreadsOutwardFromWhereThings", "Word spreads from where things happened: a legend in one district can be a nobody in the next.");
    this.Text("Cyberbane-Hud-WALLEDOFF", "WALLED OFF");
    // {0} the gang's short name
    this.Text("Cyberbane-Hud-MOVINGIN", "{0} MOVING IN");
    // {0} the gang's short name, {1} a number
    this.Text("Cyberbane-Hud-VS", "VS {0} {1}%");
    this.Text("Cyberbane-Hud-MOVEDIN", "MOVED IN");
    this.Text("Cyberbane-Hud-SHARED", "SHARED");
    this.Text("Cyberbane-Hud-HELD-2", "HELD");
    this.Text("Cyberbane-Hud-TurfWarsAreOffInMod", "Turf wars are off in Mod Settings: every gang keeps its own streets whatever you do to it.");
    this.Text("Cyberbane-Hud-EveryGangIsAtFullStrength", "Every gang is at full strength.");
    // {0} out
    this.Text("Cyberbane-Hud-TheyRebuildWhileYouLeaveThem", "{0}Left alone, they rebuild. Break one and the gang at war with it next door moves in.");
    this.Text("Cyberbane-Hud-TheyGotAwayFromYouBleeding", "They got away from you bleeding.");
    this.Text("Cyberbane-Hud-YouBeatThemDownAndLeft", "You beat them down and left them alive.");
    this.Text("Cyberbane-Hud-TheyPutYouDownOnce", "They put you down once.");
    this.Text("Cyberbane-Hud-TheyAreAvengingSomeoneYouKilled", "They are avenging someone you killed.");
    this.Text("Cyberbane-Hud-TheyCameForYourHeadAnd", "They came for your head and lost you.");
    this.Text("Cyberbane-Hud-TheyRanWithYourCrewThen", "They ran with your crew, then turned on you.");
    this.Text("Cyberbane-Hud-TheyRememberYou", "They remember you.");
    this.Text("Cyberbane-Hud-TheyAreDead", "They are dead.");
    this.Text("Cyberbane-Hud-TheyHaveLeftNightCity", "They have left Night City.");
    this.Text("Cyberbane-Hud-TheyAreSquareWithYou", "They're square with you and won't come looking again.");
    this.Text("Cyberbane-Hud-TheyAreHuntingYou", "They are hunting you.");
    this.Text("Cyberbane-Hud-TheyOweYouTheirLife", "They owe you their life.");
    this.Text("Cyberbane-Hud-TheyHaveGoneQuiet", "They have gone quiet.");
    this.Text("Cyberbane-Hud-TheyAreAtLargeAndNext", "They are at large, and next in line to come for you.");
    this.Text("Cyberbane-Hud-TheyAreAtLarge", "They are at large.");
    this.Text("Cyberbane-Hud-EveryRivalIsForgottenInThe", "Every Rival is forgotten as soon as you are back in the game: the ones after you stop, and nobody on this list comes for you again. Loading an older save of this playthrough forgets them too.\nClick again to take it back.");
    this.Text("Cyberbane-Hud-NoActiveRivalsYetLeaveSomeone", "No Rivals yet.\n\nLeave somebody alive after you put them down, or let a wounded enemy get away, and they may come back with your name.");
    // {0} strong
    this.Text("Cyberbane-Hud-Strengths", "Strengths: {0}.\n");
    // {0} weak
    this.Text("Cyberbane-Hud-WeakSpots", "Weak spots: {0}.\n");
    // {0} their weak spot, in a few words
    this.Text("Cyberbane-Hud-FatalFlawKillsThemOutright", "Fatal flaw: {0} kills them outright.\n");
    this.Text("Cyberbane-Hud-TheirPeopleMayKnowAFatal", "Their people may know a fatal flaw. Squeeze one, scan one, or ask around.\n");
    // {0} what the street says of the Rival
    this.Text("Cyberbane-Hud-OnTheStreet", "On the street: {0}\n");
    // A Rival's file in the Hub. {0} the district they come from
    this.Text("Cyberbane-Hud-RivalHomeGround", "Home ground: {0}.\n");
    // {0} how long ago, short as the Hub writes it elsewhere ("2d", "5h", "40m": Cyberbane-Hud-D, -H, -M)
    this.Text("Cyberbane-Hud-RivalLastCrossed", "Last crossed paths with you {0} ago.\n");
    // {0} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-Hud-Says", "Says: \"{0}\"\n");
    // {0} the Rival's story, sentences
    this.Text("Cyberbane-Hud-TheirStory", "Their story: {0}\n");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-FamilyOfWhomYouKilled", "Family of {0}, whom you killed.\n");
    // {0} scars
    this.Text("Cyberbane-Hud-CarriesYourMark", "Carries your mark: {0}.\n");
    // {0} chrome
    this.Text("Cyberbane-Hud-Chrome", "Chrome: {0}.\n");
    // {0} count, {1} cap
    this.Text("Cyberbane-Hud-OfAPossibleAreStillLooking", "{0} of a possible {1} are still looking for you. They come back a rank higher each time one escapes.");
    this.Text("Cyberbane-Hud-NobodyNewCanTakeAgainstYou", "\nNobody new can take against you until you clear some, so the ones you have come faster.");
    this.Text("Cyberbane-Hud-ForgottenAsSoonAsYouAre", "Forgotten as soon as you are back in the game, on this save and every other of this playthrough.");
    this.Text("Cyberbane-Hud-ClickAgainToForgetThemUntil", "Click again to forget them. Until you go back to the game, you can still keep them.");
    this.Text("Cyberbane-Hud-PuttingTheWordOutSomebodyTexts", "Putting the word out. Somebody texts you a price as soon as you are back in the game.");
    // {0} price
    this.Text("Cyberbane-Hud-PayingEbForWhereTheyAre", "Paying {0} eddies for where they are. It goes through as soon as you are back in the game.");
    this.Text("Cyberbane-Hud-WaitingAtTheirPlaceRightNow", "Waiting at their place right now, and not expecting you.");
    this.Text("Cyberbane-Hud-TheStreet", "the street");
    // {0} ago
    this.Text("Cyberbane-Hud-Ago", ", {0} ago");
    // {0} from, {1} where, with its own word ("in Kabuki"), {2} when
    this.Text("Cyberbane-Hud-WordFromSeenGoOnFoot", "Word from {0}: seen {1}{2}. Go on foot and they may not see you coming.");
    this.Text("Cyberbane-Hud-ClickAgainToPutTheWord", "Click again to put the word out for where they are hiding.");
    // {0} price, {1} V's eddies, a number
    this.Text("Cyberbane-Hud-PutTheWordOutAndSomebody", "Put the word out and somebody texts you where they are hiding, for about {0} eddies. Answer in the thread, then go there on foot. You have {1} eddies.");
    // {0} price
    this.Text("Cyberbane-Hud-ClickAgainToPayEbFor", "Click again to pay {0} eddies for where they are hiding.");
    // {0} price, {1} V's eddies, a number
    this.Text("Cyberbane-Hud-EbBuysWhereTheyAreHiding", "{0} eddies buys where they are hiding. Go there on foot and catch them unawares. You have {1} eddies.");
    this.Text("Cyberbane-Hud-TurnOnTipsOnWhereRivals", "Turn on Tips on where Rivals are (under Rivals in Mod Settings) to buy where they are hiding.");
    this.Text("Cyberbane-Hud-TheirFactionIsSwitchedOffUnder", "Switched off under Factions in Mod Settings: nobody of theirs is sent after you.");
    this.Text("Cyberbane-Hud-NobodySellsWhereTheyAreWhile", "Nobody sells where they are while they are out after you.");
    // {0} the heading: Cyberbane-Hud-Automatic-2 in capitals, then a line break
    this.Text("Cyberbane-Hud-YouGoByTheBestTitle", "{0}You go by the best title you earn, and have not earned one yet. Click a title for what it takes.");
    // {0} a title of V's
    this.Text("Cyberbane-Hud-YouGoByTheBestTitle-2", "You go by the best title you have earned, which is {0}.\n");
    this.Text("Cyberbane-Hud-YouGoByThis", "You go by this.\n");
    this.Text("Cyberbane-Hud-NotEarnedYet", "Not earned yet.\n");
    // A title V has earned but does not go by, under its name on the Titles page.
    this.Text("Cyberbane-Hud-TitleEarned", "Earned.\n");
    // {0} need
    this.Text("Cyberbane-Hud-WHATITTAKES", "\nWHAT IT TAKES\n{0}\n");
    // {0} what the title does, a sentence
    this.Text("Cyberbane-Hud-WHATITDOES", "\nWHAT IT DOES\n{0}\n");
    this.Text("Cyberbane-Hud-OnlyTheTitleYouGoBy", "\nOnly the title you go by has any effect.");
    this.Text("Cyberbane-Hud-TitleEffectsAreSwitchedOffIn", "\nTitle effects are switched off in Mod Settings.");
    this.Text("Cyberbane-Hud-TitleNameOnly", "Nothing beyond the name. It is what people call you, and changes nothing in play.");
    // {0} a number
    this.Text("Cyberbane-Hud-D", "{0}d");
    this.Text("Cyberbane-Hud-STREETFILESUBJECTVNothingOn", "STREET FILE // SUBJECT: V\n\nNothing on file. Nobody has anything on you yet.");
    this.Text("Cyberbane-Hud-STREETFILESUBJECTV", "STREET FILE // SUBJECT: V\n");
    this.Text("Cyberbane-Hud-PutTogetherFromWhatPeopleSaw", "Put together from what people saw and passed on. Most recent first.\n");
    this.Text("Cyberbane-Hud-WorkNobodyWitnessedNeverReachesThis", "Work nobody witnessed never reaches this page.\n\n");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-TALLYPutDownTimesRecognisedTimes", "TALLY   put down {0} times      recognised {1} times");
    // {0} a number
    this.Text("Cyberbane-Hud-RivalsSpared", "      rivals spared {0}\n");
    // {0} a number, {1} a number
    this.Text("Cyberbane-Hud-RivalsPutDownApexEnforcersKilled", "        rivals put down {0}      apex enforcers killed {1}");
    // {0} a number
    this.Text("Cyberbane-Hud-NeverPinnedOnYou", "      never pinned on you {0}\n");
    // {0} an amount of eddies, {1} spent
    this.Text("Cyberbane-Hud-TributeTakenEbPaidOutFor", "        tribute taken {0} eddies      paid out for peace {1} eddies\n");
    // {0} the main style, {1} its share, {2} the others with theirs
    this.Text("Cyberbane-Hud-StyleShares", "        style {0} ({1}%), then {2}\n");
    this.Text("Cyberbane-Hud-StyleOnly", "        style {0}\n");
    // {0} what V has done so far, {1} what it takes
    this.Text("Cyberbane-Hud-StyleNotSettled", "        style not settled yet ({0} of {1})\n");
    this.Text("Cyberbane-Hud-StyleGuide", "        Your style is what you do most, fading slowly. Butcher: kills, most of all brutal ones. Ghost: kills and takedowns nobody sees. Operator: putting people down alive in a fight. Brawler: fists, clubs and Gorilla Arms. Netrunner: quickhacks. Chromed: fighting with a Sandevistan, Kerenzikov or Berserk running.\n");
    this.Text("Cyberbane-Hud-WarmedToYou", "warmed to you");
    this.Text("Cyberbane-Hud-TookOffence", "took offence");
    this.Text("Cyberbane-Hud-FearYouMore", "fear you more");
    this.Text("Cyberbane-Hud-GaveUpARival", "gave up a Rival");
    this.Text("Cyberbane-Hud-PaidYouOff", "paid you off");
    this.Text("Cyberbane-Hud-TodayFromTalkingToTheirPeople", "Today, from talking to their people: they ");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-OneOf", "one of {0}");
    this.Text("Cyberbane-Hud-OneOfTheirOwn", "one of their own");
    // {0} the gang ("the Mox"), {1} a name
    this.Text("Cyberbane-Hud-YouLeanedOnUntilTheyGave", "You leaned on {0} until they gave up {1}.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouShookDownForEb", "You shook down {0} for {1} eddies.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-TalkingToTheirPeopleWarmedTo", "Talking to their people warmed {0} to you.");
    this.Text("Cyberbane-Hud-TalkingToPeopleWarmedThemTo", "Talking to people warmed them to you.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-TookOffenceAtHowYouSpoke", "{0} took offence at how you spoke to their people.");
    this.Text("Cyberbane-Hud-PeopleTookOffenceAtHowYou", "People took offence at how you spoke to them.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-LeaningOnTheirPeopleMadeFear", "Leaning on their people made {0} fear you more.");
    this.Text("Cyberbane-Hud-LeaningOnPeopleMadeTheStreet", "Leaning on people made the street fear you more.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidEbForWhereA", "You paid {0} {1} eddies for where a Rival was hiding.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-AFanStoodYouADrink", "A fan stood you a drink: {0} eddies.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidEbToWalkTheir", "You paid {0} {1} eddies to walk their streets in peace for a few hours.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidEbForSafePassage", "You paid {0} eddies for safe passage.");
    // {0} the gang  as an owner ("the Mox's"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouRobbedBagmanOfEb", "You robbed {0} bagman of {1} eddies.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouRobbedABagmanOfEb", "You robbed a bagman of {0} eddies.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouDidAFavourForEb", "You did {0} a favour, for {1} eddies.");
    // {0} the corporation, {1} eddies
    this.Text("Cyberbane-Hud-YouDidAContractFor", "You did a contract for {0}, for {1} eddies.");
    this.Text("Cyberbane-Hud-YouDidSomebodyAFavour", "You did somebody a favour.");
    this.Text("Cyberbane-Hud-YouCrashedASitDownBetween", "You crashed a sit-down between two gangs.");
    this.Text("Cyberbane-Hud-YouShotSomebodyWhoHadGiven", "You shot somebody who had given up.");
    this.Text("Cyberbane-Hud-YouCalledOutARivalThey", "You called out a Rival. They named a place.");
    this.Text("Cyberbane-Hud-ARivalCalledYouOutAnd", "A Rival called you out and named a place.");
    this.Text("Cyberbane-Hud-YouRanARivalOutOf", "You ran a Rival out of Night City.");
    this.Text("Cyberbane-Hud-FamilyOfARivalYouKilled", "Family of a Rival you killed swore to finish what they started.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouMadeTalk", "You made {0} talk.");
    // {0} a name
    this.Text("Cyberbane-Hud-YouLearntSFatalFlaw", "You learnt {0}'s fatal flaw.");
    this.Text("Cyberbane-Hud-ARivalDiedOfTheFatal", "A Rival died of the fatal flaw you found.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouTurnedIntoAnInformant", "You turned {0} into an informant.");
    this.Text("Cyberbane-Hud-AnInformantOfYoursTextedA", "An informant of yours texted a tip.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidEbToCallOff", "You paid {0} {1} eddies to call off the crew coming for you.");
    this.Text("Cyberbane-Hud-YouPaidAWitnessToForget", "You paid a witness to forget what they saw.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidSomebodyEbToKeep", "You paid somebody {0} eddies to keep watch for you.");
    this.Text("Cyberbane-Hud-AKidSquaredUpToYou", "A kid squared up to you for a name. You put them down.");
    this.Text("Cyberbane-Hud-AKidSquaredUpToYou-2", "A kid squared up to you for a name, and won.");
    this.Text("Cyberbane-Hud-AKidSquaredUpToYou-3", "A kid squared up to you for a name. You walked away.");
    this.Text("Cyberbane-Hud-YouShotAKidWhoCame", "You shot a kid who came at you with their fists.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouHurtPeopleLookAfter", "You hurt people {0} look after.");
    this.Text("Cyberbane-Hud-YouHurtPeopleSomebodyLooksAfter", "You hurt people somebody looks after.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouLetOneOfWalkWith", "You let one of {0} walk with their hands up.");
    this.Text("Cyberbane-Hud-YouLetSomebodyWalkWithTheir", "You let somebody walk with their hands up.");
    // {0} the gang ("the Mox"), capital first letter, {1} an amount of eddies
    this.Text("Cyberbane-Hud-PutAPriceOnYourHead", "{0} put a price on your head: {1} eddies.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-SomebodyPutAPriceOnYour", "Somebody put a price on your head: {0} eddies.");
    this.Text("Cyberbane-Hud-YouPaidOffThePriceOn", "You paid off the price on your head.");
    this.Text("Cyberbane-Hud-WhoeverPutThePriceOnYour", "Whoever put the price on your head is dead, and the price with them.");
    this.Text("Cyberbane-Hud-ThePriceOnYourHeadCame", "The price on your head came down.");
    // {0} a number
    this.Text("Cyberbane-Hud-YouKilledABountyHunterRanked", "You killed a bounty hunter ranked {0} on the ladder.");
    // {0} a number
    this.Text("Cyberbane-Hud-YouBeatABountyHunterRanked", "You beat a bounty hunter ranked {0} and left them breathing.");
    this.Text("Cyberbane-Hud-YouReachedTheTopOfThe", "You reached the top of the hunters' ladder.");
    // {0} a number
    this.Text("Cyberbane-Hud-YouClimbedToNumberOnThe", "You climbed to number {0} on the hunters' ladder.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-WarnedYouOff", "{0} warned you off.");
    this.Text("Cyberbane-Hud-ACorporationWarnedYouOff", "A corporation warned you off.");
    // {0} an amount of eddies, {1} the gang ("the Mox")
    this.Text("Cyberbane-Hud-ACorporationOfferedYouEbTo", "A corporation offered you {0} eddies to kill the leader of {1}.");
    this.Text("Cyberbane-Hud-ACorporationOfferedYouAContract", "A corporation offered you a contract.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-SentPeopleToWatchYourBack", "{0} sent people to watch your back.");
    this.Text("Cyberbane-Hud-AGangSentPeopleToWatch", "A gang sent people to watch your back.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouBecameOneOf", "You became one of {0}.");
    this.Text("Cyberbane-Hud-YouJoinedAGang", "You joined a gang.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouStoppedBeingOneOf", "You stopped being one of {0}.");
    this.Text("Cyberbane-Hud-YouLeftAGang", "You left a gang.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YourGangAskedYouToPut", "Your gang asked you to put down five of {0} in a week.");
    this.Text("Cyberbane-Hud-YourGangAskedAFavour", "Your gang asked a favour.");
    this.Text("Cyberbane-Hud-YouCameThroughForYourGang", "You came through for your gang.");
    this.Text("Cyberbane-Hud-YouLetYourGangDown", "You let your gang down.");
    // {0} the gang ("the Mox"), capital first letter, {1} an amount of eddies
    this.Text("Cyberbane-Hud-PaidEbToGetOneOf", "{0} paid {1} eddies to get one of theirs back.");
    this.Text("Cyberbane-Hud-AGangPaidARansom", "A gang paid a ransom.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-RefusedYourRansomAndCameFor", "{0} refused your ransom and came for their own.");
    this.Text("Cyberbane-Hud-AGangRefusedYourRansom", "A gang refused your ransom.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouHandedAPrisonerTo", "You handed a prisoner to {0}.");
    this.Text("Cyberbane-Hud-YouHandedOverAPrisoner", "You handed over a prisoner.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouFedALieThroughThe", "You fed {0} a lie through the street.");
    this.Text("Cyberbane-Hud-YouFedTheStreetALie", "You fed the street a lie.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-SomebodySoldYourLieOutTo", "Somebody sold your lie out to {0}.");
    this.Text("Cyberbane-Hud-SomebodySoldYouOut", "Somebody sold you out.");
    this.Text("Cyberbane-Hud-YouSavedAnInformantFromTheir", "You saved an informant from their own gang.");
    this.Text("Cyberbane-Hud-AnInformantOfYoursWasRun", "An informant of yours was run down by their own gang.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouPaidACrewOfTo", "You paid a crew of {0} to say they never found you.");
    this.Text("Cyberbane-Hud-YouPaidOffACrew", "You paid off a crew.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouTalkedACrewOfInto", "You talked a crew of {0} into walking away.");
    this.Text("Cyberbane-Hud-YouTalkedACrewDown", "You talked a crew down.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouThreatenedByTextAndThey", "You threatened {0} by text, and they backed down.");
    this.Text("Cyberbane-Hud-AThreatByTextMadeA", "A threat by text made a gang back down.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouToldToComeAndTry", "You told {0} to come and try it.");
    this.Text("Cyberbane-Hud-YouDaredAGangToCome", "You dared a gang to come for you.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouStaredDownAndTheirPeople", "You stared down {0}, and their people ran.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-LetYouWalkAwayOnce", "{0} let you walk away, once.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouBeatOneOnOneWhile", "You beat {0} one on one while their people watched.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouAndCalledItEven", "You and {0} called it even.");
    // {0} the Rival
    this.Text("Cyberbane-Hud-TheirGangTalkedOutOfIt", "{0}'s own people talked them out of coming after you.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouHumiliatedWhereTheyLay", "You humiliated {0} where they lay.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouTookATrophyOff", "You took a trophy off {0}.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-CameBackFromTheDead", "{0} came back from the dead.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-SworeVengeanceForSomebodyYouKilled", "{0} swore vengeance for somebody you killed.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-LongGoneFromNightCityGot", "{0}, long gone from Night City, got in touch.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-WentUnderTheKnifeForYou", "{0} went under the knife for you.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouSetARivalOn", "You set a Rival on {0}.");
    // {0} a Rival's name, capital first letter
    this.Text("Cyberbane-Hud-SLookoutSawYouAndGot", "{0}'s lookout saw you and got away; they moved.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-YouHeardWhichRipperdocWasIn", "You heard which ripperdoc {0} was in.");
    // {0} a Rival's name
    this.Text("Cyberbane-Hud-OneRivalKilledAnotherIsGone", "One Rival killed another: {0} is gone.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-WonAFightWithTheirEnemies", "{0} won a fight with their enemies in the street.");
    this.Text("Cyberbane-Hud-TwoGangsFoughtInTheStreet", "Two gangs fought in the street.");
    // {0} the gang ("the Mox"), capital first letter, {1} an amount of eddies
    this.Text("Cyberbane-Hud-PaidYouEbForAJob", "{0} paid you {1} eddies for a job.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-ACorporationPaidYouEbFor", "A corporation paid you {0} eddies for a job.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-PlantedATrackerOnYou", "{0} planted a tracker on you.");
    this.Text("Cyberbane-Hud-SomebodyPlantedATrackerOnYou", "Somebody planted a tracker on you.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-DeclaredOpenSeasonOnYou", "{0} declared open season on you.");
    this.Text("Cyberbane-Hud-AGangDeclaredOpenSeasonOn", "A gang declared open season on you.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouSurvivedOpenSeason", "You survived {0} open season.");
    this.Text("Cyberbane-Hud-YouSurvivedOpenSeason-2", "You survived open season.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouEndedOpenSeasonByKilling", "You ended {0} open season by killing the one who called it.");
    this.Text("Cyberbane-Hud-YouEndedAnOpenSeasonBy", "You ended an open season by killing the one who called it.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouWalkedThroughAmbushOnThe", "You walked through {0} ambush on the way to a job.");
    this.Text("Cyberbane-Hud-YouWalkedThroughAnAmbush", "You walked through an ambush.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouPaidScoutToSayThey", "You paid {0} scout to say they never found you.");
    this.Text("Cyberbane-Hud-YouPaidAScoutToSay", "You paid a scout to say they never found you.");
    // {0} the gang ("the Mox"), capital first letter, {1} an amount of eddies
    this.Text("Cyberbane-Hud-PaidYouYourCutEb", "{0} paid you your cut: {1} eddies.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouWerePaidYourCutEb", "You were paid your cut: {0} eddies.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouThrewInWith", "You threw in with {0}.");
    this.Text("Cyberbane-Hud-YouPickedASideInThe", "You picked a side in the war.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouSetOnTheirEnemiesWith", "You set {0} on their enemies with a lie.");
    this.Text("Cyberbane-Hud-YouSetTwoGangsOnEach", "You set two gangs on each other with a lie.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-MadeATruceWithTheirEnemies", "{0} made a truce with their enemies, against you.");
    this.Text("Cyberbane-Hud-TwoGangsMadeATruceAgainst", "Two gangs made a truce against you.");
    this.Text("Cyberbane-Hud-ADistrictBecameYours", "A district became yours.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-TheGangsPaidTheirWayThrough", "The gangs paid their way through your streets: {0} eddies.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouDidAFavourAndThey", "You did {0} a favour, and they called it off.");
    this.Text("Cyberbane-Hud-AFavourBoughtYouPeace", "A favour bought you peace.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidTheClawsEbFor", "You paid the Claws {0} eddies for protection.");
    this.Text("Cyberbane-Hud-YouDidnTPayTheClaws", "You didn't pay the Claws' protection.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-ExecutedSomebodyAndNobodyStoppedThem", "{0} executed somebody, and nobody stopped them.");
    this.Text("Cyberbane-Hud-SomebodyWasExecutedAndNobodyStopped", "Somebody was executed, and nobody stopped it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouSavedOneOfFromAn", "You saved one of {0} from an execution.");
    this.Text("Cyberbane-Hud-YouStoppedAnExecution", "You stopped an execution.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-RanDownTheOneTheyWere", "{0} ran down the one they were hunting.");
    this.Text("Cyberbane-Hud-AGangRanSomebodyDown", "A gang ran somebody down.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouSavedOneOfFromThe", "You saved one of {0} from the people hunting them.");
    this.Text("Cyberbane-Hud-YouSavedSomebodyFromAGang", "You saved somebody from a gang's hunt.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-WonAStreetFightAndTook", "{0} won a street fight and took ground.");
    this.Text("Cyberbane-Hud-AStreetFightDecidedWhoHolds", "A street fight decided who holds the ground.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouStoodWithInAStreet", "You stood with {0} in a street fight, and won it with them.");
    this.Text("Cyberbane-Hud-YouPickedASideInA", "You picked a side in a street fight, and won.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouStoodWithInAStreet-2", "You stood with {0} in a street fight, and lost it with them.");
    this.Text("Cyberbane-Hud-YouPickedASideInA-2", "You picked a side in a street fight, and lost.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouDecidedWhoRuns", "You decided who runs {0}.");
    this.Text("Cyberbane-Hud-YouDecidedWhoRunsAGang", "You decided who runs a gang.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouKilledBothOfWouldBe", "You killed both of {0} would-be leaders.");
    this.Text("Cyberbane-Hud-YouKilledBothWouldBeLeaders", "You killed both would-be leaders.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouShotUpFuneral", "You shot up {0} funeral.");
    this.Text("Cyberbane-Hud-YouShotUpAFuneral", "You shot up a funeral.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouPaidYourRespectsAtFuneral", "You paid your respects at {0} funeral.");
    this.Text("Cyberbane-Hud-YouPaidYourRespectsAtA", "You paid your respects at a funeral.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouTookTheGunsWereBuying", "You took the guns {0} were buying.");
    this.Text("Cyberbane-Hud-YouHitAnArmsDeal", "You hit an arms deal.");
    // {0} the gang  as an owner ("the Mox's"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouHitRacketForEb", "You hit {0} racket for {1} eddies.");
    // {0} an amount of eddies
    this.Text("Cyberbane-Hud-YouHitARacketForEb", "You hit a racket for {0} eddies.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouBrokeUpSomethingHadPlanned", "You broke up something {0} had planned.");
    this.Text("Cyberbane-Hud-YouBrokeUpAGangS", "You broke up a gang's plans.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouBeatApexSquadAllFour", "You beat {0} apex squad, all four.");
    this.Text("Cyberbane-Hud-YouBeatAnApexSquadAll", "You beat an apex squad, all four.");
    // History, what V did. {0} the gang (the "Somebody" lines stand in when it's not known which)
    this.Text("Cyberbane-Hud-LogFavourKilled", "You did {0} a favour the wrong way: the one who owed them is dead.");
    this.Text("Cyberbane-Hud-LogFavourKilledSomebody", "You did a favour the wrong way: the one who owed is dead.");
    this.Text("Cyberbane-Hud-LogRansomTrap", "You went to collect a ransom from {0}, and it was a trap.");
    this.Text("Cyberbane-Hud-LogRansomTrapSomebody", "You went to collect a ransom, and it was a trap.");
    this.Text("Cyberbane-Hud-LogSpokeFor", "You spoke for {0} at a sit-down.");
    this.Text("Cyberbane-Hud-LogSpokeForSomebody", "You spoke for a gang at a sit-down.");
    this.Text("Cyberbane-Hud-LogBetrayal", "You went to war on {0} while they called you a friend.");
    this.Text("Cyberbane-Hud-LogBetrayalSomebody", "You went to war on a gang that called you a friend.");
    // {0} the gang, {1} eddies ("Somebody": {0} eddies)
    this.Text("Cyberbane-Hud-LogGoodsSold", "You sold {0} a load of goods for {1} eddies.");
    this.Text("Cyberbane-Hud-LogGoodsSoldSomebody", "You sold a load of goods for {0} eddies.");
    this.Text("Cyberbane-Hud-LogStronghold", "You cleared out a stronghold of {0}, for {1} eddies.");
    this.Text("Cyberbane-Hud-LogStrongholdSomebody", "You cleared out a gang's stronghold, for {0} eddies.");
    // {0} the gang ("the Mox"), {1} the gang ("the Mox")
    this.Text("Cyberbane-Hud-OfTookItPersonally", "{0} of {1} took it personally.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-TookItPersonally", "{0} took it personally.");
    // {0} a number, {1} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouPutDownARankRival", "You put down a rank {0} rival from {1}.");
    // {0} a number
    this.Text("Cyberbane-Hud-YouPutDownARankRival-2", "You put down a rank {0} rival.");
    // {0} a number, {1} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouCaughtARankRivalFrom", "You caught a rank {0} rival from {1} where they were lying low. They never saw you.");
    // {0} a number
    this.Text("Cyberbane-Hud-YouCaughtARankRivalWhere", "You caught a rank {0} rival where they were lying low. They never saw you.");
    this.Text("Cyberbane-Hud-AJobOfYoursMadeThe", "A job of yours made the rounds.");
    // {0} a number
    this.Text("Cyberbane-Hud-PeopleAreStillTalkingAboutThe", "People are still talking about the {0} you left behind.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-YouTookDownSomebodyWhoMattered", "You took down somebody who mattered to {0}.");
    this.Text("Cyberbane-Hud-YouTookDownSomebodyWhoMattered-2", "You took down somebody who mattered.");
    // {0} the gang  as an owner ("the Mox's")
    this.Text("Cyberbane-Hud-YouPutDownOneOfApex", "You put down one of {0} apex squad.");
    this.Text("Cyberbane-Hud-YouPutDownOneOfAn", "You put down one of an apex squad.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-SworeAVendettaAgainstYou", "{0} swore a vendetta against you.");
    // {0} the gang ("the Mox"), {1} an amount of eddies
    this.Text("Cyberbane-Hud-YouPaidEbToCallIt", "You paid {0} {1} eddies to call it off.");
    // {0} the gang ("the Mox"), capital first letter, {1} an amount of eddies
    this.Text("Cyberbane-Hud-PaidYouEbToStayOn", "{0} paid you {1} eddies to stay on your good side.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-PutYouDown", "{0} put you down.");
    this.Text("Cyberbane-Hud-SomebodyPutYouDown", "Somebody put you down.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-DecidedYouAreAllRight", "{0} decided you are all right.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-StartedTreatingYouLikeOneOf", "{0} started treating you like one of their own.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-TookOverTheStreets", "{0} took over the streets.");
    // {0} the gang ("the Mox"), capital first letter
    this.Text("Cyberbane-Hud-CameBackToTakeTheirStreets", "{0} came back to take their streets.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-OneOfYourCrewStartedA", "One of your crew started a war on {0}, and won it.");
    this.Text("Cyberbane-Hud-OneOfYourCrewStartedA-2", "One of your crew started a war, and won it.");
    // {0} the gang ("the Mox")
    this.Text("Cyberbane-Hud-OneOfYourCrewWentTo", "One of your crew went to war on {0}, and did not come back.");
    this.Text("Cyberbane-Hud-OneOfYourCrewWentTo-2", "One of your crew went to war, and did not come back.");
    // {0} a number, {1} the gang ("the Mox")
    this.Text("Cyberbane-Hud-ARankRivalFromDiedAnd", "A rank {0} rival from {1} died, and not by your hand.");
    // {0} a number
    this.Text("Cyberbane-Hud-ARankRivalDiedAndNot", "A rank {0} rival died, and not by your hand.");
    this.Text("Cyberbane-Hud-PeopleRun", "people run");
    this.Text("Cyberbane-Hud-PeopleAreAfraid", "people are afraid");
    this.Text("Cyberbane-Hud-PeopleAreUneasy", "people are uneasy");
    this.Text("Cyberbane-Hud-PeopleNotice", "people notice");
    this.Text("Cyberbane-Hud-NobodyMinds", "nobody minds");
    this.Text("Cyberbane-Hud-Butcher", "Butcher");
    this.Text("Cyberbane-Hud-Operator", "Operator");
    this.Text("Cyberbane-Hud-Chromed", "Chromed");
    this.Text("Cyberbane-Hud-Netrunner", "Netrunner");
    this.Text("Cyberbane-Hud-Brawler", "Brawler");
    this.Text("Cyberbane-Hud-Undefined", "Undefined");
    this.Text("Cyberbane-Hud-Disciplined", "Disciplined");
    this.Text("Cyberbane-Hud-Mixed", "Mixed");
    this.Text("Cyberbane-Hud-Friendly", "Friendly");
    this.Text("Cyberbane-Hud-Vendetta", "Vendetta");
    this.Text("Cyberbane-Hud-AtLarge", "at large");
    this.Text("Cyberbane-Hud-OwesYouTheirLife", "owes you their life");
    this.Text("Cyberbane-Hud-Quiet-2", "quiet");
    this.Text("Cyberbane-Hud-ClothesAreNotReadModSettings", "Clothes and masks count is off in Mod Settings, so all your chrome shows.");
    this.Text("Cyberbane-Hud-WhatAStrangerClocksFromAcross", "What a stranger clocks from across the street. Arms read loudest.");
    this.Text("Cyberbane-Hud-Arms", "arms");
    // {0} parts
    this.Text("Cyberbane-Hud-Legs", "{0}, legs");
    this.Text("Cyberbane-Hud-Legs-2", "legs");
    // {0} parts
    this.Text("Cyberbane-Hud-Eyes", "{0}, eyes");
    this.Text("Cyberbane-Hud-Eyes-2", "eyes");
    // {0} parts
    this.Text("Cyberbane-Hud-Covered", "Covered: {0}.");
    this.Text("Cyberbane-Hud-NothingYouWearCoversYourChrome", "Nothing you wear covers your chrome.");
    // {0} a number
    this.Text("Cyberbane-Hud-FaceHidden", " Face {0}% hidden.");
    // {0} the gang ("the Mox"), {1} a number
    this.Text("Cyberbane-Hud-PassingFor", " Passing for {0}, {1}%.");
  }

  // ---- Hud (3) -------------------------------------------------------------------------------------------------
  protected func DefineHud3() -> Void {
    this.Text("Cyberbane-Hud-TheyWillRememberSReading", " (They Will Remember's reading.)");
    // {0} why
    this.Text("Cyberbane-Hud-TheyWillRememberSDisguisesCould", " They Will Remember's disguises could not be read ({0}); this is Cyberbane's own.");
    this.Text("Cyberbane-Hud-TheyWillRememberSDisguisesCould-2", " They Will Remember's disguises could not be read; this is Cyberbane's own.");
    this.Text("Cyberbane-Hud-ShowAsCards", "Show as cards");
    // Why nobody is being sent, while Fenix Rebirth has V captured
    this.Text("Cyberbane-Compat-FenixCaptured", "you woke up somebody's prisoner: get yourself out first");
    // The crew page's buttons. The first is for the one picked: called on their own, or sent home on their own.
    // {0} their first name
    this.Text("Cyberbane-Hud-OneNeedYouNow", "{0}, need you. Now.");
    this.Text("Cyberbane-Hud-OneHeadHome", "{0}, head home");
    this.Text("Cyberbane-Hud-CallingOne", "Calling {0}. Click to take it back");
    this.Text("Cyberbane-Hud-SendingOneHome", "Sending {0} home. Click to take it back");
    // {0} their first name, {1} why not
    this.Text("Cyberbane-Hud-CantCallOneNow", "Can't call {0} now: {1}\n");
    // The whole crew, the same as the crew key in Mod Settings
    this.Text("Cyberbane-Hud-CallYourCrew", "Call your crew");
    this.Text("Cyberbane-Hud-SendYourCrewHome", "Send your crew home");
    // The crew's own page: going to war, paying the cut and the kitty, its name and colours, the memorial
    // {0} eddies
    this.Text("Cyberbane-Hud-CutOwedWhere", "Your crew is owed their cut: {0} eddies. Pay it on the Crew view, or in the crew's chat.\n");
    this.Text("Cyberbane-Hud-TheyWaitOnIt", "they're waiting on it");
    // Renaming one of the crew
    this.Text("Cyberbane-Hud-RenameThem", "Name, nickname and look");
    this.Text("Cyberbane-Hud-TheirLook", "How they look when they turn up. If you changed their look out in the world, with Appearance Menu Mod or another mod, keep it and they turn up in it from now on. Or send them off to come back in a new one.");
    this.Text("Cyberbane-Hud-KeepTheLookTheyHaveNow", "Keep the look they have now");
    this.Text("Cyberbane-Hud-ANewLookNextTime", "A new look next time");
    this.Text("Cyberbane-Hud-HelpKeepLook", "They turn up looking the way they do right now.");
    this.Text("Cyberbane-Hud-HelpNewLook", "The next time they turn up it's in a new look, and they keep that one.");
    this.Text("Cyberbane-Hud-HelpLookBack", "Back to their orders. Their look stays as it is.");
    this.Text("Cyberbane-Hud-LookKept", "They'll keep this look.");
    this.Text("Cyberbane-Hud-LookNotHere", "They're not around right now. Call them in first to keep the look they have.");
    this.Text("Cyberbane-Hud-LookUnreadable", "That look can't be kept: it isn't one their body has, or it hasn't settled yet.");
    this.Text("Cyberbane-Hud-LookNewNextTime", "A new look next time they turn up.");
    this.Text("Cyberbane-Hud-TheNameTheyCameWith", "the name they came with");
    this.Text("Cyberbane-Hud-ANameForThem", "A name for them");
    this.Text("Cyberbane-Hud-ANicknameForThem", "No nickname");
    // {0} the nickname the street gives them
    this.Text("Cyberbane-Hud-TypeANickname", "Now the nickname they go by. Leave it empty for none. \"{0}\" is the one the street gives them, once they make Veteran.");
    // {0} the name they came with
    this.Text("Cyberbane-Hud-TypeANameForThem", "Type the name you know them by: their texts, the crew page and the memorial use it. Leave it empty for {0}.");
  }

  // ---- MapPins ---------------------------------------------------------------------------------------------
  protected func DefineMapPins() -> Void {
    // {0} ago
    this.Text("Cyberbane-MapPins-Ago", "{0} ago");
    this.Text("Cyberbane-MapPins-RansomDesc", "What they paid to get their own back is waiting here. Go and collect it.");
    this.Text("Cyberbane-MapPins-OrderDesc", "Your crew's fight. Come and lead it, or they go in without you.");
    this.Text("Cyberbane-MapPins-MoveDesc", "They're coming for your people here. Be here when they do.");
    this.Text("Cyberbane-MapPins-HeldDesc", "One of yours, held by the gang. Go and get them out.");
    this.Text("Cyberbane-MapPins-CounterDesc", "They want these streets back. Be here to hold them.");
    this.Text("Cyberbane-MapPins-CornerDesc", "Keeping an eye on your crew's streets. Get out and walk, and they'll come along with you.");
    this.Text("Cyberbane-MapPins-CornerDescAsk", "Keeping an eye on your crew's streets. Talk to them if you want them along.");
    this.Text("Cyberbane-MapPins-CardDesc", "Left here for you to find. It won't stay long.");
    this.Text("Cyberbane-MapPins-HangoutDesc", "A few of them passing the time on their own streets. Stop for a word, or keep walking.");
    this.Text("Cyberbane-MapPins-BagDropDesc", "Where their bagman is taking the money. Catch him before he gets here.");
    this.Text("Cyberbane-MapPins-ContractDesc", "The target is here, and not alone. The money comes when it's done.");
    this.Text("Cyberbane-MapPins-DebtDesc", "The one who owes is here. Get the money, one way or another.");
    this.Text("Cyberbane-MapPins-RunOffDesc", "They're here, on streets that aren't theirs. Run them off.");
    this.Text("Cyberbane-MapPins-JustNow", "just now");
    this.Text("Cyberbane-MapPins-ARival", "A Rival");
    // {0} the gang ("the Mox"), capital first letter, {1} the district ("Kabuki")
    this.Text("Cyberbane-MapPins-Took", "{0} took {1}");
    // {0} ago
    this.Text("Cyberbane-MapPins-FellHereByYourHand", "Fell here by your hand, {0}.");
    // {0} ago
    this.Text("Cyberbane-MapPins-KilledHereAndNotByYou", "Killed here {0}, and not by you.");
    // {0} ago
    this.Text("Cyberbane-MapPins-YouBrokeItUpHereThey", "You broke it up here, {0}. They have not forgotten.");
    // {0} the gang ("the Mox"), {1} ago
    this.Text("Cyberbane-MapPins-TakenFrom", "Taken from {0}, {1}.");
    // {0} ago
    this.Text("Cyberbane-MapPins-ChangedHands", "Changed hands {0}.");
    // {0} ago, {1} a Rival's name
    this.Text("Cyberbane-MapPins-DiedHereFightingForYouDid", "Died here fighting for you, {0}. {1} did it.");
    // {0} ago
    this.Text("Cyberbane-MapPins-DiedHereFightingForYou", "Died here fighting for you, {0}.");
  }

  // ---- Notify ----------------------------------------------------------------------------------------------
  protected func DefineNotify() -> Void {
    this.Text("Cyberbane-Notify-Infamous", "Infamous");
    this.Text("Cyberbane-Notify-Notorious", "Notorious");
    this.Text("Cyberbane-Notify-KnownMerc", "Known Merc");
    this.Text("Cyberbane-Notify-LocalName", "Local Name");
  }

  // ---- PhoneMessages ---------------------------------------------------------------------------------------
  protected func DefinePhoneMessages() -> Void {
    this.Text("Cyberbane-PhoneMessages-UnknownNumber", "Unknown Number");
    this.Text("Cyberbane-PhoneMessages-Salt", "Salt");
    this.Text("Cyberbane-PhoneMessages-Mira", "Mira");
    this.Text("Cyberbane-PhoneMessages-Glasswork", "Glasswork");
    this.Text("Cyberbane-PhoneMessages-TioBenny", "Tio Benny");
    this.Text("Cyberbane-PhoneMessages-LowTide", "Low Tide");
    this.Text("Cyberbane-PhoneMessages-Radiator", "Radiator");
    this.Text("Cyberbane-PhoneMessages-Dust", "Dust");
    this.Text("Cyberbane-PhoneMessages-SplitLip", "Split Lip");
    // {0} body
    this.Text("Cyberbane-PhoneMessages-Cyberbane", "Cyberbane: {0}");
  }

  // ---- RealPhone -------------------------------------------------------------------------------------------
  protected func DefineRealPhone() -> Void {
    this.Text("Cyberbane-RealPhone-ForgetIt", "Forget it");
    // A broker keeping word for V (Brokers wait to be asked): their first text, V's ask, and nothing yet.
    this.Text("Cyberbane-RealPhone-BrokerHasWord", "Got some word on you. Text me when you want it.");
    this.Text("Cyberbane-RealPhone-AnythingForMe", "Anything for me?");
    this.Text("Cyberbane-RealPhone-BrokerNothing", "Nothing yet. I'll keep my ears open.");
    // {0} the terms, a sentence
    this.Text("Cyberbane-RealPhone-PayEbToCallItOff", "Pay {0} eddies to call it off");
    this.Text("Cyberbane-RealPhone-GiveMeADay", "Give me a day");
    this.Text("Cyberbane-RealPhone-BackOffOrElse", "Back off, or else");
    this.Text("Cyberbane-RealPhone-ComeAndTryIt", "Come and try it");
    this.Text("Cyberbane-RealPhone-NotPaying", "Not paying");
    this.Text("Cyberbane-RealPhone-ComeAndFindMe", "Come and find me");
    this.Text("Cyberbane-RealPhone-NameThePlace", "Name the place");
    this.Text("Cyberbane-RealPhone-YouLlLoseAgain", "You'll lose again");
    this.Text("Cyberbane-RealPhone-TooMuch", "Too much.");
    this.Text("Cyberbane-RealPhone-ForThatComeOn", "For that? Come on.");
    // {0} the terms, a sentence
    this.Text("Cyberbane-RealPhone-FineEbAndThatSThe", "Fine. {0} eddies, and that's the last time we move.");
    // {0} cost
    this.Text("Cyberbane-RealPhone-ThePriceIsEbTakeIt", "The price is {0} eddies. Take it or don't.");
    // {0} cost
    this.Text("Cyberbane-RealPhone-EbCallItOff", "{0} eddies. Call it off.");
    this.Text("Cyberbane-RealPhone-IDonTHaveThatOn", "I don't have that on me.");
    this.Text("Cyberbane-RealPhone-NotPayingSendWhoeverYouWant", "Not paying. Send whoever you want.");
    this.Text("Cyberbane-RealPhone-ThenWeWillBeSeeingYou", "Then we'll be seeing you.");
    this.Text("Cyberbane-RealPhone-ThenGetItTheOfferWon", "Then get it. The offer won't wait forever.");
    // {0} price
    this.Text("Cyberbane-RealPhone-DealEb", "Deal. {0} eddies.");
    this.Text("Cyberbane-RealPhone-ForgetIt-2", "Forget it.");
    this.Text("Cyberbane-RealPhone-SuitYourselfOfferSGone", "Suit yourself. Offer's gone.");
    // {0} lower
    this.Text("Cyberbane-RealPhone-FineEbLastOffer", "Fine. {0} eddies. Last offer.");
    // {0} lower
    this.Text("Cyberbane-RealPhone-EbBecauseILikeYouDon", "{0} eddies, because I like you. Don't tell anyone.");
    this.Text("Cyberbane-RealPhone-PriceIsThePriceTakeIt", "Price is the price. Take it or don't.");
    // {0} price
    this.Text("Cyberbane-RealPhone-EbNotACentLess", "{0} eddies. Not a cent less.");
    this.Text("Cyberbane-RealPhone-GiveMeADayIM", "Give me a day. I'm thinking about it.");
    this.Text("Cyberbane-RealPhone-INeedTimeToGetIt", "I need time to get it together. Hold your people.");
    // {0} you
    this.Text("Cyberbane-RealPhone-AnHourThenWeStopAsking", "An hour, {0}. Then we stop asking.");
    this.Text("Cyberbane-RealPhone-YouVeGotALittleTime", "You've got a little time. Don't waste it.");
    this.Text("Cyberbane-RealPhone-CallThemOffOrIStart", "Call them off, or I start with whoever you send and work my way up.");
    this.Text("Cyberbane-RealPhone-YouVeSeenWhatIDo", "You've seen what I do to your people. Back off.");
    this.Text("Cyberbane-RealPhone-FineWeLlLeaveYouBe", "...Fine. We'll leave you be. This time.");
    this.Text("Cyberbane-RealPhone-WeLlLeaveItForNow", "We'll leave it. For now.");
    // {0} you
    this.Text("Cyberbane-RealPhone-ThreatsFromYouWeReComing", "Threats? From you? We're coming, {0}.");
    this.Text("Cyberbane-RealPhone-WrongAnswer", "Wrong answer.");
    this.Text("Cyberbane-RealPhone-ComeAndTryItBringMore", "Come and try it. Bring more than last time.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-RealPhone-IMInComeAndFind", "I'm in {0}. Come and find me, if you've got the guts.");
    this.Text("Cyberbane-RealPhone-KeepYourPriceYouLlNeed", "Keep your price. You'll need it for funerals.");
    this.Text("Cyberbane-RealPhone-YouLlRegretThat", "You'll regret that.");
    this.Text("Cyberbane-RealPhone-EveryOneOfUsJustRead", "Every one of us just read that. Every one.");
    // {0} the district ("Kabuki")
    this.Text("Cyberbane-RealPhone-IMInStopTextingAnd", "I'm in {0}. Stop texting and come.");
    this.Text("Cyberbane-RealPhone-YouKnowWhereIAmCome", "You know where I am. Come and find me.");
    // {0} the Rival's own catchphrase, a sentence
    this.Text("Cyberbane-RealPhone-OnMyWay", "{0} On my way.");
    this.Text("Cyberbane-RealPhone-YouWantMePickAPlace", "You want me? Pick a place.");
    this.Text("Cyberbane-RealPhone-NotAroundHereILlFind", "Not around here. I'll find you myself.");
    // {0} how many times ("once", "3 times")
    this.Text("Cyberbane-RealPhone-YouVeRunFromMeYou", "You've run from me {0}. You'll run again.");
    this.Text("Cyberbane-RealPhone-ILetYouLiveOnceI", "I let you live once. I won't make that mistake twice.");
    this.Text("Cyberbane-RealPhone-YouLlLoseSameAsEverybody", "You'll lose. Same as everybody else.");
    this.Text("Cyberbane-RealPhone-KeepTalkingItMakesThisEasier", "Keep talking. It makes this easier.");
    this.Text("Cyberbane-RealPhone-YouLlBeSayingThatWith", "You'll be saying that with a mouthful of blood.");
    this.Text("Cyberbane-RealPhone-WeLlSee", "...We'll see.");
    this.Text("Cyberbane-RealPhone-BigTalkWeLlSeeWho", "Big talk. We'll see who's right.");
  }

  // ---- RivalPin --------------------------------------------------------------------------------------------
  protected func DefineRivalPin() -> Void {
    this.Text("Cyberbane-RivalPin-GangBusinessItStartsAroundThe", "Gang business. It starts around the time on the pin. Crash it, or leave them to it.");
    this.Text("Cyberbane-RivalPin-HuntingYou", "Hunting you.");
    this.Text("Cyberbane-RivalPin-CyberbaneRivalLastSeenHere", "Your Rival. Seen here lately.");
  }

  // ---- ScannerName -----------------------------------------------------------------------------------------
  protected func DefineScannerName() -> Void {
    this.Text("Cyberbane-ScannerName-HANDSUP", "HANDS UP");
    this.Text("Cyberbane-ScannerName-CREWSERGEANT", "CREW SERGEANT");
    // {0} the gang ("the Mox"), in capitals
    this.Text("Cyberbane-ScannerName-LOOKOUT", "LOOKOUT: {0}");
    // {0} the gang's short name, in capitals, {1} place
    this.Text("Cyberbane-ScannerName-APEXSQUAD", "APEX SQUAD: {0}{1}");
    // {0} the gang ("the Mox"), in capitals
    this.Text("Cyberbane-ScannerName-SCOUT", "SCOUT: {0}");
  }

  // ---- Tracking -------------------------------------------------------------------------------------------- Gang
  // homes (Spawn/GangHomes.reds). The places' own names come from the game, already in your language.
  protected func DefineGangHomes() -> Void {
    this.Text("Cyberbane-Settings-GangHomes", "Gang homes");
    this.Text("Cyberbane-Settings-GangHomes-Desc", "Some gangs have a place of their own: the Mox at Lizzie's Bar, Maelstrom at Totentanz, the Valentinos at El Coyote Cojo, the Tyger Claws at Wakako's pachinko parlor, the Voodoo Boys at their chapel in Pacifica and the Animals at the Grand Imperial Mall. The first time you are there, it goes on your map (hidden while that gang is hostile to you), and when you come by and none of them are about, a few of them are there to talk to, once a day. Anybody of theirs will tell you where it is.");
    // A note when V first stands at one. {0} is the place (the game's name for it), {1} the gang ("the Mox").
    this.Text("Cyberbane-GangHomes-Learned", "{0} is where {1} hang out. It's on your map now.");
    this.Text("Cyberbane-GangHomes-AskWhereDoYourPeople", "[Ask] Where do your people hang out?");
    this.Text("Cyberbane-GangHomes-NowhereYouDBeWelcome", "Nowhere you'd be welcome.");
    this.Text("Cyberbane-GangHomes-NotTellingYou", "Like I'd tell you.");
    // {0} is the place, {1} the district it is in, both the game's names.
    this.Text("Cyberbane-GangHomes-FriendlyAnswer", "{0}, in {1}. Come by, ask for anybody.");
    this.Text("Cyberbane-GangHomes-PlainAnswer", "{0}, in {1}. Mind your manners when you get there.");
    // Added after either answer when V has not been there yet; starts with a space.
    this.Text("Cyberbane-GangHomes-GoAndSee", " Go and see for yourself.");
    // The map pin: {0} is the gang's name ("Mox"), {1} the place.
    this.Text("Cyberbane-GangHomes-PinTitle", "{0}: {1}");
    // {0} is the gang ("the Mox").
    // A gang event V watched for, whose people never came: {0} is the gang ("The Mox").
    // A note when V reaches an event's place before its time. {0} is the time it starts ("04:45").
    this.Text("Cyberbane-StreetEvents-YouAreEarly", "you're early: they're due here at {0}. Keep out of sight and they'll walk in.");
    this.Text("Cyberbane-StreetEvents-SpottedYouWatching", "{0} spotted somebody watching and took it somewhere else.");
    this.Text("Cyberbane-GangHomes-PinDesc", "Where {0} hang out. Come by and some of them will be around.");
  }

  // The crew at home (Reactions/CrewHome.reds).
  protected func DefineCrewHome() -> Void {
    this.Text("Cyberbane-Settings-CrewGuards", "Guards at home");
    this.Text("Cyberbane-Settings-CrewGuards-Desc", "How many of your crew can take Watch the house on their Work row. While you are on home ground, they stand at the building's door and its car park (learned from where you come and go), out of your way, ready to talk and to fight anybody of Cyberbane's who starts something there. They leave once you do. 0 switches it off.");
    // The Work row, lower case like the others.
    this.Text("Cyberbane-CrewHome-WatchingTheHouse", "watching the house");
    this.Text("Cyberbane-CrewHome-IllKeepAnEyeOnTheHouse", "I'll keep an eye on the house. Door and car park.");
    this.Text("Cyberbane-CrewHome-TroubleAtTheHouse", "Trouble at the house. We've got it.");
    this.Text("Cyberbane-CrewHome-TheyGotMeAtTheDoor", "They got me at the door. I'll live. Give me a few hours.");
    // {0} is the weapon.
    this.Text("Cyberbane-CrewHome-FromTheLocker", "The {0} in your stash. I'll know where it is when I need it.");
    this.Text("Cyberbane-CrewHome-SomebodyClearedMyGun", "Somebody cleared my gun out of the locker, boss.");
    this.Text("Cyberbane-CrewHome-AskHowAreYouHoldingUp", "[Ask] Hangin' in there?");
    // {0} is their old gang ("the Mox").
    this.Text("Cyberbane-CrewHome-AskTellMeAbout", "[Ask] Tell me about {0}.");
    this.Text("Cyberbane-CrewHome-AskHeardAnything", "[Ask] What's new in the neighborhood?");
    this.Text("Cyberbane-CrewHome-DismissBackToIt", "[Dismiss] We'll talk later.");
    this.Text("Cyberbane-CrewHome-HoldingBest", "Never better. Wherever you're going, I'm going. Even if it's straight through Arasaka's front door.");
    this.Text("Cyberbane-CrewHome-HoldingGood", "Good. Work's steady, the crew's solid, and nobody's shot at me since Tuesday.");
    this.Text("Cyberbane-CrewHome-HoldingFine", "Doing the job. Ask me again after the next one goes sideways.");
    this.Text("Cyberbane-CrewHome-HoldingBad", "Honestly? I've been thinking about walking. This city's got easier ways to die.");
    // Added after their answer; starts with a space. {0} is what last cost their loyalty ("the cut you owe them").
    this.Text("Cyberbane-CrewHome-WhatEatsAtMe", " [On their mind: {0}.]");
    // Added after their answer when the crew's cut is owed; starts with a space.
    this.Text("Cyberbane-CrewHome-AndTheCut", " And the cut's late, boss.");
    // Their old gang from the inside, one line at a time.
    this.Text("Cyberbane-CrewHome-LoreMox0", "The Mox started at Lizzie's, after one of their own was murdered and nobody did a thing about it.");
    this.Text("Cyberbane-CrewHome-LoreMox1", "We look after the dolls and the joytoys, the people nobody else looks out for. Hurt one of them and the whole bar knows by morning.");
    this.Text("Cyberbane-CrewHome-LoreMox2", "Susie Q runs Lizzie's. She's fair, right up until you cross her.");
    this.Text("Cyberbane-CrewHome-LoreMaelstrom0", "Maelstrom thinks flesh is a phase you grow out of. More chrome, louder voice.");
    this.Text("Cyberbane-CrewHome-LoreMaelstrom1", "Totentanz is where they drink. Northside is where they work: the old All Foods plant, anything with metal worth taking.");
    this.Text("Cyberbane-CrewHome-LoreMaelstrom2", "Nobody runs Maelstrom for long. There's always somebody with more chrome and fewer friends.");
    this.Text("Cyberbane-CrewHome-LoreValentinos0", "Valentinos are family first. Heywood born, Heywood buried.");
    this.Text("Cyberbane-CrewHome-LoreValentinos1", "Gold, saints and honor. Disrespect somebody's mother and you'd better be fast.");
    this.Text("Cyberbane-CrewHome-LoreValentinos2", "Even the Valentinos keep it quiet at El Coyote Cojo. That's Mama Welles' place.");
    this.Text("Cyberbane-CrewHome-LoreTygerClaws0", "The Claws run Japantown: the clubs, the dolls, the pachinko and the protection on all of it.");
    this.Text("Cyberbane-CrewHome-LoreTygerClaws1", "Bikes and blades. A Claw would rather cut you than shoot you.");
    this.Text("Cyberbane-CrewHome-LoreTygerClaws2", "Some of the money goes up the hill, to people in suits. Nobody says whose.");
    this.Text("Cyberbane-CrewHome-LoreSixthStreet0", "6th Street started as vets keeping Santo Domingo safe after the war. Then they started charging for it.");
    this.Text("Cyberbane-CrewHome-LoreSixthStreet1", "Flags, guns and rules. Everybody drills, everybody pays in.");
    this.Text("Cyberbane-CrewHome-LoreSixthStreet2", "They hate the Valentinos almost as much as they hate corpos.");
    this.Text("Cyberbane-CrewHome-LoreAnimals0", "The Animals don't trust chrome. Muscle, and whatever the doc pumps in to grow more of it.");
    this.Text("Cyberbane-CrewHome-LoreAnimals1", "You fight your way in and you fight your way up. Nothing else counts.");
    this.Text("Cyberbane-CrewHome-LoreAnimals2", "They hire out as muscle: bouncers, guards, anybody who pays.");
    this.Text("Cyberbane-CrewHome-LoreVoodooBoys0", "The Voodoo Boys are netrunners first. Pacifica is theirs because everybody else gave up on it.");
    this.Text("Cyberbane-CrewHome-LoreVoodooBoys1", "They're after something on the far side of the Blackwall. Most of them never say what out loud.");
    this.Text("Cyberbane-CrewHome-LoreVoodooBoys2", "Outsiders get nothing from them. You'd have to be family from the islands to be trusted.");
    this.Text("Cyberbane-CrewHome-LoreScavengers0", "Scavs take people apart for whatever sells: chrome, organs, anything.");
    this.Text("Cyberbane-CrewHome-LoreScavengers1", "Nobody's loyal in the Scavs. You're one bad week from being parts yourself.");
    this.Text("Cyberbane-CrewHome-LoreScavengers2", "They never stay anywhere long. Leave a place hot, find another.");
    this.Text("Cyberbane-CrewHome-LoreBarghest0", "Barghest is Kurt Hansen's army, and Dogtown is his country.");
    this.Text("Cyberbane-CrewHome-LoreBarghest1", "Checkpoints, discipline, and a toll on everything that moves.");
    this.Text("Cyberbane-CrewHome-LoreBarghest2", "Hansen deals with anybody who's buying: guns, chrome, information.");
    this.Text("Cyberbane-CrewHome-LoreScrappers0", "Scrappers live off what the war left lying in Dogtown. If it's still in one piece, somebody's selling it.");
    this.Text("Cyberbane-CrewHome-LoreScrappers1", "No flags, no boss worth the name. Just crews who got there first.");
    this.Text("Cyberbane-CrewHome-LoreScrappers2", "They stay out of Barghest's way, mostly. The ones who don't, don't last.");
    this.Text("Cyberbane-CrewHome-LoreAldecaldos0", "The Aldecaldos are family. You're in for life, and so are your kids.");
    this.Text("Cyberbane-CrewHome-LoreAldecaldos1", "Home is the convoy, and whoever's sitting next to you at the fire.");
    this.Text("Cyberbane-CrewHome-LoreAldecaldos2", "They don't love the city. They come in when there's work, and they leave.");
    this.Text("Cyberbane-CrewHome-LoreWraiths0", "The Wraiths are raffen shiv: nomads who threw out every rule the clans live by.");
    this.Text("Cyberbane-CrewHome-LoreWraiths1", "They raid the roads in the Badlands and sell whatever they catch.");
    this.Text("Cyberbane-CrewHome-LoreWraiths2", "Nobody trusts a Wraith. Not even another Wraith.");
    this.Text("Cyberbane-CrewHome-LoreNone", "Never ran with anybody. Never wanted to.");
    // Added after the lore by how they came to V; each starts with a space.
    this.Text("Cyberbane-CrewHome-TailOwed", " Anyway. You let me walk away. I don't forget that.");
    this.Text("Cyberbane-CrewHome-TailFrightened", " Don't tell them I said any of this.");
    this.Text("Cyberbane-CrewHome-TailPaid", " That's what you're paying me for, right?");
    this.Text("Cyberbane-CrewHome-TailLent", " They lent me to you. Don't make them sorry.");
    // {0} is the Rival, {1} the story of their weak spot (a sentence), {2} what finishes them ("a blade").
    this.Text("Cyberbane-CrewHome-HeardFlaw", "{0}? I know them from the old days. {1} Bring {2}.");
    // {0} is the Rival.
    this.Text("Cyberbane-CrewHome-HeardNothingOn", "{0}'s still out there. No weak spot I ever saw.");
    this.Text("Cyberbane-CrewHome-HeardNothing", "Nothing worth your time, boss. Streets are quiet. Too quiet, if you ask me.");
    // Giving one of the crew a weapon of yours. {0} is the weapon.
    this.Text("Cyberbane-CrewKit-SeriousPiece", "{0}. That's a serious piece. I'll bring it back in one piece.");
    this.Text("Cyberbane-CrewKit-PutItToWork", "{0}. I'll put it to work.");
    this.Text("Cyberbane-CrewHome-OpenCold1", "What.");
    this.Text("Cyberbane-CrewHome-OpenCold2", "Make it quick.");
    this.Text("Cyberbane-CrewHome-OpenCold3", "Oh. It's you. What do you want now?");
    this.Text("Cyberbane-CrewHome-OpenHurt1", "Still putting myself back together. What do you need?");
    this.Text("Cyberbane-CrewHome-OpenHurt2", "Don't make me laugh, it hurts. What's up?");
    this.Text("Cyberbane-CrewHome-OpenCut", "Boss. If this is about the cut, I know. It's late.");
    this.Text("Cyberbane-CrewHome-OpenWarm1", "Hey, you. Was hoping you'd come by.");
    this.Text("Cyberbane-CrewHome-OpenWarm2", "There you are. Pull up a chair.");
    this.Text("Cyberbane-CrewHome-OpenWarm3", "Good to see your face. What's on your mind?");
    this.Text("Cyberbane-CrewHome-OpenHome1", "Welcome back. Need something?");
    this.Text("Cyberbane-CrewHome-OpenHome2", "Home sweet home, huh? What's up, boss?");
    this.Text("Cyberbane-CrewHome-OpenOut1", "Eyes open, boss. What do you need?");
    this.Text("Cyberbane-CrewHome-OpenOut2", "Talk fast. Never know who's watching out here.");
    this.Text("Cyberbane-CrewHome-OpenHothead0", "Tell me we're hitting somebody.");
    this.Text("Cyberbane-CrewHome-OpenHothead1", "Boss. I'm bored out of my skull. Give me something.");
    this.Text("Cyberbane-CrewHome-OpenCareful0", "Yeah? I'm listening.");
    this.Text("Cyberbane-CrewHome-OpenCareful1", "Something wrong? You've got that look.");
    this.Text("Cyberbane-CrewHome-OpenOldGang0", "Hey, family. What's up?");
    this.Text("Cyberbane-CrewHome-OpenOldGang1", "Boss. Good. I wanted to talk to you anyway.");
    this.Text("Cyberbane-CrewHome-OpenMoney0", "If it pays, I'm in. If it doesn't, still listening.");
    this.Text("Cyberbane-CrewHome-OpenMoney1", "Boss. Time's money. What've you got?");
  }

  // Crew jobs, the kitty, challenges and goods (Reactions/CrewJobs.reds). ---- Rival nicknames, the part in quotes
  // (Data/Names.reds) -------------------------------------------- The key is the English with only its letters and
  // digits.
  protected func DefineEpithets() -> Void {
    // Got away from V
    this.Text("Cyberbane-Epithet-WhoRan", "Who Ran");
    this.Text("Cyberbane-Epithet-theSurvivor", "the Survivor");
    this.Text("Cyberbane-Epithet-LastOneStanding", "Last One Standing");
    this.Text("Cyberbane-Epithet-StillBreathing", "Still Breathing");
    this.Text("Cyberbane-Epithet-Lucky", "Lucky");
    this.Text("Cyberbane-Epithet-Cockroach", "Cockroach");
    this.Text("Cyberbane-Epithet-NineLives", "Nine Lives");
    this.Text("Cyberbane-Epithet-theGetaway", "the Getaway");
    this.Text("Cyberbane-Epithet-NotToday", "Not Today");
    this.Text("Cyberbane-Epithet-LongShot", "Long Shot");
    this.Text("Cyberbane-Epithet-WalkedAway", "Walked Away");
    this.Text("Cyberbane-Epithet-PatchedUp", "Patched Up");
    this.Text("Cyberbane-Epithet-BadPenny", "Bad Penny");
    this.Text("Cyberbane-Epithet-Slippery", "Slippery");
    this.Text("Cyberbane-Epithet-GhostStep", "Ghost Step");
    this.Text("Cyberbane-Epithet-CloseCall", "Close Call");
    this.Text("Cyberbane-Epithet-HalfDead", "Half-Dead");
    this.Text("Cyberbane-Epithet-Stitches", "Stitches");
    this.Text("Cyberbane-Epithet-SecondWind", "Second Wind");
    this.Text("Cyberbane-Epithet-Rabbit", "Rabbit");
    this.Text("Cyberbane-Epithet-BackDoor", "Back Door");
    this.Text("Cyberbane-Epithet-FireEscape", "Fire Escape");
    this.Text("Cyberbane-Epithet-ScarTissue", "Scar Tissue");
    this.Text("Cyberbane-Epithet-EscapeArtist", "Escape Artist");
    this.Text("Cyberbane-Epithet-NearMiss", "Near Miss");
    this.Text("Cyberbane-Epithet-Quickstep", "Quickstep");
    this.Text("Cyberbane-Epithet-SewerRat", "Sewer Rat");
    this.Text("Cyberbane-Epithet-Runaway", "Runaway");
    this.Text("Cyberbane-Epithet-SixthLife", "Sixth Life");
    this.Text("Cyberbane-Epithet-Dodger", "Dodger");
    this.Text("Cyberbane-Epithet-BloodTrail", "Blood Trail");
    this.Text("Cyberbane-Epithet-HardCase", "Hard Case");
    this.Text("Cyberbane-Epithet-Leftover", "Leftover");
    this.Text("Cyberbane-Epithet-Tourniquet", "Tourniquet");
    this.Text("Cyberbane-Epithet-GoneGhost", "Gone Ghost");
    // Spared by V
    this.Text("Cyberbane-Epithet-theHumbled", "the Humbled");
    this.Text("Cyberbane-Epithet-SecondChance", "Second Chance");
    this.Text("Cyberbane-Epithet-IronJaw", "Iron Jaw");
    this.Text("Cyberbane-Epithet-OwesYou", "Owes You");
    this.Text("Cyberbane-Epithet-LetGo", "Let Go");
    this.Text("Cyberbane-Epithet-BorrowedTime", "Borrowed Time");
    this.Text("Cyberbane-Epithet-theMercyCase", "the Mercy Case");
    this.Text("Cyberbane-Epithet-Kneeler", "Kneeler");
    this.Text("Cyberbane-Epithet-OnNotice", "On Notice");
    this.Text("Cyberbane-Epithet-Grudge", "Grudge");
    this.Text("Cyberbane-Epithet-TurnedLoose", "Turned Loose");
    this.Text("Cyberbane-Epithet-Pardoned", "Pardoned");
    this.Text("Cyberbane-Epithet-theForgiven", "the Forgiven");
    this.Text("Cyberbane-Epithet-BentKnee", "Bent Knee");
    this.Text("Cyberbane-Epithet-SoreLoser", "Sore Loser");
    this.Text("Cyberbane-Epithet-BruisedPride", "Bruised Pride");
    this.Text("Cyberbane-Epithet-PaperTiger", "Paper Tiger");
    this.Text("Cyberbane-Epithet-LostFace", "Lost Face");
    this.Text("Cyberbane-Epithet-StoodDown", "Stood Down");
    this.Text("Cyberbane-Epithet-GracePeriod", "Grace Period");
    this.Text("Cyberbane-Epithet-CleanSlate", "Clean Slate");
    this.Text("Cyberbane-Epithet-theReprieve", "the Reprieve");
    this.Text("Cyberbane-Epithet-CharityCase", "Charity Case");
    this.Text("Cyberbane-Epithet-SpitBlood", "Spit Blood");
    this.Text("Cyberbane-Epithet-GlassJaw", "Glass Jaw");
    this.Text("Cyberbane-Epithet-GroundFloor", "Ground Floor");
    this.Text("Cyberbane-Epithet-SmallMercy", "Small Mercy");
    this.Text("Cyberbane-Epithet-Paroled", "Paroled");
    this.Text("Cyberbane-Epithet-BadMemory", "Bad Memory");
    this.Text("Cyberbane-Epithet-Unfinished", "Unfinished");
    this.Text("Cyberbane-Epithet-ProudAgain", "Proud Again");
    this.Text("Cyberbane-Epithet-Sleepless", "Sleepless");
    this.Text("Cyberbane-Epithet-ShoulderChip", "Shoulder Chip");
    // Killed V
    this.Text("Cyberbane-Epithet-VKiller", "V-Killer");
    this.Text("Cyberbane-Epithet-theUndertaker", "the Undertaker");
    this.Text("Cyberbane-Epithet-Flatline", "Flatline");
    this.Text("Cyberbane-Epithet-Gravedigger", "Gravedigger");
    this.Text("Cyberbane-Epithet-LastFace", "Last Face");
    this.Text("Cyberbane-Epithet-ZeroCount", "Zero Count");
    this.Text("Cyberbane-Epithet-ToeTag", "Toe Tag");
    this.Text("Cyberbane-Epithet-theCloser", "the Closer");
    this.Text("Cyberbane-Epithet-LightsOut", "Lights Out");
    this.Text("Cyberbane-Epithet-BodyBag", "Body Bag");
    this.Text("Cyberbane-Epithet-FinalWord", "Final Word");
    this.Text("Cyberbane-Epithet-Executioner", "Executioner");
    this.Text("Cyberbane-Epithet-theReaper", "the Reaper");
    this.Text("Cyberbane-Epithet-CoffinNail", "Coffin Nail");
    this.Text("Cyberbane-Epithet-MorgueTicket", "Morgue Ticket");
    this.Text("Cyberbane-Epithet-DeadAir", "Dead Air");
    this.Text("Cyberbane-Epithet-Endgame", "Endgame");
    this.Text("Cyberbane-Epithet-theMortician", "the Mortician");
    this.Text("Cyberbane-Epithet-SixFeet", "Six Feet");
    this.Text("Cyberbane-Epithet-ColdHands", "Cold Hands");
    this.Text("Cyberbane-Epithet-Headstone", "Headstone");
    this.Text("Cyberbane-Epithet-Tombstone", "Tombstone");
    this.Text("Cyberbane-Epithet-BlackBag", "Black Bag");
    this.Text("Cyberbane-Epithet-LastRites", "Last Rites");
    this.Text("Cyberbane-Epithet-WakeCall", "Wake Call");
    this.Text("Cyberbane-Epithet-Ashes", "Ashes");
    this.Text("Cyberbane-Epithet-BoneSaw", "Bone Saw");
    this.Text("Cyberbane-Epithet-Grim", "Grim");
    this.Text("Cyberbane-Epithet-Hearse", "Hearse");
    this.Text("Cyberbane-Epithet-Requiem", "Requiem");
    this.Text("Cyberbane-Epithet-Coroner", "Coroner");
    this.Text("Cyberbane-Epithet-Eulogy", "Eulogy");
    this.Text("Cyberbane-Epithet-KillCount", "Kill Count");
    // Avenging somebody V killed
    this.Text("Cyberbane-Epithet-Bloodsworn", "Bloodsworn");
    this.Text("Cyberbane-Epithet-theAvenger", "the Avenger");
    this.Text("Cyberbane-Epithet-BloodDebt", "Blood Debt");
    this.Text("Cyberbane-Epithet-theReckoning", "the Reckoning");
    this.Text("Cyberbane-Epithet-Payback", "Payback");
    this.Text("Cyberbane-Epithet-Oathbound", "Oathbound");
    this.Text("Cyberbane-Epithet-Widowmaker", "Widowmaker");
    this.Text("Cyberbane-Epithet-EyeforanEye", "Eye for an Eye");
    this.Text("Cyberbane-Epithet-BlackArmband", "Black Armband");
    this.Text("Cyberbane-Epithet-SettlingUp", "Settling Up");
    this.Text("Cyberbane-Epithet-NextofKin", "Next of Kin");
    this.Text("Cyberbane-Epithet-Vendetta", "Vendetta");
    this.Text("Cyberbane-Epithet-Unforgiven", "Unforgiven");
    this.Text("Cyberbane-Epithet-BloodPrice", "Blood Price");
    this.Text("Cyberbane-Epithet-ScarredOath", "Scarred Oath");
    this.Text("Cyberbane-Epithet-HoldFast", "Hold Fast");
    this.Text("Cyberbane-Epithet-Ember", "Ember");
    this.Text("Cyberbane-Epithet-theMourner", "the Mourner");
    this.Text("Cyberbane-Epithet-Grudgebound", "Grudgebound");
    this.Text("Cyberbane-Epithet-DebtCollector", "Debt Collector");
    this.Text("Cyberbane-Epithet-RedLedger", "Red Ledger");
    this.Text("Cyberbane-Epithet-GraveOath", "Grave Oath");
    this.Text("Cyberbane-Epithet-BurningBridge", "Burning Bridge");
    this.Text("Cyberbane-Epithet-LastWish", "Last Wish");
    this.Text("Cyberbane-Epithet-Ironclad", "Ironclad");
    this.Text("Cyberbane-Epithet-TearsDry", "Tears Dry");
    this.Text("Cyberbane-Epithet-HellBent", "Hell Bent");
    this.Text("Cyberbane-Epithet-NoMercy", "No Mercy");
    this.Text("Cyberbane-Epithet-Wildfire", "Wildfire");
    this.Text("Cyberbane-Epithet-Tenfold", "Tenfold");
    this.Text("Cyberbane-Epithet-BackPay", "Back Pay");
    this.Text("Cyberbane-Epithet-ColdComfort", "Cold Comfort");
    this.Text("Cyberbane-Epithet-Heartbreak", "Heartbreak");
    this.Text("Cyberbane-Epithet-Sworn", "Sworn");
    this.Text("Cyberbane-Epithet-SaltWound", "Salt Wound");
    // Hunting V for money
    this.Text("Cyberbane-Epithet-theHound", "the Hound");
    this.Text("Cyberbane-Epithet-Bounty", "Bounty");
    this.Text("Cyberbane-Epithet-Tracker", "Tracker");
    this.Text("Cyberbane-Epithet-Bloodhound", "Bloodhound");
    this.Text("Cyberbane-Epithet-LongArm", "Long Arm");
    this.Text("Cyberbane-Epithet-theCollector", "the Collector");
    this.Text("Cyberbane-Epithet-Contract", "Contract");
    this.Text("Cyberbane-Epithet-Headhunter", "Headhunter");
    this.Text("Cyberbane-Epithet-Pointman", "Pointman");
    this.Text("Cyberbane-Epithet-Sniffer", "Sniffer");
    this.Text("Cyberbane-Epithet-Repo", "Repo");
    this.Text("Cyberbane-Epithet-Trigger", "Trigger");
    this.Text("Cyberbane-Epithet-Scope", "Scope");
    this.Text("Cyberbane-Epithet-BirdDog", "Bird Dog");
    this.Text("Cyberbane-Epithet-NightOwl", "Night Owl");
    this.Text("Cyberbane-Epithet-theFerret", "the Ferret");
    this.Text("Cyberbane-Epithet-Lockjaw", "Lockjaw");
    this.Text("Cyberbane-Epithet-Leash", "Leash");
    this.Text("Cyberbane-Epithet-Snare", "Snare");
    this.Text("Cyberbane-Epithet-SteelTrap", "Steel Trap");
    this.Text("Cyberbane-Epithet-Fetch", "Fetch");
    this.Text("Cyberbane-Epithet-Tailgate", "Tailgate");
    this.Text("Cyberbane-Epithet-Shadow", "Shadow");
    this.Text("Cyberbane-Epithet-Crosshair", "Crosshair");
    this.Text("Cyberbane-Epithet-Spotter", "Spotter");
    this.Text("Cyberbane-Epithet-Packwolf", "Packwolf");
    this.Text("Cyberbane-Epithet-BountyBoard", "Bounty Board");
    this.Text("Cyberbane-Epithet-Tagger", "Tagger");
    this.Text("Cyberbane-Epithet-Gunsight", "Gunsight");
    this.Text("Cyberbane-Epithet-Homing", "Homing");
    this.Text("Cyberbane-Epithet-SureShot", "Sure Shot");
    this.Text("Cyberbane-Epithet-Posse", "Posse");
    this.Text("Cyberbane-Epithet-Manhunter", "Manhunter");
    // Once of V's crew, turned
    this.Text("Cyberbane-Epithet-Turncoat", "Turncoat");
    this.Text("Cyberbane-Epithet-TwoFaces", "Two Faces");
    this.Text("Cyberbane-Epithet-theSnake", "the Snake");
    this.Text("Cyberbane-Epithet-Backstab", "Backstab");
    this.Text("Cyberbane-Epithet-Sellout", "Sellout");
    this.Text("Cyberbane-Epithet-theViper", "the Viper");
    this.Text("Cyberbane-Epithet-DoubleCross", "Double-Cross");
    this.Text("Cyberbane-Epithet-ForkedTongue", "Forked Tongue");
    this.Text("Cyberbane-Epithet-Smiles", "Smiles");
    this.Text("Cyberbane-Epithet-OldFriend", "Old Friend");
    this.Text("Cyberbane-Epithet-Tripwire", "Tripwire");
    this.Text("Cyberbane-Epithet-Payday", "Payday");
    this.Text("Cyberbane-Epithet-Cutthroat", "Cutthroat");
    this.Text("Cyberbane-Epithet-Brother", "Brother");
    this.Text("Cyberbane-Epithet-SilverTongue", "Silver Tongue");
    this.Text("Cyberbane-Epithet-LastJob", "Last Job");
    this.Text("Cyberbane-Epithet-theRat", "the Rat");
    this.Text("Cyberbane-Epithet-InsideMan", "Inside Man");
    this.Text("Cyberbane-Epithet-Handshake", "Handshake");
    this.Text("Cyberbane-Epithet-OpenDoor", "Open Door");
    // Climbed the ladder
    this.Text("Cyberbane-Epithet-TwiceBurned", "Twice-Burned");
    this.Text("Cyberbane-Epithet-theUnbroken", "the Unbroken");
    this.Text("Cyberbane-Epithet-Scarface", "Scarface");
    // After a cyberpsychotic break
    this.Text("Cyberbane-Epithet-Overclocked", "Overclocked");
    this.Text("Cyberbane-Epithet-Static", "Static");
    this.Text("Cyberbane-Epithet-theGlitch", "the Glitch");
    this.Text("Cyberbane-Epithet-Redline", "Redline");
    this.Text("Cyberbane-Epithet-Feedback", "Feedback");
    this.Text("Cyberbane-Epithet-ShortCircuit", "Short Circuit");
    this.Text("Cyberbane-Epithet-Burnout", "Burnout");
    this.Text("Cyberbane-Epithet-ChromeFever", "Chrome Fever");
    this.Text("Cyberbane-Epithet-WiredWrong", "Wired Wrong");
    this.Text("Cyberbane-Epithet-DeadSignal", "Dead Signal");
    this.Text("Cyberbane-Epithet-Meltdown", "Meltdown");
    this.Text("Cyberbane-Epithet-Hardwired", "Hardwired");
    this.Text("Cyberbane-Epithet-Overload", "Overload");
    this.Text("Cyberbane-Epithet-theMalfunction", "the Malfunction");
    this.Text("Cyberbane-Epithet-WhiteNoise", "White Noise");
    this.Text("Cyberbane-Epithet-Fried", "Fried");
    this.Text("Cyberbane-Epithet-SystemError", "System Error");
    this.Text("Cyberbane-Epithet-Hollow", "Hollow");
  }

  // ---- Rival names (Data/Names.reds), and the names of crews, bosses and heavies drawn from the same lists -----------
  // The key is Cyberbane-Name- and the name's letters and digits. Translate only what your language needs: a name shown
  // with its key left out stays as it is. Like a nickname, a translated name changes only what the player reads, never
  // who a Rival is. tools/check_loc.py checks every name in the lists has its line here.
  protected func DefineNames() -> Void {
    this.Text("Cyberbane-Name-Marcus", "Marcus");
    this.Text("Cyberbane-Name-Dana", "Dana");
    this.Text("Cyberbane-Name-Elliot", "Elliot");
    this.Text("Cyberbane-Name-Rosa", "Rosa");
    this.Text("Cyberbane-Name-Tyler", "Tyler");
    this.Text("Cyberbane-Name-Hal", "Hal");
    this.Text("Cyberbane-Name-June", "June");
    this.Text("Cyberbane-Name-Ivan", "Ivan");
    this.Text("Cyberbane-Name-Priya", "Priya");
    this.Text("Cyberbane-Name-Owen", "Owen");
    this.Text("Cyberbane-Name-Terrence", "Terrence");
    this.Text("Cyberbane-Name-Gwen", "Gwen");
    this.Text("Cyberbane-Name-Sam", "Sam");
    this.Text("Cyberbane-Name-Lourdes", "Lourdes");
    this.Text("Cyberbane-Name-Nate", "Nate");
    this.Text("Cyberbane-Name-Bea", "Bea");
    this.Text("Cyberbane-Name-Curtis", "Curtis");
    this.Text("Cyberbane-Name-Reyes", "Reyes");
    this.Text("Cyberbane-Name-Okafor", "Okafor");
    this.Text("Cyberbane-Name-Vasquez", "Vasquez");
    this.Text("Cyberbane-Name-Delgado", "Delgado");
    this.Text("Cyberbane-Name-Brennan", "Brennan");
    this.Text("Cyberbane-Name-Park", "Park");
    this.Text("Cyberbane-Name-Whitfield", "Whitfield");
    this.Text("Cyberbane-Name-Nguyen", "Nguyen");
    this.Text("Cyberbane-Name-Castellano", "Castellano");
    this.Text("Cyberbane-Name-Abara", "Abara");
    this.Text("Cyberbane-Name-Doyle", "Doyle");
    this.Text("Cyberbane-Name-Mwangi", "Mwangi");
    this.Text("Cyberbane-Name-Sorensen", "Sorensen");
    this.Text("Cyberbane-Name-Hiroshi", "Hiroshi");
    this.Text("Cyberbane-Name-Yuki", "Yuki");
    this.Text("Cyberbane-Name-Kenzo", "Kenzo");
    this.Text("Cyberbane-Name-Mariko", "Mariko");
    this.Text("Cyberbane-Name-Takeda", "Takeda");
    this.Text("Cyberbane-Name-Noboru", "Noboru");
    this.Text("Cyberbane-Name-Sayuri", "Sayuri");
    this.Text("Cyberbane-Name-Masato", "Masato");
    this.Text("Cyberbane-Name-Ayane", "Ayane");
    this.Text("Cyberbane-Name-Shinji", "Shinji");
    this.Text("Cyberbane-Name-Kiyomi", "Kiyomi");
    this.Text("Cyberbane-Name-Isao", "Isao");
    this.Text("Cyberbane-Name-Reiko", "Reiko");
    this.Text("Cyberbane-Name-Tetsuo", "Tetsuo");
    this.Text("Cyberbane-Name-Natsuko", "Natsuko");
    this.Text("Cyberbane-Name-Yoshiro", "Yoshiro");
    this.Text("Cyberbane-Name-Hanae", "Hanae");
    this.Text("Cyberbane-Name-Oshima", "Oshima");
    this.Text("Cyberbane-Name-Nakai", "Nakai");
    this.Text("Cyberbane-Name-Fujimoto", "Fujimoto");
    this.Text("Cyberbane-Name-Arakawa", "Arakawa");
    this.Text("Cyberbane-Name-Kobayashi", "Kobayashi");
    this.Text("Cyberbane-Name-Tachibana", "Tachibana");
    this.Text("Cyberbane-Name-Miura", "Miura");
    this.Text("Cyberbane-Name-Ueda", "Ueda");
    this.Text("Cyberbane-Name-Hasegawa", "Hasegawa");
    this.Text("Cyberbane-Name-Kondo", "Kondo");
    this.Text("Cyberbane-Name-Sakai", "Sakai");
    this.Text("Cyberbane-Name-Nomura", "Nomura");
    this.Text("Cyberbane-Name-Iwata", "Iwata");
    this.Text("Cyberbane-Name-Grant", "Grant");
    this.Text("Cyberbane-Name-Dallas", "Dallas");
    this.Text("Cyberbane-Name-Vera", "Vera");
    this.Text("Cyberbane-Name-Cole", "Cole");
    this.Text("Cyberbane-Name-Shane", "Shane");
    this.Text("Cyberbane-Name-Reid", "Reid");
    this.Text("Cyberbane-Name-Morgan", "Morgan");
    this.Text("Cyberbane-Name-Blair", "Blair");
    this.Text("Cyberbane-Name-Logan", "Logan");
    this.Text("Cyberbane-Name-Sloan", "Sloan");
    this.Text("Cyberbane-Name-Quentin", "Quentin");
    this.Text("Cyberbane-Name-Regan", "Regan");
    this.Text("Cyberbane-Name-Harper", "Harper");
    this.Text("Cyberbane-Name-Drew", "Drew");
    this.Text("Cyberbane-Name-Nash", "Nash");
    this.Text("Cyberbane-Name-Tessa", "Tessa");
    this.Text("Cyberbane-Name-Bryce", "Bryce");
    this.Text("Cyberbane-Name-Hollister", "Hollister");
    this.Text("Cyberbane-Name-Pryce", "Pryce");
    this.Text("Cyberbane-Name-Kowalski", "Kowalski");
    this.Text("Cyberbane-Name-Ramsey", "Ramsey");
    this.Text("Cyberbane-Name-Whitlock", "Whitlock");
    this.Text("Cyberbane-Name-Stanton", "Stanton");
    this.Text("Cyberbane-Name-Mallory", "Mallory");
    this.Text("Cyberbane-Name-Drummond", "Drummond");
    this.Text("Cyberbane-Name-Kincaid", "Kincaid");
    this.Text("Cyberbane-Name-Sawyer", "Sawyer");
    this.Text("Cyberbane-Name-Thorne", "Thorne");
    this.Text("Cyberbane-Name-Lockhart", "Lockhart");
    this.Text("Cyberbane-Name-Voss", "Voss");
    this.Text("Cyberbane-Name-Wei", "Wei");
    this.Text("Cyberbane-Name-Lian", "Lian");
    this.Text("Cyberbane-Name-Jun", "Jun");
    this.Text("Cyberbane-Name-Mei", "Mei");
    this.Text("Cyberbane-Name-Bohai", "Bohai");
    this.Text("Cyberbane-Name-Feng", "Feng");
    this.Text("Cyberbane-Name-Xiu", "Xiu");
    this.Text("Cyberbane-Name-Tao", "Tao");
    this.Text("Cyberbane-Name-Yan", "Yan");
    this.Text("Cyberbane-Name-Haoran", "Haoran");
    this.Text("Cyberbane-Name-Ning", "Ning");
    this.Text("Cyberbane-Name-Zihan", "Zihan");
    this.Text("Cyberbane-Name-Qing", "Qing");
    this.Text("Cyberbane-Name-Shen", "Shen");
    this.Text("Cyberbane-Name-Ruolan", "Ruolan");
    this.Text("Cyberbane-Name-Kai", "Kai");
    this.Text("Cyberbane-Name-Yifei", "Yifei");
    this.Text("Cyberbane-Name-Zhao", "Zhao");
    this.Text("Cyberbane-Name-Ling", "Ling");
    this.Text("Cyberbane-Name-Xu", "Xu");
    this.Text("Cyberbane-Name-Chen", "Chen");
    this.Text("Cyberbane-Name-Wang", "Wang");
    this.Text("Cyberbane-Name-Liu", "Liu");
    this.Text("Cyberbane-Name-Huang", "Huang");
    this.Text("Cyberbane-Name-Zhou", "Zhou");
    this.Text("Cyberbane-Name-Wu", "Wu");
    this.Text("Cyberbane-Name-Gao", "Gao");
    this.Text("Cyberbane-Name-Luo", "Luo");
    this.Text("Cyberbane-Name-Tang", "Tang");
    this.Text("Cyberbane-Name-Deng", "Deng");
    this.Text("Cyberbane-Name-Santiago", "Santiago");
    this.Text("Cyberbane-Name-Paloma", "Paloma");
    this.Text("Cyberbane-Name-Esteban", "Esteban");
    this.Text("Cyberbane-Name-Luz", "Luz");
    this.Text("Cyberbane-Name-Mateo", "Mateo");
    this.Text("Cyberbane-Name-Rosario", "Rosario");
    this.Text("Cyberbane-Name-Joaquin", "Joaquin");
    this.Text("Cyberbane-Name-Ximena", "Ximena");
    this.Text("Cyberbane-Name-Ruben", "Ruben");
    this.Text("Cyberbane-Name-Alma", "Alma");
    this.Text("Cyberbane-Name-Gael", "Gael");
    this.Text("Cyberbane-Name-Marta", "Marta");
    this.Text("Cyberbane-Name-Ignacio", "Ignacio");
    this.Text("Cyberbane-Name-Soledad", "Soledad");
    this.Text("Cyberbane-Name-Dario", "Dario");
    this.Text("Cyberbane-Name-Elena", "Elena");
    this.Text("Cyberbane-Name-Nico", "Nico");
    this.Text("Cyberbane-Name-Tomasa", "Tomasa");
    this.Text("Cyberbane-Name-Hugo", "Hugo");
    this.Text("Cyberbane-Name-Consuelo", "Consuelo");
    this.Text("Cyberbane-Name-Felix", "Felix");
    this.Text("Cyberbane-Name-Inez", "Inez");
    this.Text("Cyberbane-Name-Lorenzo", "Lorenzo");
    this.Text("Cyberbane-Name-Ibarra", "Ibarra");
    this.Text("Cyberbane-Name-Cortes", "Cortes");
    this.Text("Cyberbane-Name-Mendoza", "Mendoza");
    this.Text("Cyberbane-Name-Rivas", "Rivas");
    this.Text("Cyberbane-Name-Cardenas", "Cardenas");
    this.Text("Cyberbane-Name-Solis", "Solis");
    this.Text("Cyberbane-Name-Montoya", "Montoya");
    this.Text("Cyberbane-Name-Pacheco", "Pacheco");
    this.Text("Cyberbane-Name-Sandoval", "Sandoval");
    this.Text("Cyberbane-Name-Trujillo", "Trujillo");
    this.Text("Cyberbane-Name-Arroyo", "Arroyo");
    this.Text("Cyberbane-Name-Campos", "Campos");
    this.Text("Cyberbane-Name-Duran", "Duran");
    this.Text("Cyberbane-Name-Escobar", "Escobar");
    this.Text("Cyberbane-Name-Galindo", "Galindo");
    this.Text("Cyberbane-Name-Lozano", "Lozano");
    this.Text("Cyberbane-Name-Medina", "Medina");
    this.Text("Cyberbane-Name-Osorio", "Osorio");
    this.Text("Cyberbane-Name-Tapia", "Tapia");
    this.Text("Cyberbane-Name-Kenji", "Kenji");
    this.Text("Cyberbane-Name-Haru", "Haru");
    this.Text("Cyberbane-Name-Daisuke", "Daisuke");
    this.Text("Cyberbane-Name-Aiko", "Aiko");
    this.Text("Cyberbane-Name-Ren", "Ren");
    this.Text("Cyberbane-Name-Akira", "Akira");
    this.Text("Cyberbane-Name-Sora", "Sora");
    this.Text("Cyberbane-Name-Naoki", "Naoki");
    this.Text("Cyberbane-Name-Ryo", "Ryo");
    this.Text("Cyberbane-Name-Yuna", "Yuna");
    this.Text("Cyberbane-Name-Kaito", "Kaito");
    this.Text("Cyberbane-Name-Shun", "Shun");
    this.Text("Cyberbane-Name-Emi", "Emi");
    this.Text("Cyberbane-Name-Hayato", "Hayato");
    this.Text("Cyberbane-Name-Rin", "Rin");
    this.Text("Cyberbane-Name-Tatsuya", "Tatsuya");
    this.Text("Cyberbane-Name-Nao", "Nao");
    this.Text("Cyberbane-Name-Kazuki", "Kazuki");
    this.Text("Cyberbane-Name-Saki", "Saki");
    this.Text("Cyberbane-Name-Jiro", "Jiro");
    this.Text("Cyberbane-Name-Koji", "Koji");
    this.Text("Cyberbane-Name-Mio", "Mio");
    this.Text("Cyberbane-Name-Morita", "Morita");
    this.Text("Cyberbane-Name-Sato", "Sato");
    this.Text("Cyberbane-Name-Kuroda", "Kuroda");
    this.Text("Cyberbane-Name-Ishikawa", "Ishikawa");
    this.Text("Cyberbane-Name-Hayashi", "Hayashi");
    this.Text("Cyberbane-Name-Mori", "Mori");
    this.Text("Cyberbane-Name-Tanaka", "Tanaka");
    this.Text("Cyberbane-Name-Nishida", "Nishida");
    this.Text("Cyberbane-Name-Kimura", "Kimura");
    this.Text("Cyberbane-Name-Aoki", "Aoki");
    this.Text("Cyberbane-Name-Fujita", "Fujita");
    this.Text("Cyberbane-Name-Shimizu", "Shimizu");
    this.Text("Cyberbane-Name-Endo", "Endo");
    this.Text("Cyberbane-Name-Ogawa", "Ogawa");
    this.Text("Cyberbane-Name-Yamane", "Yamane");
    this.Text("Cyberbane-Name-Hoshino", "Hoshino");
    this.Text("Cyberbane-Name-Kubo", "Kubo");
    this.Text("Cyberbane-Name-Taniguchi", "Taniguchi");
    this.Text("Cyberbane-Name-Inoue", "Inoue");
    this.Text("Cyberbane-Name-Lupe", "Lupe");
    this.Text("Cyberbane-Name-Rafael", "Rafael");
    this.Text("Cyberbane-Name-Ines", "Ines");
    this.Text("Cyberbane-Name-Diego", "Diego");
    this.Text("Cyberbane-Name-Carmen", "Carmen");
    this.Text("Cyberbane-Name-Alejandro", "Alejandro");
    this.Text("Cyberbane-Name-Marisol", "Marisol");
    this.Text("Cyberbane-Name-Hector", "Hector");
    this.Text("Cyberbane-Name-Emilio", "Emilio");
    this.Text("Cyberbane-Name-Paz", "Paz");
    this.Text("Cyberbane-Name-Dolores", "Dolores");
    this.Text("Cyberbane-Name-Ramon", "Ramon");
    this.Text("Cyberbane-Name-Yolanda", "Yolanda");
    this.Text("Cyberbane-Name-Cesar", "Cesar");
    this.Text("Cyberbane-Name-Tomas", "Tomas");
    this.Text("Cyberbane-Name-Nayeli", "Nayeli");
    this.Text("Cyberbane-Name-Beto", "Beto");
    this.Text("Cyberbane-Name-Reina", "Reina");
    this.Text("Cyberbane-Name-Ortega", "Ortega");
    this.Text("Cyberbane-Name-Vargas", "Vargas");
    this.Text("Cyberbane-Name-Cruz", "Cruz");
    this.Text("Cyberbane-Name-Morales", "Morales");
    this.Text("Cyberbane-Name-Salazar", "Salazar");
    this.Text("Cyberbane-Name-Fuentes", "Fuentes");
    this.Text("Cyberbane-Name-Herrera", "Herrera");
    this.Text("Cyberbane-Name-Castillo", "Castillo");
    this.Text("Cyberbane-Name-Navarro", "Navarro");
    this.Text("Cyberbane-Name-Ruiz", "Ruiz");
    this.Text("Cyberbane-Name-Quintero", "Quintero");
    this.Text("Cyberbane-Name-Aguilar", "Aguilar");
    this.Text("Cyberbane-Name-Mejia", "Mejia");
    this.Text("Cyberbane-Name-Cabrera", "Cabrera");
    this.Text("Cyberbane-Name-Zamora", "Zamora");
    this.Text("Cyberbane-Name-Luna", "Luna");
    this.Text("Cyberbane-Name-Trevino", "Trevino");
    this.Text("Cyberbane-Name-Bautista", "Bautista");
    this.Text("Cyberbane-Name-Cody", "Cody");
    this.Text("Cyberbane-Name-Travis", "Travis");
    this.Text("Cyberbane-Name-Wade", "Wade");
    this.Text("Cyberbane-Name-Brooke", "Brooke");
    this.Text("Cyberbane-Name-Hank", "Hank");
    this.Text("Cyberbane-Name-Colt", "Colt");
    this.Text("Cyberbane-Name-Reese", "Reese");
    this.Text("Cyberbane-Name-Mason", "Mason");
    this.Text("Cyberbane-Name-Tanner", "Tanner");
    this.Text("Cyberbane-Name-Kayla", "Kayla");
    this.Text("Cyberbane-Name-Dale", "Dale");
    this.Text("Cyberbane-Name-Shelby", "Shelby");
    this.Text("Cyberbane-Name-Garrett", "Garrett");
    this.Text("Cyberbane-Name-Jolene", "Jolene");
    this.Text("Cyberbane-Name-Clint", "Clint");
    this.Text("Cyberbane-Name-Riley", "Riley");
    this.Text("Cyberbane-Name-Boyd", "Boyd");
    this.Text("Cyberbane-Name-Darla", "Darla");
    this.Text("Cyberbane-Name-Hunter", "Hunter");
    this.Text("Cyberbane-Name-Lacey", "Lacey");
    this.Text("Cyberbane-Name-Vern", "Vern");
    this.Text("Cyberbane-Name-Tucker", "Tucker");
    this.Text("Cyberbane-Name-Hollis", "Hollis");
    this.Text("Cyberbane-Name-McCray", "McCray");
    this.Text("Cyberbane-Name-Barnes", "Barnes");
    this.Text("Cyberbane-Name-Tate", "Tate");
    this.Text("Cyberbane-Name-Dawson", "Dawson");
    this.Text("Cyberbane-Name-Pruitt", "Pruitt");
    this.Text("Cyberbane-Name-Whitaker", "Whitaker");
    this.Text("Cyberbane-Name-Cobb", "Cobb");
    this.Text("Cyberbane-Name-Riggs", "Riggs");
    this.Text("Cyberbane-Name-Mercer", "Mercer");
    this.Text("Cyberbane-Name-Sutter", "Sutter");
    this.Text("Cyberbane-Name-Lowry", "Lowry");
    this.Text("Cyberbane-Name-Boone", "Boone");
    this.Text("Cyberbane-Name-Crane", "Crane");
    this.Text("Cyberbane-Name-Haskell", "Haskell");
    this.Text("Cyberbane-Name-Pickett", "Pickett");
    this.Text("Cyberbane-Name-Yates", "Yates");
    this.Text("Cyberbane-Name-Stroud", "Stroud");
    this.Text("Cyberbane-Name-Garner", "Garner");
    this.Text("Cyberbane-Name-Jean", "Jean");
    this.Text("Cyberbane-Name-Mirlande", "Mirlande");
    this.Text("Cyberbane-Name-Placid", "Placid");
    this.Text("Cyberbane-Name-Fabienne", "Fabienne");
    this.Text("Cyberbane-Name-Emmanuel", "Emmanuel");
    this.Text("Cyberbane-Name-Widline", "Widline");
    this.Text("Cyberbane-Name-Frantz", "Frantz");
    this.Text("Cyberbane-Name-Nadege", "Nadege");
    this.Text("Cyberbane-Name-Wilner", "Wilner");
    this.Text("Cyberbane-Name-Guerline", "Guerline");
    this.Text("Cyberbane-Name-Dieudonne", "Dieudonne");
    this.Text("Cyberbane-Name-Marjorie", "Marjorie");
    this.Text("Cyberbane-Name-Jacques", "Jacques");
    this.Text("Cyberbane-Name-Roseline", "Roseline");
    this.Text("Cyberbane-Name-Evens", "Evens");
    this.Text("Cyberbane-Name-Islande", "Islande");
    this.Text("Cyberbane-Name-Ricot", "Ricot");
    this.Text("Cyberbane-Name-Yolette", "Yolette");
    this.Text("Cyberbane-Name-Stanley", "Stanley");
    this.Text("Cyberbane-Name-Mackenson", "Mackenson");
    this.Text("Cyberbane-Name-Darline", "Darline");
    this.Text("Cyberbane-Name-Jude", "Jude");
    this.Text("Cyberbane-Name-Sabine", "Sabine");
    this.Text("Cyberbane-Name-Duval", "Duval");
    this.Text("Cyberbane-Name-Toussaint", "Toussaint");
    this.Text("Cyberbane-Name-Celestin", "Celestin");
    this.Text("Cyberbane-Name-Baptiste", "Baptiste");
    this.Text("Cyberbane-Name-Joseph", "Joseph");
    this.Text("Cyberbane-Name-Pierre", "Pierre");
    this.Text("Cyberbane-Name-Charles", "Charles");
    this.Text("Cyberbane-Name-Desir", "Desir");
    this.Text("Cyberbane-Name-Etienne", "Etienne");
    this.Text("Cyberbane-Name-Francois", "Francois");
    this.Text("Cyberbane-Name-Louissaint", "Louissaint");
    this.Text("Cyberbane-Name-Augustin", "Augustin");
    this.Text("Cyberbane-Name-Dorval", "Dorval");
    this.Text("Cyberbane-Name-Laguerre", "Laguerre");
    this.Text("Cyberbane-Name-Metellus", "Metellus");
    this.Text("Cyberbane-Name-Philippe", "Philippe");
    this.Text("Cyberbane-Name-Alexis", "Alexis");
    this.Text("Cyberbane-Name-Cadet", "Cadet");
    this.Text("Cyberbane-Name-Noel", "Noel");
    this.Text("Cyberbane-Name-Tess", "Tess");
    this.Text("Cyberbane-Name-Coral", "Coral");
    this.Text("Cyberbane-Name-Dex", "Dex");
    this.Text("Cyberbane-Name-Jo", "Jo");
    this.Text("Cyberbane-Name-Roxy", "Roxy");
    this.Text("Cyberbane-Name-Billie", "Billie");
    this.Text("Cyberbane-Name-Sky", "Sky");
    this.Text("Cyberbane-Name-Frankie", "Frankie");
    this.Text("Cyberbane-Name-Lux", "Lux");
    this.Text("Cyberbane-Name-Marlowe", "Marlowe");
    this.Text("Cyberbane-Name-Ash", "Ash");
    this.Text("Cyberbane-Name-Vee", "Vee");
    this.Text("Cyberbane-Name-Sloane", "Sloane");
    this.Text("Cyberbane-Name-Piper", "Piper");
    this.Text("Cyberbane-Name-Remy", "Remy");
    this.Text("Cyberbane-Name-Kit", "Kit");
    this.Text("Cyberbane-Name-Harlow", "Harlow");
    this.Text("Cyberbane-Name-Nova", "Nova");
    this.Text("Cyberbane-Name-Bex", "Bex");
    this.Text("Cyberbane-Name-Indie", "Indie");
    this.Text("Cyberbane-Name-Cass", "Cass");
    this.Text("Cyberbane-Name-Zia", "Zia");
    this.Text("Cyberbane-Name-Wren", "Wren");
    this.Text("Cyberbane-Name-Lane", "Lane");
    this.Text("Cyberbane-Name-Rivera", "Rivera");
    this.Text("Cyberbane-Name-Shaw", "Shaw");
    this.Text("Cyberbane-Name-Monroe", "Monroe");
    this.Text("Cyberbane-Name-Vale", "Vale");
    this.Text("Cyberbane-Name-Holloway", "Holloway");
    this.Text("Cyberbane-Name-Quinn", "Quinn");
    this.Text("Cyberbane-Name-Sinclair", "Sinclair");
    this.Text("Cyberbane-Name-Moreau", "Moreau");
    this.Text("Cyberbane-Name-Blake", "Blake");
    this.Text("Cyberbane-Name-Carver", "Carver");
    this.Text("Cyberbane-Name-Hart", "Hart");
    this.Text("Cyberbane-Name-Lennox", "Lennox");
    this.Text("Cyberbane-Name-Ward", "Ward");
    this.Text("Cyberbane-Name-Bell", "Bell");
    this.Text("Cyberbane-Name-Sterling", "Sterling");
    this.Text("Cyberbane-Name-Dane", "Dane");
    this.Text("Cyberbane-Name-Viktor", "Viktor");
    this.Text("Cyberbane-Name-Aleks", "Aleks");
    this.Text("Cyberbane-Name-Jonas", "Jonas");
    this.Text("Cyberbane-Name-Mira", "Mira");
    this.Text("Cyberbane-Name-Dragan", "Dragan");
    this.Text("Cyberbane-Name-Yusuf", "Yusuf");
    this.Text("Cyberbane-Name-Katya", "Katya");
    this.Text("Cyberbane-Name-Omar", "Omar");
    this.Text("Cyberbane-Name-Ilya", "Ilya");
    this.Text("Cyberbane-Name-Nadia", "Nadia");
    this.Text("Cyberbane-Name-Emre", "Emre");
    this.Text("Cyberbane-Name-Tarek", "Tarek");
    this.Text("Cyberbane-Name-Sasha", "Sasha");
    this.Text("Cyberbane-Name-Lena", "Lena");
    this.Text("Cyberbane-Name-Goran", "Goran");
    this.Text("Cyberbane-Name-Zara", "Zara");
    this.Text("Cyberbane-Name-Milos", "Milos");
    this.Text("Cyberbane-Name-Anton", "Anton");
    this.Text("Cyberbane-Name-Rania", "Rania");
    this.Text("Cyberbane-Name-Stefan", "Stefan");
    this.Text("Cyberbane-Name-Dimitri", "Dimitri");
    this.Text("Cyberbane-Name-Samir", "Samir");
    this.Text("Cyberbane-Name-Irina", "Irina");
    this.Text("Cyberbane-Name-Kessler", "Kessler");
    this.Text("Cyberbane-Name-Brandt", "Brandt");
    this.Text("Cyberbane-Name-Novak", "Novak");
    this.Text("Cyberbane-Name-Haddad", "Haddad");
    this.Text("Cyberbane-Name-Petrov", "Petrov");
    this.Text("Cyberbane-Name-Vogel", "Vogel");
    this.Text("Cyberbane-Name-Demir", "Demir");
    this.Text("Cyberbane-Name-Sokolov", "Sokolov");
    this.Text("Cyberbane-Name-Weber", "Weber");
    this.Text("Cyberbane-Name-Marek", "Marek");
    this.Text("Cyberbane-Name-Rahimi", "Rahimi");
    this.Text("Cyberbane-Name-Kovac", "Kovac");
    this.Text("Cyberbane-Name-Lang", "Lang");
    this.Text("Cyberbane-Name-Mansour", "Mansour");
    this.Text("Cyberbane-Name-Horvat", "Horvat");
    this.Text("Cyberbane-Name-Schiller", "Schiller");
    this.Text("Cyberbane-Name-Antonov", "Antonov");
    this.Text("Cyberbane-Name-Yilmaz", "Yilmaz");
    this.Text("Cyberbane-Name-Bauer", "Bauer");
    this.Text("Cyberbane-Name-Static", "Static");
    this.Text("Cyberbane-Name-Rustbite", "Rustbite");
    this.Text("Cyberbane-Name-Nullwire", "Nullwire");
    this.Text("Cyberbane-Name-Shardjaw", "Shardjaw");
    this.Text("Cyberbane-Name-Flatscan", "Flatscan");
    this.Text("Cyberbane-Name-Hexrot", "Hexrot");
    this.Text("Cyberbane-Name-Ironlung", "Ironlung");
    this.Text("Cyberbane-Name-Deadpixel", "Deadpixel");
    this.Text("Cyberbane-Name-Chromeskull", "Chromeskull");
    this.Text("Cyberbane-Name-Wirehead", "Wirehead");
    this.Text("Cyberbane-Name-Bitrot", "Bitrot");
    this.Text("Cyberbane-Name-Kernel", "Kernel");
    this.Text("Cyberbane-Name-Scrapcode", "Scrapcode");
    this.Text("Cyberbane-Name-Voidtooth", "Voidtooth");
    this.Text("Cyberbane-Name-Burnout", "Burnout");
    this.Text("Cyberbane-Name-Overclock", "Overclock");
    this.Text("Cyberbane-Name-Sparkplug", "Sparkplug");
    this.Text("Cyberbane-Name-Gearrot", "Gearrot");
    this.Text("Cyberbane-Name-Corrode", "Corrode");
    this.Text("Cyberbane-Name-Blackscreen", "Blackscreen");
    this.Text("Cyberbane-Name-Feedback", "Feedback");
    this.Text("Cyberbane-Name-Solder", "Solder");
    this.Text("Cyberbane-Name-Cathode", "Cathode");
    this.Text("Cyberbane-Name-Bullneck", "Bullneck");
    this.Text("Cyberbane-Name-Tusk", "Tusk");
    this.Text("Cyberbane-Name-Brickhouse", "Brickhouse");
    this.Text("Cyberbane-Name-Anvil", "Anvil");
    this.Text("Cyberbane-Name-Mastodon", "Mastodon");
    this.Text("Cyberbane-Name-Ironjaw", "Ironjaw");
    this.Text("Cyberbane-Name-Slab", "Slab");
    this.Text("Cyberbane-Name-Hogtie", "Hogtie");
    this.Text("Cyberbane-Name-Boar", "Boar");
    this.Text("Cyberbane-Name-Bison", "Bison");
    this.Text("Cyberbane-Name-Knuckles", "Knuckles");
    this.Text("Cyberbane-Name-Tank", "Tank");
    this.Text("Cyberbane-Name-Gristle", "Gristle");
    this.Text("Cyberbane-Name-Grizzly", "Grizzly");
    this.Text("Cyberbane-Name-Bulldozer", "Bulldozer");
    this.Text("Cyberbane-Name-Sledge", "Sledge");
    this.Text("Cyberbane-Name-Meathook", "Meathook");
    this.Text("Cyberbane-Name-Crusher", "Crusher");
    this.Text("Cyberbane-Name-Haunch", "Haunch");
    this.Text("Cyberbane-Name-Ox", "Ox");
    this.Text("Cyberbane-Name-Mauler", "Mauler");
    this.Text("Cyberbane-Name-Gorilla", "Gorilla");
    this.Text("Cyberbane-Name-Stampede", "Stampede");
    this.Text("Cyberbane-Name-Gutter", "Gutter");
    this.Text("Cyberbane-Name-Scalpel", "Scalpel");
    this.Text("Cyberbane-Name-Tin", "Tin");
    this.Text("Cyberbane-Name-Ragpicker", "Ragpicker");
    this.Text("Cyberbane-Name-Bonesaw", "Bonesaw");
    this.Text("Cyberbane-Name-Stitch", "Stitch");
    this.Text("Cyberbane-Name-Cutter", "Cutter");
    this.Text("Cyberbane-Name-Harvest", "Harvest");
    this.Text("Cyberbane-Name-Leech", "Leech");
    this.Text("Cyberbane-Name-Scrap", "Scrap");
    this.Text("Cyberbane-Name-Vulture", "Vulture");
    this.Text("Cyberbane-Name-Rust", "Rust");
    this.Text("Cyberbane-Name-Organ", "Organ");
    this.Text("Cyberbane-Name-Forceps", "Forceps");
    this.Text("Cyberbane-Name-Tongs", "Tongs");
    this.Text("Cyberbane-Name-Magpie", "Magpie");
    this.Text("Cyberbane-Name-Junker", "Junker");
    this.Text("Cyberbane-Name-Hacksaw", "Hacksaw");
    this.Text("Cyberbane-Name-Sawbones", "Sawbones");
    this.Text("Cyberbane-Name-Maggot", "Maggot");
    this.Text("Cyberbane-Name-Clamp", "Clamp");
    this.Text("Cyberbane-Name-Tourniquet", "Tourniquet");
    this.Text("Cyberbane-Name-SpareParts", "Spare Parts");
    this.Text("Cyberbane-Name-Dustdevil", "Dustdevil");
    this.Text("Cyberbane-Name-Rattler", "Rattler");
    this.Text("Cyberbane-Name-Bonefire", "Bonefire");
    this.Text("Cyberbane-Name-Sidewinder", "Sidewinder");
    this.Text("Cyberbane-Name-Sunburn", "Sunburn");
    this.Text("Cyberbane-Name-Mirage", "Mirage");
    this.Text("Cyberbane-Name-Coyote", "Coyote");
    this.Text("Cyberbane-Name-Stinger", "Stinger");
    this.Text("Cyberbane-Name-Buzzard", "Buzzard");
    this.Text("Cyberbane-Name-Drywell", "Drywell");
    this.Text("Cyberbane-Name-Hardpan", "Hardpan");
    this.Text("Cyberbane-Name-Tumbleweed", "Tumbleweed");
    this.Text("Cyberbane-Name-Gila", "Gila");
    this.Text("Cyberbane-Name-Saltflat", "Saltflat");
    this.Text("Cyberbane-Name-Sandstorm", "Sandstorm");
    this.Text("Cyberbane-Name-Cinder", "Cinder");
    this.Text("Cyberbane-Name-Dune", "Dune");
    this.Text("Cyberbane-Name-Jackal", "Jackal");
    this.Text("Cyberbane-Name-Vagrant", "Vagrant");
    this.Text("Cyberbane-Name-Mesquite", "Mesquite");
    this.Text("Cyberbane-Name-DryGulch", "Dry Gulch");
    this.Text("Cyberbane-Name-Heatstroke", "Heatstroke");
    this.Text("Cyberbane-Name-Chromebite", "Chromebite");
    this.Text("Cyberbane-Name-Chromejaw", "Chromejaw");
    this.Text("Cyberbane-Name-Chromerot", "Chromerot");
    this.Text("Cyberbane-Name-Chrometooth", "Chrometooth");
    this.Text("Cyberbane-Name-Chromelung", "Chromelung");
    this.Text("Cyberbane-Name-Chromespine", "Chromespine");
    this.Text("Cyberbane-Name-Chromesocket", "Chromesocket");
    this.Text("Cyberbane-Name-Chromegut", "Chromegut");
    this.Text("Cyberbane-Name-Chromevein", "Chromevein");
    this.Text("Cyberbane-Name-Rustjaw", "Rustjaw");
    this.Text("Cyberbane-Name-Rustrot", "Rustrot");
    this.Text("Cyberbane-Name-Rustskull", "Rustskull");
    this.Text("Cyberbane-Name-Rusttooth", "Rusttooth");
    this.Text("Cyberbane-Name-Rustlung", "Rustlung");
    this.Text("Cyberbane-Name-Rustspine", "Rustspine");
    this.Text("Cyberbane-Name-Rustsocket", "Rustsocket");
    this.Text("Cyberbane-Name-Rustgut", "Rustgut");
    this.Text("Cyberbane-Name-Rustvein", "Rustvein");
    this.Text("Cyberbane-Name-Nullbite", "Nullbite");
    this.Text("Cyberbane-Name-Nulljaw", "Nulljaw");
    this.Text("Cyberbane-Name-Nullrot", "Nullrot");
    this.Text("Cyberbane-Name-Nullskull", "Nullskull");
    this.Text("Cyberbane-Name-Nulltooth", "Nulltooth");
    this.Text("Cyberbane-Name-Nulllung", "Nulllung");
    this.Text("Cyberbane-Name-Nullspine", "Nullspine");
    this.Text("Cyberbane-Name-Nullsocket", "Nullsocket");
    this.Text("Cyberbane-Name-Nullgut", "Nullgut");
    this.Text("Cyberbane-Name-Nullvein", "Nullvein");
    this.Text("Cyberbane-Name-Hexbite", "Hexbite");
    this.Text("Cyberbane-Name-Hexjaw", "Hexjaw");
    this.Text("Cyberbane-Name-Hexskull", "Hexskull");
    this.Text("Cyberbane-Name-Hextooth", "Hextooth");
    this.Text("Cyberbane-Name-Hexlung", "Hexlung");
    this.Text("Cyberbane-Name-Hexspine", "Hexspine");
    this.Text("Cyberbane-Name-Hexsocket", "Hexsocket");
    this.Text("Cyberbane-Name-Hexgut", "Hexgut");
    this.Text("Cyberbane-Name-Hexvein", "Hexvein");
    this.Text("Cyberbane-Name-Bitbite", "Bitbite");
    this.Text("Cyberbane-Name-Bitjaw", "Bitjaw");
    this.Text("Cyberbane-Name-Bitskull", "Bitskull");
    this.Text("Cyberbane-Name-Bittooth", "Bittooth");
    this.Text("Cyberbane-Name-Bitlung", "Bitlung");
    this.Text("Cyberbane-Name-Bitspine", "Bitspine");
    this.Text("Cyberbane-Name-Bitsocket", "Bitsocket");
    this.Text("Cyberbane-Name-Bitgut", "Bitgut");
    this.Text("Cyberbane-Name-Bitvein", "Bitvein");
    this.Text("Cyberbane-Name-Voidbite", "Voidbite");
    this.Text("Cyberbane-Name-Voidjaw", "Voidjaw");
    this.Text("Cyberbane-Name-Voidrot", "Voidrot");
    this.Text("Cyberbane-Name-Voidskull", "Voidskull");
    this.Text("Cyberbane-Name-Voidlung", "Voidlung");
    this.Text("Cyberbane-Name-Voidspine", "Voidspine");
    this.Text("Cyberbane-Name-Voidsocket", "Voidsocket");
    this.Text("Cyberbane-Name-Voidgut", "Voidgut");
    this.Text("Cyberbane-Name-Voidvein", "Voidvein");
    this.Text("Cyberbane-Name-Slagbite", "Slagbite");
    this.Text("Cyberbane-Name-Slagjaw", "Slagjaw");
    this.Text("Cyberbane-Name-Slagrot", "Slagrot");
    this.Text("Cyberbane-Name-Slagskull", "Slagskull");
    this.Text("Cyberbane-Name-Slagtooth", "Slagtooth");
    this.Text("Cyberbane-Name-Slaglung", "Slaglung");
    this.Text("Cyberbane-Name-Slagspine", "Slagspine");
    this.Text("Cyberbane-Name-Slagsocket", "Slagsocket");
    this.Text("Cyberbane-Name-Slaggut", "Slaggut");
    this.Text("Cyberbane-Name-Slagvein", "Slagvein");
    this.Text("Cyberbane-Name-Wirebite", "Wirebite");
    this.Text("Cyberbane-Name-Wirejaw", "Wirejaw");
    this.Text("Cyberbane-Name-Wirerot", "Wirerot");
    this.Text("Cyberbane-Name-Wireskull", "Wireskull");
    this.Text("Cyberbane-Name-Wiretooth", "Wiretooth");
    this.Text("Cyberbane-Name-Wirelung", "Wirelung");
    this.Text("Cyberbane-Name-Wirespine", "Wirespine");
    this.Text("Cyberbane-Name-Wiresocket", "Wiresocket");
    this.Text("Cyberbane-Name-Wiregut", "Wiregut");
    this.Text("Cyberbane-Name-Wirevein", "Wirevein");
    this.Text("Cyberbane-Name-Glitchbite", "Glitchbite");
    this.Text("Cyberbane-Name-Glitchjaw", "Glitchjaw");
    this.Text("Cyberbane-Name-Glitchrot", "Glitchrot");
    this.Text("Cyberbane-Name-Glitchskull", "Glitchskull");
    this.Text("Cyberbane-Name-Glitchtooth", "Glitchtooth");
    this.Text("Cyberbane-Name-Glitchlung", "Glitchlung");
    this.Text("Cyberbane-Name-Glitchspine", "Glitchspine");
    this.Text("Cyberbane-Name-Glitchsocket", "Glitchsocket");
    this.Text("Cyberbane-Name-Glitchgut", "Glitchgut");
    this.Text("Cyberbane-Name-Glitchvein", "Glitchvein");
    this.Text("Cyberbane-Name-Scrapbite", "Scrapbite");
    this.Text("Cyberbane-Name-Scrapjaw", "Scrapjaw");
    this.Text("Cyberbane-Name-Scraprot", "Scraprot");
    this.Text("Cyberbane-Name-Scrapskull", "Scrapskull");
    this.Text("Cyberbane-Name-Scraptooth", "Scraptooth");
    this.Text("Cyberbane-Name-Scraplung", "Scraplung");
    this.Text("Cyberbane-Name-Scrapspine", "Scrapspine");
    this.Text("Cyberbane-Name-Scrapsocket", "Scrapsocket");
    this.Text("Cyberbane-Name-Scrapgut", "Scrapgut");
    this.Text("Cyberbane-Name-Scrapvein", "Scrapvein");
    this.Text("Cyberbane-Name-Arcbite", "Arcbite");
    this.Text("Cyberbane-Name-Arcjaw", "Arcjaw");
    this.Text("Cyberbane-Name-Arcrot", "Arcrot");
    this.Text("Cyberbane-Name-Arcskull", "Arcskull");
    this.Text("Cyberbane-Name-Arctooth", "Arctooth");
    this.Text("Cyberbane-Name-Arclung", "Arclung");
    this.Text("Cyberbane-Name-Arcspine", "Arcspine");
    this.Text("Cyberbane-Name-Arcsocket", "Arcsocket");
    this.Text("Cyberbane-Name-Arcgut", "Arcgut");
    this.Text("Cyberbane-Name-Arcvein", "Arcvein");
    this.Text("Cyberbane-Name-Fusebite", "Fusebite");
    this.Text("Cyberbane-Name-Fusejaw", "Fusejaw");
    this.Text("Cyberbane-Name-Fuserot", "Fuserot");
    this.Text("Cyberbane-Name-Fuseskull", "Fuseskull");
    this.Text("Cyberbane-Name-Fusetooth", "Fusetooth");
    this.Text("Cyberbane-Name-Fuselung", "Fuselung");
    this.Text("Cyberbane-Name-Fusespine", "Fusespine");
    this.Text("Cyberbane-Name-Fusesocket", "Fusesocket");
    this.Text("Cyberbane-Name-Fusegut", "Fusegut");
    this.Text("Cyberbane-Name-Fusevein", "Fusevein");
    this.Text("Cyberbane-Name-Ironneck", "Ironneck");
    this.Text("Cyberbane-Name-Ironback", "Ironback");
    this.Text("Cyberbane-Name-Ironfist", "Ironfist");
    this.Text("Cyberbane-Name-Ironshoulder", "Ironshoulder");
    this.Text("Cyberbane-Name-Ironknee", "Ironknee");
    this.Text("Cyberbane-Name-Ironskull", "Ironskull");
    this.Text("Cyberbane-Name-Ironhide", "Ironhide");
    this.Text("Cyberbane-Name-Irongut", "Irongut");
    this.Text("Cyberbane-Name-Ironhorn", "Ironhorn");
    this.Text("Cyberbane-Name-Bulljaw", "Bulljaw");
    this.Text("Cyberbane-Name-Bullback", "Bullback");
    this.Text("Cyberbane-Name-Bullfist", "Bullfist");
    this.Text("Cyberbane-Name-Bullshoulder", "Bullshoulder");
    this.Text("Cyberbane-Name-Bullknee", "Bullknee");
    this.Text("Cyberbane-Name-Bullskull", "Bullskull");
    this.Text("Cyberbane-Name-Bullhide", "Bullhide");
    this.Text("Cyberbane-Name-Bullgut", "Bullgut");
    this.Text("Cyberbane-Name-Bullhorn", "Bullhorn");
    this.Text("Cyberbane-Name-Brickneck", "Brickneck");
    this.Text("Cyberbane-Name-Brickjaw", "Brickjaw");
    this.Text("Cyberbane-Name-Brickback", "Brickback");
    this.Text("Cyberbane-Name-Brickfist", "Brickfist");
    this.Text("Cyberbane-Name-Brickshoulder", "Brickshoulder");
    this.Text("Cyberbane-Name-Brickknee", "Brickknee");
    this.Text("Cyberbane-Name-Brickskull", "Brickskull");
    this.Text("Cyberbane-Name-Brickhide", "Brickhide");
    this.Text("Cyberbane-Name-Brickgut", "Brickgut");
    this.Text("Cyberbane-Name-Brickhorn", "Brickhorn");
    this.Text("Cyberbane-Name-Slabneck", "Slabneck");
    this.Text("Cyberbane-Name-Slabjaw", "Slabjaw");
    this.Text("Cyberbane-Name-Slabback", "Slabback");
    this.Text("Cyberbane-Name-Slabfist", "Slabfist");
    this.Text("Cyberbane-Name-Slabshoulder", "Slabshoulder");
    this.Text("Cyberbane-Name-Slabknee", "Slabknee");
    this.Text("Cyberbane-Name-Slabskull", "Slabskull");
    this.Text("Cyberbane-Name-Slabhide", "Slabhide");
    this.Text("Cyberbane-Name-Slabgut", "Slabgut");
    this.Text("Cyberbane-Name-Slabhorn", "Slabhorn");
    this.Text("Cyberbane-Name-Hogneck", "Hogneck");
    this.Text("Cyberbane-Name-Hogjaw", "Hogjaw");
    this.Text("Cyberbane-Name-Hogback", "Hogback");
    this.Text("Cyberbane-Name-Hogfist", "Hogfist");
    this.Text("Cyberbane-Name-Hogshoulder", "Hogshoulder");
    this.Text("Cyberbane-Name-Hogknee", "Hogknee");
    this.Text("Cyberbane-Name-Hogskull", "Hogskull");
    this.Text("Cyberbane-Name-Hoghide", "Hoghide");
    this.Text("Cyberbane-Name-Hoggut", "Hoggut");
    this.Text("Cyberbane-Name-Hoghorn", "Hoghorn");
    this.Text("Cyberbane-Name-Oxneck", "Oxneck");
    this.Text("Cyberbane-Name-Oxjaw", "Oxjaw");
    this.Text("Cyberbane-Name-Oxback", "Oxback");
    this.Text("Cyberbane-Name-Oxfist", "Oxfist");
    this.Text("Cyberbane-Name-Oxshoulder", "Oxshoulder");
    this.Text("Cyberbane-Name-Oxknee", "Oxknee");
    this.Text("Cyberbane-Name-Oxskull", "Oxskull");
    this.Text("Cyberbane-Name-Oxhide", "Oxhide");
    this.Text("Cyberbane-Name-Oxgut", "Oxgut");
    this.Text("Cyberbane-Name-Oxhorn", "Oxhorn");
    this.Text("Cyberbane-Name-Tuskneck", "Tuskneck");
    this.Text("Cyberbane-Name-Tuskjaw", "Tuskjaw");
    this.Text("Cyberbane-Name-Tuskback", "Tuskback");
    this.Text("Cyberbane-Name-Tuskfist", "Tuskfist");
    this.Text("Cyberbane-Name-Tuskshoulder", "Tuskshoulder");
    this.Text("Cyberbane-Name-Tuskknee", "Tuskknee");
    this.Text("Cyberbane-Name-Tuskskull", "Tuskskull");
    this.Text("Cyberbane-Name-Tuskhide", "Tuskhide");
    this.Text("Cyberbane-Name-Tuskgut", "Tuskgut");
    this.Text("Cyberbane-Name-Tuskhorn", "Tuskhorn");
    this.Text("Cyberbane-Name-Graniteneck", "Graniteneck");
    this.Text("Cyberbane-Name-Granitejaw", "Granitejaw");
    this.Text("Cyberbane-Name-Graniteback", "Graniteback");
    this.Text("Cyberbane-Name-Granitefist", "Granitefist");
    this.Text("Cyberbane-Name-Graniteshoulder", "Graniteshoulder");
    this.Text("Cyberbane-Name-Graniteknee", "Graniteknee");
    this.Text("Cyberbane-Name-Graniteskull", "Graniteskull");
    this.Text("Cyberbane-Name-Granitehide", "Granitehide");
    this.Text("Cyberbane-Name-Granitegut", "Granitegut");
    this.Text("Cyberbane-Name-Granitehorn", "Granitehorn");
    this.Text("Cyberbane-Name-Hammerneck", "Hammerneck");
    this.Text("Cyberbane-Name-Hammerjaw", "Hammerjaw");
    this.Text("Cyberbane-Name-Hammerback", "Hammerback");
    this.Text("Cyberbane-Name-Hammerfist", "Hammerfist");
    this.Text("Cyberbane-Name-Hammershoulder", "Hammershoulder");
    this.Text("Cyberbane-Name-Hammerknee", "Hammerknee");
    this.Text("Cyberbane-Name-Hammerskull", "Hammerskull");
    this.Text("Cyberbane-Name-Hammerhide", "Hammerhide");
    this.Text("Cyberbane-Name-Hammergut", "Hammergut");
    this.Text("Cyberbane-Name-Hammerhorn", "Hammerhorn");
    this.Text("Cyberbane-Name-Thickneck", "Thickneck");
    this.Text("Cyberbane-Name-Thickjaw", "Thickjaw");
    this.Text("Cyberbane-Name-Thickback", "Thickback");
    this.Text("Cyberbane-Name-Thickfist", "Thickfist");
    this.Text("Cyberbane-Name-Thickshoulder", "Thickshoulder");
    this.Text("Cyberbane-Name-Thickknee", "Thickknee");
    this.Text("Cyberbane-Name-Thickskull", "Thickskull");
    this.Text("Cyberbane-Name-Thickhide", "Thickhide");
    this.Text("Cyberbane-Name-Thickgut", "Thickgut");
    this.Text("Cyberbane-Name-Thickhorn", "Thickhorn");
    this.Text("Cyberbane-Name-Muleneck", "Muleneck");
    this.Text("Cyberbane-Name-Mulejaw", "Mulejaw");
    this.Text("Cyberbane-Name-Muleback", "Muleback");
    this.Text("Cyberbane-Name-Mulefist", "Mulefist");
    this.Text("Cyberbane-Name-Muleshoulder", "Muleshoulder");
    this.Text("Cyberbane-Name-Muleknee", "Muleknee");
    this.Text("Cyberbane-Name-Muleskull", "Muleskull");
    this.Text("Cyberbane-Name-Mulehide", "Mulehide");
    this.Text("Cyberbane-Name-Mulegut", "Mulegut");
    this.Text("Cyberbane-Name-Mulehorn", "Mulehorn");
    this.Text("Cyberbane-Name-Rhinoneck", "Rhinoneck");
    this.Text("Cyberbane-Name-Rhinojaw", "Rhinojaw");
    this.Text("Cyberbane-Name-Rhinoback", "Rhinoback");
    this.Text("Cyberbane-Name-Rhinofist", "Rhinofist");
    this.Text("Cyberbane-Name-Rhinoshoulder", "Rhinoshoulder");
    this.Text("Cyberbane-Name-Rhinoknee", "Rhinoknee");
    this.Text("Cyberbane-Name-Rhinoskull", "Rhinoskull");
    this.Text("Cyberbane-Name-Rhinohide", "Rhinohide");
    this.Text("Cyberbane-Name-Rhinogut", "Rhinogut");
    this.Text("Cyberbane-Name-Rhinohorn", "Rhinohorn");
    this.Text("Cyberbane-Name-Bonepicker", "Bonepicker");
    this.Text("Cyberbane-Name-Bonehook", "Bonehook");
    this.Text("Cyberbane-Name-Bonecutter", "Bonecutter");
    this.Text("Cyberbane-Name-Bonestitch", "Bonestitch");
    this.Text("Cyberbane-Name-Boneknife", "Boneknife");
    this.Text("Cyberbane-Name-Bonejar", "Bonejar");
    this.Text("Cyberbane-Name-Bonethief", "Bonethief");
    this.Text("Cyberbane-Name-Bonetongs", "Bonetongs");
    this.Text("Cyberbane-Name-Bonepeeler", "Bonepeeler");
    this.Text("Cyberbane-Name-Scrapsaw", "Scrapsaw");
    this.Text("Cyberbane-Name-Scrappicker", "Scrappicker");
    this.Text("Cyberbane-Name-Scraphook", "Scraphook");
    this.Text("Cyberbane-Name-Scrapcutter", "Scrapcutter");
    this.Text("Cyberbane-Name-Scrapstitch", "Scrapstitch");
    this.Text("Cyberbane-Name-Scrapknife", "Scrapknife");
    this.Text("Cyberbane-Name-Scrapjar", "Scrapjar");
    this.Text("Cyberbane-Name-Scrapthief", "Scrapthief");
    this.Text("Cyberbane-Name-Scraptongs", "Scraptongs");
    this.Text("Cyberbane-Name-Scrappeeler", "Scrappeeler");
    this.Text("Cyberbane-Name-Gutsaw", "Gutsaw");
    this.Text("Cyberbane-Name-Gutpicker", "Gutpicker");
    this.Text("Cyberbane-Name-Guthook", "Guthook");
    this.Text("Cyberbane-Name-Gutcutter", "Gutcutter");
    this.Text("Cyberbane-Name-Gutstitch", "Gutstitch");
    this.Text("Cyberbane-Name-Gutknife", "Gutknife");
    this.Text("Cyberbane-Name-Gutjar", "Gutjar");
    this.Text("Cyberbane-Name-Gutthief", "Gutthief");
    this.Text("Cyberbane-Name-Guttongs", "Guttongs");
    this.Text("Cyberbane-Name-Gutpeeler", "Gutpeeler");
    this.Text("Cyberbane-Name-Ragsaw", "Ragsaw");
    this.Text("Cyberbane-Name-Raghook", "Raghook");
    this.Text("Cyberbane-Name-Ragcutter", "Ragcutter");
    this.Text("Cyberbane-Name-Ragstitch", "Ragstitch");
    this.Text("Cyberbane-Name-Ragknife", "Ragknife");
    this.Text("Cyberbane-Name-Ragjar", "Ragjar");
    this.Text("Cyberbane-Name-Ragthief", "Ragthief");
    this.Text("Cyberbane-Name-Ragtongs", "Ragtongs");
    this.Text("Cyberbane-Name-Ragpeeler", "Ragpeeler");
    this.Text("Cyberbane-Name-Tinsaw", "Tinsaw");
    this.Text("Cyberbane-Name-Tinpicker", "Tinpicker");
    this.Text("Cyberbane-Name-Tinhook", "Tinhook");
    this.Text("Cyberbane-Name-Tincutter", "Tincutter");
    this.Text("Cyberbane-Name-Tinstitch", "Tinstitch");
    this.Text("Cyberbane-Name-Tinknife", "Tinknife");
    this.Text("Cyberbane-Name-Tinjar", "Tinjar");
    this.Text("Cyberbane-Name-Tinthief", "Tinthief");
    this.Text("Cyberbane-Name-Tintongs", "Tintongs");
    this.Text("Cyberbane-Name-Tinpeeler", "Tinpeeler");
    this.Text("Cyberbane-Name-Rustsaw", "Rustsaw");
    this.Text("Cyberbane-Name-Rustpicker", "Rustpicker");
    this.Text("Cyberbane-Name-Rusthook", "Rusthook");
    this.Text("Cyberbane-Name-Rustcutter", "Rustcutter");
    this.Text("Cyberbane-Name-Ruststitch", "Ruststitch");
    this.Text("Cyberbane-Name-Rustknife", "Rustknife");
    this.Text("Cyberbane-Name-Rustjar", "Rustjar");
    this.Text("Cyberbane-Name-Rustthief", "Rustthief");
    this.Text("Cyberbane-Name-Rusttongs", "Rusttongs");
    this.Text("Cyberbane-Name-Rustpeeler", "Rustpeeler");
    this.Text("Cyberbane-Name-Skinsaw", "Skinsaw");
    this.Text("Cyberbane-Name-Skinpicker", "Skinpicker");
    this.Text("Cyberbane-Name-Skinhook", "Skinhook");
    this.Text("Cyberbane-Name-Skincutter", "Skincutter");
    this.Text("Cyberbane-Name-Skinstitch", "Skinstitch");
    this.Text("Cyberbane-Name-Skinknife", "Skinknife");
    this.Text("Cyberbane-Name-Skinjar", "Skinjar");
    this.Text("Cyberbane-Name-Skinthief", "Skinthief");
    this.Text("Cyberbane-Name-Skintongs", "Skintongs");
    this.Text("Cyberbane-Name-Skinpeeler", "Skinpeeler");
    this.Text("Cyberbane-Name-Fleshsaw", "Fleshsaw");
    this.Text("Cyberbane-Name-Fleshpicker", "Fleshpicker");
    this.Text("Cyberbane-Name-Fleshhook", "Fleshhook");
    this.Text("Cyberbane-Name-Fleshcutter", "Fleshcutter");
    this.Text("Cyberbane-Name-Fleshstitch", "Fleshstitch");
    this.Text("Cyberbane-Name-Fleshknife", "Fleshknife");
    this.Text("Cyberbane-Name-Fleshjar", "Fleshjar");
    this.Text("Cyberbane-Name-Fleshthief", "Fleshthief");
    this.Text("Cyberbane-Name-Fleshtongs", "Fleshtongs");
    this.Text("Cyberbane-Name-Fleshpeeler", "Fleshpeeler");
    this.Text("Cyberbane-Name-Veinsaw", "Veinsaw");
    this.Text("Cyberbane-Name-Veinpicker", "Veinpicker");
    this.Text("Cyberbane-Name-Veinhook", "Veinhook");
    this.Text("Cyberbane-Name-Veincutter", "Veincutter");
    this.Text("Cyberbane-Name-Veinstitch", "Veinstitch");
    this.Text("Cyberbane-Name-Veinknife", "Veinknife");
    this.Text("Cyberbane-Name-Veinjar", "Veinjar");
    this.Text("Cyberbane-Name-Veinthief", "Veinthief");
    this.Text("Cyberbane-Name-Veintongs", "Veintongs");
    this.Text("Cyberbane-Name-Veinpeeler", "Veinpeeler");
    this.Text("Cyberbane-Name-Marrowsaw", "Marrowsaw");
    this.Text("Cyberbane-Name-Marrowpicker", "Marrowpicker");
    this.Text("Cyberbane-Name-Marrowhook", "Marrowhook");
    this.Text("Cyberbane-Name-Marrowcutter", "Marrowcutter");
    this.Text("Cyberbane-Name-Marrowstitch", "Marrowstitch");
    this.Text("Cyberbane-Name-Marrowknife", "Marrowknife");
    this.Text("Cyberbane-Name-Marrowjar", "Marrowjar");
    this.Text("Cyberbane-Name-Marrowthief", "Marrowthief");
    this.Text("Cyberbane-Name-Marrowtongs", "Marrowtongs");
    this.Text("Cyberbane-Name-Marrowpeeler", "Marrowpeeler");
    this.Text("Cyberbane-Name-Needlesaw", "Needlesaw");
    this.Text("Cyberbane-Name-Needlepicker", "Needlepicker");
    this.Text("Cyberbane-Name-Needlehook", "Needlehook");
    this.Text("Cyberbane-Name-Needlecutter", "Needlecutter");
    this.Text("Cyberbane-Name-Needlestitch", "Needlestitch");
    this.Text("Cyberbane-Name-Needleknife", "Needleknife");
    this.Text("Cyberbane-Name-Needlejar", "Needlejar");
    this.Text("Cyberbane-Name-Needlethief", "Needlethief");
    this.Text("Cyberbane-Name-Needletongs", "Needletongs");
    this.Text("Cyberbane-Name-Needlepeeler", "Needlepeeler");
    this.Text("Cyberbane-Name-Sinewsaw", "Sinewsaw");
    this.Text("Cyberbane-Name-Sinewpicker", "Sinewpicker");
    this.Text("Cyberbane-Name-Sinewhook", "Sinewhook");
    this.Text("Cyberbane-Name-Sinewcutter", "Sinewcutter");
    this.Text("Cyberbane-Name-Sinewstitch", "Sinewstitch");
    this.Text("Cyberbane-Name-Sinewknife", "Sinewknife");
    this.Text("Cyberbane-Name-Sinewjar", "Sinewjar");
    this.Text("Cyberbane-Name-Sinewthief", "Sinewthief");
    this.Text("Cyberbane-Name-Sinewtongs", "Sinewtongs");
    this.Text("Cyberbane-Name-Sinewpeeler", "Sinewpeeler");
    this.Text("Cyberbane-Name-Dustwind", "Dustwind");
    this.Text("Cyberbane-Name-Dustrunner", "Dustrunner");
    this.Text("Cyberbane-Name-Dustfang", "Dustfang");
    this.Text("Cyberbane-Name-Dustsnake", "Dustsnake");
    this.Text("Cyberbane-Name-Dustback", "Dustback");
    this.Text("Cyberbane-Name-Dustclaw", "Dustclaw");
    this.Text("Cyberbane-Name-Dustmouth", "Dustmouth");
    this.Text("Cyberbane-Name-Dustwalker", "Dustwalker");
    this.Text("Cyberbane-Name-Dustcrow", "Dustcrow");
    this.Text("Cyberbane-Name-Sanddevil", "Sanddevil");
    this.Text("Cyberbane-Name-Sandwind", "Sandwind");
    this.Text("Cyberbane-Name-Sandrunner", "Sandrunner");
    this.Text("Cyberbane-Name-Sandfang", "Sandfang");
    this.Text("Cyberbane-Name-Sandsnake", "Sandsnake");
    this.Text("Cyberbane-Name-Sandback", "Sandback");
    this.Text("Cyberbane-Name-Sandclaw", "Sandclaw");
    this.Text("Cyberbane-Name-Sandmouth", "Sandmouth");
    this.Text("Cyberbane-Name-Sandwalker", "Sandwalker");
    this.Text("Cyberbane-Name-Sandcrow", "Sandcrow");
    this.Text("Cyberbane-Name-Saltdevil", "Saltdevil");
    this.Text("Cyberbane-Name-Saltwind", "Saltwind");
    this.Text("Cyberbane-Name-Saltrunner", "Saltrunner");
    this.Text("Cyberbane-Name-Saltfang", "Saltfang");
    this.Text("Cyberbane-Name-Saltsnake", "Saltsnake");
    this.Text("Cyberbane-Name-Saltback", "Saltback");
    this.Text("Cyberbane-Name-Saltclaw", "Saltclaw");
    this.Text("Cyberbane-Name-Saltmouth", "Saltmouth");
    this.Text("Cyberbane-Name-Saltwalker", "Saltwalker");
    this.Text("Cyberbane-Name-Saltcrow", "Saltcrow");
    this.Text("Cyberbane-Name-Bonedevil", "Bonedevil");
    this.Text("Cyberbane-Name-Bonewind", "Bonewind");
    this.Text("Cyberbane-Name-Bonerunner", "Bonerunner");
    this.Text("Cyberbane-Name-Bonefang", "Bonefang");
    this.Text("Cyberbane-Name-Bonesnake", "Bonesnake");
    this.Text("Cyberbane-Name-Boneback", "Boneback");
    this.Text("Cyberbane-Name-Boneclaw", "Boneclaw");
    this.Text("Cyberbane-Name-Bonemouth", "Bonemouth");
    this.Text("Cyberbane-Name-Bonewalker", "Bonewalker");
    this.Text("Cyberbane-Name-Bonecrow", "Bonecrow");
    this.Text("Cyberbane-Name-Sundevil", "Sundevil");
    this.Text("Cyberbane-Name-Sunwind", "Sunwind");
    this.Text("Cyberbane-Name-Sunrunner", "Sunrunner");
    this.Text("Cyberbane-Name-Sunfang", "Sunfang");
    this.Text("Cyberbane-Name-Sunsnake", "Sunsnake");
    this.Text("Cyberbane-Name-Sunback", "Sunback");
    this.Text("Cyberbane-Name-Sunclaw", "Sunclaw");
    this.Text("Cyberbane-Name-Sunmouth", "Sunmouth");
    this.Text("Cyberbane-Name-Sunwalker", "Sunwalker");
    this.Text("Cyberbane-Name-Suncrow", "Suncrow");
    this.Text("Cyberbane-Name-Drydevil", "Drydevil");
    this.Text("Cyberbane-Name-Drywind", "Drywind");
    this.Text("Cyberbane-Name-Dryrunner", "Dryrunner");
    this.Text("Cyberbane-Name-Dryfang", "Dryfang");
    this.Text("Cyberbane-Name-Drysnake", "Drysnake");
    this.Text("Cyberbane-Name-Dryback", "Dryback");
    this.Text("Cyberbane-Name-Dryclaw", "Dryclaw");
    this.Text("Cyberbane-Name-Drymouth", "Drymouth");
    this.Text("Cyberbane-Name-Drywalker", "Drywalker");
    this.Text("Cyberbane-Name-Drycrow", "Drycrow");
    this.Text("Cyberbane-Name-Ashdevil", "Ashdevil");
    this.Text("Cyberbane-Name-Ashwind", "Ashwind");
    this.Text("Cyberbane-Name-Ashrunner", "Ashrunner");
    this.Text("Cyberbane-Name-Ashfang", "Ashfang");
    this.Text("Cyberbane-Name-Ashsnake", "Ashsnake");
    this.Text("Cyberbane-Name-Ashback", "Ashback");
    this.Text("Cyberbane-Name-Ashclaw", "Ashclaw");
    this.Text("Cyberbane-Name-Ashmouth", "Ashmouth");
    this.Text("Cyberbane-Name-Ashwalker", "Ashwalker");
    this.Text("Cyberbane-Name-Ashcrow", "Ashcrow");
    this.Text("Cyberbane-Name-Thorndevil", "Thorndevil");
    this.Text("Cyberbane-Name-Thornwind", "Thornwind");
    this.Text("Cyberbane-Name-Thornrunner", "Thornrunner");
    this.Text("Cyberbane-Name-Thornfang", "Thornfang");
    this.Text("Cyberbane-Name-Thornsnake", "Thornsnake");
    this.Text("Cyberbane-Name-Thornback", "Thornback");
    this.Text("Cyberbane-Name-Thornclaw", "Thornclaw");
    this.Text("Cyberbane-Name-Thornmouth", "Thornmouth");
    this.Text("Cyberbane-Name-Thornwalker", "Thornwalker");
    this.Text("Cyberbane-Name-Thorncrow", "Thorncrow");
    this.Text("Cyberbane-Name-Flintdevil", "Flintdevil");
    this.Text("Cyberbane-Name-Flintwind", "Flintwind");
    this.Text("Cyberbane-Name-Flintrunner", "Flintrunner");
    this.Text("Cyberbane-Name-Flintfang", "Flintfang");
    this.Text("Cyberbane-Name-Flintsnake", "Flintsnake");
    this.Text("Cyberbane-Name-Flintback", "Flintback");
    this.Text("Cyberbane-Name-Flintclaw", "Flintclaw");
    this.Text("Cyberbane-Name-Flintmouth", "Flintmouth");
    this.Text("Cyberbane-Name-Flintwalker", "Flintwalker");
    this.Text("Cyberbane-Name-Flintcrow", "Flintcrow");
    this.Text("Cyberbane-Name-Rattledevil", "Rattledevil");
    this.Text("Cyberbane-Name-Rattlewind", "Rattlewind");
    this.Text("Cyberbane-Name-Rattlerunner", "Rattlerunner");
    this.Text("Cyberbane-Name-Rattlefang", "Rattlefang");
    this.Text("Cyberbane-Name-Rattlesnake", "Rattlesnake");
    this.Text("Cyberbane-Name-Rattleback", "Rattleback");
    this.Text("Cyberbane-Name-Rattleclaw", "Rattleclaw");
    this.Text("Cyberbane-Name-Rattlemouth", "Rattlemouth");
    this.Text("Cyberbane-Name-Rattlewalker", "Rattlewalker");
    this.Text("Cyberbane-Name-Rattlecrow", "Rattlecrow");
    this.Text("Cyberbane-Name-Burndevil", "Burndevil");
    this.Text("Cyberbane-Name-Burnwind", "Burnwind");
    this.Text("Cyberbane-Name-Burnrunner", "Burnrunner");
    this.Text("Cyberbane-Name-Burnfang", "Burnfang");
    this.Text("Cyberbane-Name-Burnsnake", "Burnsnake");
    this.Text("Cyberbane-Name-Burnback", "Burnback");
    this.Text("Cyberbane-Name-Burnclaw", "Burnclaw");
    this.Text("Cyberbane-Name-Burnmouth", "Burnmouth");
    this.Text("Cyberbane-Name-Burnwalker", "Burnwalker");
    this.Text("Cyberbane-Name-Burncrow", "Burncrow");
    this.Text("Cyberbane-Name-Scorchdevil", "Scorchdevil");
    this.Text("Cyberbane-Name-Scorchwind", "Scorchwind");
    this.Text("Cyberbane-Name-Scorchrunner", "Scorchrunner");
    this.Text("Cyberbane-Name-Scorchfang", "Scorchfang");
    this.Text("Cyberbane-Name-Scorchsnake", "Scorchsnake");
    this.Text("Cyberbane-Name-Scorchback", "Scorchback");
    this.Text("Cyberbane-Name-Scorchclaw", "Scorchclaw");
    this.Text("Cyberbane-Name-Scorchmouth", "Scorchmouth");
    this.Text("Cyberbane-Name-Scorchwalker", "Scorchwalker");
    this.Text("Cyberbane-Name-Scorchcrow", "Scorchcrow");
    this.Text("Cyberbane-Name-Lugnut", "Lugnut");
    this.Text("Cyberbane-Name-Rebar", "Rebar");
    this.Text("Cyberbane-Name-Crowbar", "Crowbar");
    this.Text("Cyberbane-Name-Gasket", "Gasket");
    this.Text("Cyberbane-Name-Ratchet", "Ratchet");
    this.Text("Cyberbane-Name-Sprocket", "Sprocket");
    this.Text("Cyberbane-Name-Copperwire", "Copperwire");
    this.Text("Cyberbane-Name-Pliers", "Pliers");
    this.Text("Cyberbane-Name-Rivet", "Rivet");
    this.Text("Cyberbane-Name-Tinker", "Tinker");
    this.Text("Cyberbane-Name-Hubcap", "Hubcap");
    this.Text("Cyberbane-Name-Flux", "Flux");
    this.Text("Cyberbane-Name-Axle", "Axle");
    this.Text("Cyberbane-Name-Slagheap", "Slagheap");
    this.Text("Cyberbane-Name-Spanner", "Spanner");
    this.Text("Cyberbane-Name-Bracket", "Bracket");
    this.Text("Cyberbane-Name-Torque", "Torque");
    this.Text("Cyberbane-Name-Dross", "Dross");
    this.Text("Cyberbane-Name-Filament", "Filament");
    this.Text("Cyberbane-Name-Washer", "Washer");
    this.Text("Cyberbane-Name-Coil", "Coil");
    this.Text("Cyberbane-Name-BoltCutter", "Bolt Cutter");
    this.Text("Cyberbane-Name-Pry", "Pry");
    this.Text("Cyberbane-Name-Coppernut", "Coppernut");
    this.Text("Cyberbane-Name-Copperhand", "Copperhand");
    this.Text("Cyberbane-Name-Copperrat", "Copperrat");
    this.Text("Cyberbane-Name-Copperhead", "Copperhead");
    this.Text("Cyberbane-Name-Coppertooth", "Coppertooth");
    this.Text("Cyberbane-Name-Copperknuckle", "Copperknuckle");
    this.Text("Cyberbane-Name-Coppereye", "Coppereye");
    this.Text("Cyberbane-Name-Copperpocket", "Copperpocket");
    this.Text("Cyberbane-Name-Copperboot", "Copperboot");
    this.Text("Cyberbane-Name-Copperneck", "Copperneck");
    this.Text("Cyberbane-Name-Lughand", "Lughand");
    this.Text("Cyberbane-Name-Lugrat", "Lugrat");
    this.Text("Cyberbane-Name-Lughead", "Lughead");
    this.Text("Cyberbane-Name-Lugtooth", "Lugtooth");
    this.Text("Cyberbane-Name-Lugknuckle", "Lugknuckle");
    this.Text("Cyberbane-Name-Lugeye", "Lugeye");
    this.Text("Cyberbane-Name-Lugpocket", "Lugpocket");
    this.Text("Cyberbane-Name-Lugboot", "Lugboot");
    this.Text("Cyberbane-Name-Lugneck", "Lugneck");
    this.Text("Cyberbane-Name-Cranknut", "Cranknut");
    this.Text("Cyberbane-Name-Crankhand", "Crankhand");
    this.Text("Cyberbane-Name-Crankrat", "Crankrat");
    this.Text("Cyberbane-Name-Crankhead", "Crankhead");
    this.Text("Cyberbane-Name-Cranktooth", "Cranktooth");
    this.Text("Cyberbane-Name-Crankknuckle", "Crankknuckle");
    this.Text("Cyberbane-Name-Crankeye", "Crankeye");
    this.Text("Cyberbane-Name-Crankpocket", "Crankpocket");
    this.Text("Cyberbane-Name-Crankboot", "Crankboot");
    this.Text("Cyberbane-Name-Crankneck", "Crankneck");
    this.Text("Cyberbane-Name-Cognut", "Cognut");
    this.Text("Cyberbane-Name-Coghand", "Coghand");
    this.Text("Cyberbane-Name-Cograt", "Cograt");
    this.Text("Cyberbane-Name-Coghead", "Coghead");
    this.Text("Cyberbane-Name-Cogtooth", "Cogtooth");
    this.Text("Cyberbane-Name-Cogknuckle", "Cogknuckle");
    this.Text("Cyberbane-Name-Cogeye", "Cogeye");
    this.Text("Cyberbane-Name-Cogpocket", "Cogpocket");
    this.Text("Cyberbane-Name-Cogboot", "Cogboot");
    this.Text("Cyberbane-Name-Cogneck", "Cogneck");
    this.Text("Cyberbane-Name-Brassnut", "Brassnut");
    this.Text("Cyberbane-Name-Brasshand", "Brasshand");
    this.Text("Cyberbane-Name-Brassrat", "Brassrat");
    this.Text("Cyberbane-Name-Brasshead", "Brasshead");
    this.Text("Cyberbane-Name-Brasstooth", "Brasstooth");
    this.Text("Cyberbane-Name-Brassknuckle", "Brassknuckle");
    this.Text("Cyberbane-Name-Brasseye", "Brasseye");
    this.Text("Cyberbane-Name-Brasspocket", "Brasspocket");
    this.Text("Cyberbane-Name-Brassboot", "Brassboot");
    this.Text("Cyberbane-Name-Brassneck", "Brassneck");
    this.Text("Cyberbane-Name-Tarnut", "Tarnut");
    this.Text("Cyberbane-Name-Tarhand", "Tarhand");
    this.Text("Cyberbane-Name-Tarrat", "Tarrat");
    this.Text("Cyberbane-Name-Tarhead", "Tarhead");
    this.Text("Cyberbane-Name-Tartooth", "Tartooth");
    this.Text("Cyberbane-Name-Tarknuckle", "Tarknuckle");
    this.Text("Cyberbane-Name-Tareye", "Tareye");
    this.Text("Cyberbane-Name-Tarpocket", "Tarpocket");
    this.Text("Cyberbane-Name-Tarboot", "Tarboot");
    this.Text("Cyberbane-Name-Tarneck", "Tarneck");
    this.Text("Cyberbane-Name-Greasenut", "Greasenut");
    this.Text("Cyberbane-Name-Greasehand", "Greasehand");
    this.Text("Cyberbane-Name-Greaserat", "Greaserat");
    this.Text("Cyberbane-Name-Greasehead", "Greasehead");
    this.Text("Cyberbane-Name-Greasetooth", "Greasetooth");
    this.Text("Cyberbane-Name-Greaseknuckle", "Greaseknuckle");
    this.Text("Cyberbane-Name-Greaseeye", "Greaseeye");
    this.Text("Cyberbane-Name-Greasepocket", "Greasepocket");
    this.Text("Cyberbane-Name-Greaseboot", "Greaseboot");
    this.Text("Cyberbane-Name-Greaseneck", "Greaseneck");
    this.Text("Cyberbane-Name-Pipenut", "Pipenut");
    this.Text("Cyberbane-Name-Pipehand", "Pipehand");
    this.Text("Cyberbane-Name-Piperat", "Piperat");
    this.Text("Cyberbane-Name-Pipehead", "Pipehead");
    this.Text("Cyberbane-Name-Pipetooth", "Pipetooth");
    this.Text("Cyberbane-Name-Pipeknuckle", "Pipeknuckle");
    this.Text("Cyberbane-Name-Pipeeye", "Pipeeye");
    this.Text("Cyberbane-Name-Pipepocket", "Pipepocket");
    this.Text("Cyberbane-Name-Pipeboot", "Pipeboot");
    this.Text("Cyberbane-Name-Pipeneck", "Pipeneck");
    this.Text("Cyberbane-Name-Slugnut", "Slugnut");
    this.Text("Cyberbane-Name-Slughand", "Slughand");
    this.Text("Cyberbane-Name-Slugrat", "Slugrat");
    this.Text("Cyberbane-Name-Slughead", "Slughead");
    this.Text("Cyberbane-Name-Slugtooth", "Slugtooth");
    this.Text("Cyberbane-Name-Slugknuckle", "Slugknuckle");
    this.Text("Cyberbane-Name-Slugeye", "Slugeye");
    this.Text("Cyberbane-Name-Slugpocket", "Slugpocket");
    this.Text("Cyberbane-Name-Slugboot", "Slugboot");
    this.Text("Cyberbane-Name-Slugneck", "Slugneck");
    this.Text("Cyberbane-Name-Wrenchnut", "Wrenchnut");
    this.Text("Cyberbane-Name-Wrenchhand", "Wrenchhand");
    this.Text("Cyberbane-Name-Wrenchrat", "Wrenchrat");
    this.Text("Cyberbane-Name-Wrenchhead", "Wrenchhead");
    this.Text("Cyberbane-Name-Wrenchtooth", "Wrenchtooth");
    this.Text("Cyberbane-Name-Wrenchknuckle", "Wrenchknuckle");
    this.Text("Cyberbane-Name-Wrencheye", "Wrencheye");
    this.Text("Cyberbane-Name-Wrenchpocket", "Wrenchpocket");
    this.Text("Cyberbane-Name-Wrenchboot", "Wrenchboot");
    this.Text("Cyberbane-Name-Wrenchneck", "Wrenchneck");
    this.Text("Cyberbane-Name-Nickelnut", "Nickelnut");
    this.Text("Cyberbane-Name-Nickelhand", "Nickelhand");
    this.Text("Cyberbane-Name-Nickelrat", "Nickelrat");
    this.Text("Cyberbane-Name-Nickelhead", "Nickelhead");
    this.Text("Cyberbane-Name-Nickeltooth", "Nickeltooth");
    this.Text("Cyberbane-Name-Nickelknuckle", "Nickelknuckle");
    this.Text("Cyberbane-Name-Nickeleye", "Nickeleye");
    this.Text("Cyberbane-Name-Nickelpocket", "Nickelpocket");
    this.Text("Cyberbane-Name-Nickelboot", "Nickelboot");
    this.Text("Cyberbane-Name-Nickelneck", "Nickelneck");
    this.Text("Cyberbane-Name-Dentnut", "Dentnut");
    this.Text("Cyberbane-Name-Denthand", "Denthand");
    this.Text("Cyberbane-Name-Dentrat", "Dentrat");
    this.Text("Cyberbane-Name-Denthead", "Denthead");
    this.Text("Cyberbane-Name-Denttooth", "Denttooth");
    this.Text("Cyberbane-Name-Dentknuckle", "Dentknuckle");
    this.Text("Cyberbane-Name-Denteye", "Denteye");
    this.Text("Cyberbane-Name-Dentpocket", "Dentpocket");
    this.Text("Cyberbane-Name-Dentboot", "Dentboot");
    this.Text("Cyberbane-Name-Dentneck", "Dentneck");
    this.Text("Cyberbane-Name-Nomad", "Nomad");
    this.Text("Cyberbane-Name-Stray", "Stray");
    this.Text("Cyberbane-Name-Shade", "Shade");
    this.Text("Cyberbane-Name-Quill", "Quill");
    this.Text("Cyberbane-Name-Bishop", "Bishop");
    this.Text("Cyberbane-Name-Crow", "Crow");
    this.Text("Cyberbane-Name-Vance", "Vance");
  }

  // ---- A district shared with a friendly gang (Model/Pacts.reds) ---------------------------------------------------------
  protected func DefinePacts() -> Void {
    // The gang's boss offers it, by text. {0} the district, {1} the crew's share in percent, {2} one of the two sentences
    // under these
    this.Text("Cyberbane-Pact-Offer1", "Your crew's big enough to talk business. Help us hold {0} and {1}% of it is yours. {2} In or out?");
    this.Text("Cyberbane-Pact-Offer2", "Been thinking about {0}. Your people and mine, side by side, {1}% for your crew. {2} What do you say?");
    // {0} who turns on V for it, a list
    this.Text("Cyberbane-Pact-OfferWar", "It means war with {0}.");
    this.Text("Cyberbane-Pact-OfferQuiet", "Nobody's left to argue about it.");
    // V's two answers, and the boss to the second
    this.Text("Cyberbane-Pact-SayYes", "Deal.");
    this.Text("Cyberbane-Pact-SayNotNow", "Not now.");
    this.Text("Cyberbane-Pact-NotNowReply", "No rush. The offer stands whenever you want it.");
    // The boss once V has agreed. {0} who turns on V, a list
    this.Text("Cyberbane-Pact-AgreedWar", "Good. That puts you against {0}, with us next to you. One at a time. Give the orders and we'll show up.");
    // {0} the district
    this.Text("Cyberbane-Pact-AgreedQuiet", "Good. From today we run {0} together.");
    // The boss when it cannot be done. {0} one of the reasons under this
    this.Text("Cyberbane-Pact-NotLikeThis", "Can't be done right now: {0}.");
    // Why not, the end of a sentence: no capital, no full stop. {0} a gang
    this.Text("Cyberbane-Pact-WhyTaken", "you already have a deal on it with {0}");
    this.Text("Cyberbane-Pact-WhyFixed", "{0} hold all of it");
    this.Text("Cyberbane-Pact-WhyYours", "your crew already holds it");
    this.Text("Cyberbane-Pact-WhyPlacideFirst", "your business with Placide has to be settled first");
    this.Text("Cyberbane-Pact-WhyNetWatch", "they haven't forgotten how it ended between you and Placide");
    this.Text("Cyberbane-Pact-WhyFriend", "it would mean turning on {0}, and you have a deal with them");
    this.Text("Cyberbane-Pact-WhyPeace", "{0} are set to leave you alone, so there is nobody to fight for it");
    // {0} how much the crew has to count for, {1} how much it does now, both out of 100
    this.Text("Cyberbane-Pact-WhySmall", "your crew has to count for more on the street, {0} of 100, and it is at {1}");
    this.Text("Cyberbane-Pact-WhyCold", "you and us aren't that close any more");
    // It is won. The boss: {0} the district, {1} the crew's share in percent
    this.Text("Cyberbane-Pact-SharedBoss", "That was the last of them. We hold {0} together now, and {1}% of it is yours. Somebody comes for it, I'll text you.");
    // The crew: {0} the district, {1} the gang, {2} the crew's share in percent
    this.Text("Cyberbane-Pact-SharedCrew", "We share {0} with {1} from now on. Our cut's {2}%, and it goes into the crew fund every day.");
    // The crew, once a day. {0} eddies, {1} the districts, a list
    this.Text("Cyberbane-Pact-CutIsIn", "Our cut is in: {0} eddies from {1}. It's in the crew fund.");
    // It is over, the boss each time. {0} the district
    this.Text("Cyberbane-Pact-OverByV", "So that's what your word's worth. Keep your people out of {0}.");
    this.Text("Cyberbane-Pact-OverTurned", "After what you did? There's no deal. Not on {0}, not on anything.");
    this.Text("Cyberbane-Pact-OverLost", "You lost it for both of us. The deal on {0} is off.");
    this.Text("Cyberbane-Pact-OverWalked", "You pull us into a war and walk off halfway? Forget about {0}.");
    this.Text("Cyberbane-Pact-OverLetDown", "You let us bleed alone once too often. From now on we keep {0} for ourselves.");
    // And when it is nobody's doing, the crew. {0} the district, {1} the gang
    this.Text("Cyberbane-Pact-OverQuiet", "The deal on {0} with {1} is off. Nobody's fault, it just doesn't stand any more.");
    // Somebody comes for it and the boss asks for help. {0} the gang that is coming, {1} the district, {2} the hour
    this.Text("Cyberbane-Pact-Help1", "{0} are coming for {1} around {2}. We could use you there.");
    this.Text("Cyberbane-Pact-Help2", "{0} want their piece of {1}. They'll be here around {2}. You coming?");
    // V's three answers
    this.Text("Cyberbane-Pact-HelpGo", "I'm coming.");
    this.Text("Cyberbane-Pact-HelpSend", "I'll send my people.");
    this.Text("Cyberbane-Pact-HelpNo", "You're on your own.");
    // The boss to each of them. {0} the district, {1} the hour
    this.Text("Cyberbane-Pact-HelpGoReply", "Good. In {0}, around {1}. Don't be late.");
    this.Text("Cyberbane-Pact-HelpSendReply", "That'll do. We'll look after them.");
    this.Text("Cyberbane-Pact-HelpNoReply", "Right. We'll remember that.");
    // The crew, when V sends them. {0} who goes, names, {1} the district
    this.Text("Cyberbane-Pact-HelpOnTheWay", "On the way to {1}: {0}. You'll hear from us when it's over.");
    this.Text("Cyberbane-Pact-HelpNobodyFree", "There's nobody free to send. It's you or nobody.");
    // The button that passes the time until then. {0} the gang that is coming, {1} the district
    this.Text("Cyberbane-Pact-SkipHelp", "{0} come for {1}");
    // On the map: {0} the gang that is coming, {1} the district
    this.Text("Cyberbane-Pact-HelpPin", "{0} coming for {1}");
    this.Text("Cyberbane-Pact-HelpPinDesc", "You share these streets. Be here to hold them.");
    // Held. The crew, when they were sent: {0} the district, {1} the gang that came
    this.Text("Cyberbane-Pact-HeldCrew", "We held {0}. {1} won't be back for a while.");
    // The boss: {0} the district
    this.Text("Cyberbane-Pact-Held1", "We held. Nobody takes {0} off us while you're around.");
    this.Text("Cyberbane-Pact-Held2", "They ran. You did right by us in {0}, and people saw it.");
    // Lost. The crew, when they were sent: {0} the district, {1} the gang that came
    this.Text("Cyberbane-Pact-LostCrew", "They broke us in {0}. {1} are standing on some of it now. Everybody made it home.");
    // The boss: when V or the crew was there, when V said they would come and never did, and when nobody came. {0} the
    // district
    this.Text("Cyberbane-Pact-LostTogether", "We lost ground in {0}, but you stood with us. We take it back next time.");
    this.Text("Cyberbane-Pact-LostPromised", "You said you'd be there. We lost ground in {0} waiting for you.");
    this.Text("Cyberbane-Pact-LostAlone", "We stood alone in {0} and lost ground. Next time, show up.");
    // The gang's page on the Hub. {0} the district, {1} one of the reasons above
    this.Text("Cyberbane-Pact-HubClosed", "Sharing {0} is off the table: {1}.");
    // {0} the district, {1} the crew's share in percent
    this.Text("Cyberbane-Pact-HubOpen", "They would share {0} with your crew, {1}% of it yours.");
    // {0} another gang that keeps some of it, {1} how much in percent
    this.Text("Cyberbane-Pact-HubThird", "{0} keep {1}% of it.");
    // {0} who turns on V for it, a list
    this.Text("Cyberbane-Pact-HubWar", "It means war with {0}.");
    this.Text("Cyberbane-Pact-HubNoWar", "Nobody stands in the way.");
    // {0} the district, {1} the crew's share in percent, {2} the gangs still to beat, a list
    this.Text("Cyberbane-Pact-HubFighting", "You are taking {0} together, {1}% of it for your crew. Still in the way: {2}.");
    // {0} the district, {1} the crew's share in percent
    this.Text("Cyberbane-Pact-HubShared", "You share {0}: {1}% is your crew's, paid every day.");
    // {0} percent
    this.Text("Cyberbane-Pact-HubSlipping", "{0}% of the ground is lost until you hold it again.");
    // {0} the gang that is coming, {1} the hour
    this.Text("Cyberbane-Pact-HubHelp", "{0} come for it around {1}: be there, or send your crew.");
    this.Text("Cyberbane-Pact-HubHelpSent", "Your crew went to hold it.");
    // Its buttons, and what each does. {0} the district
    this.Text("Cyberbane-Pact-HubClaim", "Share {0}");
    this.Text("Cyberbane-Pact-HubClaimConfirm", "Click again to agree");
    this.Text("Cyberbane-Pact-HubAsked", "Agreeing (click to take it back)");
    this.Text("Cyberbane-Pact-HubHelpClaim", "Your crew and theirs take the district together and split it. Whoever stands in the way turns on you.");
    this.Text("Cyberbane-Pact-HubEnd", "End the deal on {0}");
    this.Text("Cyberbane-Pact-HubEndConfirm", "Click again to end it");
    this.Text("Cyberbane-Pact-HubEnding", "Ending it (click to take it back)");
    this.Text("Cyberbane-Pact-HubHelpEnd", "They keep the district for themselves and think a lot less of you.");
    this.Text("Cyberbane-Pact-HubSend", "Send your crew to {0}");
    this.Text("Cyberbane-Pact-HubSending", "Sending them (click to take it back)");
    this.Text("Cyberbane-Pact-HubHelpSend", "Your best free people go and hold it. They can win, lose or come back hurt.");
    // A district on the Hub's map. {0} the gang V's crew is with, {1} the gangs still to beat, a list
    this.Text("Cyberbane-Pact-MapFighting", "Your crew and {0} are taking it together. Still in the way: {1}.");
    // {0} the gang, {1} the crew's share in percent
    this.Text("Cyberbane-Pact-MapShared", "Shared with {0}: {1}% is your crew's.");
    // What is going on right now, on the first page. {0} the gang asking for help, {1} the district, {2} the hour
    this.Text("Cyberbane-Pact-NowHelp", "{0} need you in {1} around {2}.");
    // History, with the district and the time beside it. {0} the gang V's crew shares it with
    this.Text("Cyberbane-Pact-LogAgreed", "{0} and your crew agreed to share the district");
    this.Text("Cyberbane-Pact-LogShared", "{0} share the district with your crew now");
    this.Text("Cyberbane-Pact-LogOver", "{0} and your crew no longer share the district");
    // {0} the gang that came for it
    this.Text("Cyberbane-Pact-LogHeld", "{0} came for the district your crew shares and were beaten back");
    this.Text("Cyberbane-Pact-LogLost", "{0} took ground in the district your crew shares");
  }

  // ---- The crew at war, and the crew's streets (Reactions/CrewWar.reds, Model/CrewTurf.reds) ---------------
  protected func DefineCrewWar() -> Void {
    // The crew's name in a sentence and on its own, when V has not named it
    this.Text("Cyberbane-CrewTurf-YourCrew", "your crew");
    this.Text("Cyberbane-CrewTurf-YourCrewName", "Your crew");
    // How much the crew counts for, a word for the Crew page
    this.Text("Cyberbane-CrewTurf-WeightFeared", "feared");
    this.Text("Cyberbane-CrewTurf-WeightKnown", "known on every corner");
    this.Text("Cyberbane-CrewTurf-WeightNoticed", "noticed");
    this.Text("Cyberbane-CrewTurf-WeightNobody", "nobody yet");
    // {0} the word above, {1} 0-100
    this.Text("Cyberbane-CrewTurf-PowerLine", "On the street your crew is {0} ({1} of 100).\n");
    // {0} the districts, a list
    this.Text("Cyberbane-CrewTurf-HoldsLine", "Its streets: {0}.\n");
    // The group chat. {0} eddies, {1} the districts
    this.Text("Cyberbane-CrewTurf-TaxIsIn", "Street tax is in: {0} eddies from {1}. It's in the crew fund.");
    // {0} the gang, {1} the district
    this.Text("Cyberbane-CrewTurf-HitOurCorners", "{0} came at our corners in {1} last night. We held, but they'll keep coming. Hurt them and they'll think twice.");
    // {0} the district, {1} the gang that lost it
    this.Text("Cyberbane-CrewTurf-DistrictIsOurs", "{0} is ours. {1} couldn't hold it. Corners, rent, the lot.");
    // {0} the district, {1} the gang that took it
    this.Text("Cyberbane-CrewTurf-DistrictLost", "We lost {0}. {1} pushed us out. We'll get it back.");
    // The street. {0} the crew, {1} the gang that lost it, {2} the district
    this.Text("Cyberbane-CrewTurf-StreetSaysCrewTookIt", "{0} have pushed {1} out of {2}. New faces on every corner, and they all answer to you.");
    // Somebody asked "who runs these streets" in a district V's crew holds. {0} the crew
    this.Text("Cyberbane-CrewTurf-RunItNowYours", "{0} run it now. Your people. Everybody knows.");
    this.Text("Cyberbane-CrewTurf-YourPeopleRunIt", "You're asking me? {0} do. Your own, right?");
    this.Text("Cyberbane-CrewTurf-YouDoYouKnowThat", "You do. You know that. Everybody here pays your people now.");
    // Who can go to war, and why not. {0} a rank
    this.Text("Cyberbane-CrewWar-NeedsRank", "needs {0}");
    this.Text("Cyberbane-CrewWar-WithYou", "with you now");
    this.Text("Cyberbane-CrewWar-Sparring", "sparring with you");
    this.Text("Cyberbane-CrewWar-NotForYou", "won't go to war for you");
    // The odds, in a word
    this.Text("Cyberbane-CrewWar-OddsWalkIt", "they'll walk it");
    this.Text("Cyberbane-CrewWar-OddsShouldWin", "they should win");
    this.Text("Cyberbane-CrewWar-OddsEven", "an even fight");
    this.Text("Cyberbane-CrewWar-OddsLong", "long odds");
    this.Text("Cyberbane-CrewWar-OddsSuicide", "suicide");
    // Between the last two names in a list: "Ryo, Kai and Mina"
    this.Text("Cyberbane-CrewWar-And", " and ");
    // How it's going, the group chat. {0} the district, {1} the gang
    this.Text("Cyberbane-CrewWar-NightOneGood", "First night in {0}: hit three of their corners before {1} knew we were there. Going well.");
    this.Text("Cyberbane-CrewWar-NightOneEven", "First night in {0}: we hit {1}, they hit back. Nobody's giving an inch.");
    this.Text("Cyberbane-CrewWar-NightOneBad", "First night in {0}: {1} were ready for us. We're hurting. Still in it.");
    // {0} the gang
    this.Text("Cyberbane-CrewWar-NightTwoGood", "{0} are pulling back off their own corners. Couple more hours.");
    this.Text("Cyberbane-CrewWar-NightTwoEven", "Back and forth all night. Could go either way.");
    this.Text("Cyberbane-CrewWar-NightTwoBad", "This is going wrong. If we come home, it won't be all of us.");
    // How it ended. {0} the gang, {1} the district, {2} eddies into the kitty
    this.Text("Cyberbane-CrewWar-ResultDecisive", "It's over. We broke {0} in {1}, clean. Their corners are ours, and {2} eddies of their money is in the crew fund.");
    this.Text("Cyberbane-CrewWar-ResultWon", "We won. {0} gave up ground in {1}, and paid for it: {2} eddies in the crew fund.");
    // {0} the gang, {1} the district
    this.Text("Cyberbane-CrewWar-ResultStalemate", "Nobody won in {1}. {0} are bleeding, so are we. We're coming home.");
    this.Text("Cyberbane-CrewWar-ResultLost", "We lost. {0} held {1} and threw us out. We'll be a while patching up.");
    this.Text("Cyberbane-CrewWar-ResultRouted", "They slaughtered us in {1}. {0} were waiting. Whoever's left is coming home.");
    // {0} the gang ("the Mox"), {1} hours
    this.Text("Cyberbane-CrewWar-Hurt", "{0} took hits. Out for about {1} hours.");
    // {0} a first name
    this.Text("Cyberbane-CrewWar-Carried", "{0} carried it. Ask anybody who was there.");
    this.Text("Cyberbane-CrewWar-YouWereThere", "And everybody saw you out on their streets with us. It made the difference.");
    this.Text("Cyberbane-CrewWar-VJoined", "Saw that. You're in this war with us now. Every one of theirs you put down counts.");
    // {0} a count
    this.Text("Cyberbane-CrewWar-VKills", "That's {0} of theirs you've put down. They're feeling it.");
    // {0} a gang
    this.Text("Cyberbane-CrewWar-YouAreOnTheirStreets", "You're on {0} ground, where our war is. We're close. Call us if you want us there.");
    // The spoils. {0} the gang's ("the Valentinos'"), {1} the place, {2} the district
    this.Text("Cyberbane-CrewWar-ChestLeft", "Got {0} war chest out before they could move it. It's waiting for you by {1} in {2}. It's on your map.");
    // A note when V gets there. {0} the gang's
    this.Text("Cyberbane-CrewWar-ChestFound", "{0} war chest, right where your crew left it. Go through it.");
    this.Text("Cyberbane-CrewWar-ChestKept", "you went through {0} war chest. Anything worth having is in your inventory.");
    // {0} the gang, {1} how many, {2} the district
    this.Text("Cyberbane-CrewWar-StashesMarked", "One of {0} talked to save his skin: {1} hidden stashes in {2} nobody's emptied yet. They're on your map.");
    // {0} the Rival, {1} where
    this.Text("Cyberbane-CrewWar-TongueLoosened", "And somebody talked about {0}: last seen {1}. It's yours if you want it.");
    // A broker, after a decisive win. {0} the gang, {1} the solo's name, {2} their seat, {3} the price
    this.Text("Cyberbane-CrewWar-Defector", "After what your crew did to {0}, one of theirs walked. {1}, a {2}. Wants in with you, cheap: {3} eddies.");
    // Map pins. {0} the gang's (no article), {1} how long ago
    this.Text("Cyberbane-CrewWar-ChestPinTitle", "{0} war chest");
    this.Text("Cyberbane-CrewWar-ChestPinDesc", "What {0} kept for a war, taken by your crew {1}. Go and get it.");
    this.Text("Cyberbane-CrewWar-StashPinTitle", "Hidden stash");
    this.Text("Cyberbane-CrewWar-StashPinDesc", "Your crew got it out of a beaten gang {0}: something's hidden here, and nobody has found it yet.");
    // The Crew page
    this.Text("Cyberbane-CrewWar-GoToWar", "Go to war");
    this.Text("Cyberbane-CrewWar-OneWarOn", "a war under way");
    // {0} how many
    this.Text("Cyberbane-CrewWar-WarsOn", "{0} wars under way");
    // {0} what they weigh
    this.Text("Cyberbane-CrewWar-TheyWeigh", "they weigh {0}");
    this.Text("Cyberbane-CrewWar-Going", "going");
    this.Text("Cyberbane-CrewWar-ClickToSend", "click to send them");
    // {0} a rank
    this.Text("Cyberbane-CrewWar-PartyNeedsLeader", "To send them without you, somebody has to lead it: a {0} or better.\n");
    // A note. {0} the gang
    // More of what the street says most (Narrative/Whispers.reds).
    this.Text("Cyberbane-Whispers-FixersCallThatOneFirst", "Fixers call 'em first. Everyone else gets scraps.");
    this.Text("Cyberbane-Whispers-NeverSeenThemRattled", "Never seen 'em rattled. Not once.");
    this.Text("Cyberbane-Whispers-FinishWhatTheyStart", "Word is they finish what they start. Don't see that much.");
    this.Text("Cyberbane-Whispers-WantItDoneRight", "Want it done right? There you go.");
    this.Text("Cyberbane-Whispers-SmileWhileYouCan", "Smile while you can, merc.");
    this.Text("Cyberbane-Whispers-SomebodyCollectsOnYou", "Somebody's gonna collect on you one day. Hope I'm there.");
    this.Text("Cyberbane-Whispers-LongMemoriesShortTempers", "Walk faster. People round here hold grudges.");
    this.Text("Cyberbane-Whispers-AllTheStreetsYouPickedOurs", "Whole city to walk around in, and you pick our street.");
    this.Text("Cyberbane-Whispers-DontMakeEyeContact", "Don't make eye contact. I mean it.");
    this.Text("Cyberbane-Whispers-CrossTheStreetDontRun", "Cross the street. Don't run, just cross.");
    this.Text("Cyberbane-Whispers-TheOneFromTheFeeds", "That's the one from the feeds. Act normal.");
    this.Text("Cyberbane-Whispers-NobodySawAnything", "We didn't see anything. Right? Right.");
    // One more for each district
    this.Text("Cyberbane-Whispers-WatsonSeenWorse", "Watson's seen worse. Not much worse, but worse.");
    this.Text("Cyberbane-Whispers-WestbrookNicerClothes", "Trouble dresses nicer up here. Still trouble.");
    this.Text("Cyberbane-Whispers-CorpoPlazaCorpoRules", "City Center. Cameras on every corner. Smile.");
    this.Text("Cyberbane-Whispers-HeywoodLooksAfterItsOwn", "Heywood looks after its own. You're not ours.");
    this.Text("Cyberbane-Whispers-SantoDomingoDoubleShifts", "People down here pull double shifts. We don't need your trouble on top.");
    this.Text("Cyberbane-Whispers-PacificaDisappear", "People come to Pacifica to disappear. Some get help.");
    this.Text("Cyberbane-Whispers-DogtownWhoOwnsYou", "Everybody in Dogtown belongs to somebody. Who do you belong to?");
    this.Text("Cyberbane-Whispers-BadlandsSunCooks", "Nobody out here cares who you are. Sun cooks everybody the same.");
    this.Text("Cyberbane-Whispers-WestbrookWrongSide", "Folks up here don't look twice at anybody. They're looking twice at that one.");
    this.Text("Cyberbane-Whispers-CityCenterSuits", "Suits cross the street when that one walks by. Never seen 'em do that.");
    this.Text("Cyberbane-Whispers-BusyDayForThatOne", "Busy day for that one. Glad it wasn't us.");
    // A Rival on V's trail, said to V by one of the Rival's own gang. {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingTrailTheirs1", "{0}'s been asking where you sleep. Thought you should know.");
    // {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingTrailTheirs2", "We've all got your picture. {0}'s orders.");
    // {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingTrailTheirs3", "{0} wants you for themselves. The rest of us just watch.");
    // The Rival is close now, said by one of their gang. {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingCloseTheirs1", "{0}'s close. Real close. I wouldn't stop walking.");
    // {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingCloseTheirs2", "Word just came down. {0} knows where you are.");
    // {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingCloseTheirs3", "Go on, look over your shoulder. {0}'s already back there.");
    // A gang at peace with V warns them. {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingFriendly1", "Heads up. {0}'s out looking for you, and not to talk.");
    // {0} the Rival's name
    this.Text("Cyberbane-Whispers-ComingFriendly2", "Watch yourself. {0}'s people were asking about you.");
    // A passer-by who saw the Rival's people asking about V, the Rival close now.
    this.Text("Cyberbane-Whispers-ComingStreet1", "Somebody was asking which way that one went. Wasn't a friend.");
    this.Text("Cyberbane-Whispers-ComingStreet2", "Gangers were showing that face around earlier. Somebody's getting found.");
    this.Text("Cyberbane-Whispers-ComingStreet3", "Same car's been round this block three times. Looking for somebody.");
    // Whispers on streets V's crew holds. {0} the crew
    this.Text("Cyberbane-Whispers-CrewRunsTheseCorners", "{0} run these corners now. That's the boss right there.");
    this.Text("Cyberbane-Whispers-PayTheirPeopleOnTime", "Pay their people on time, nobody gets hurt. That's how it is now.");
    this.Text("Cyberbane-Whispers-WhoseStreetsNowTheirs", "Used to be somebody else's streets. Not anymore.");
    // And anywhere, about a merc with a crew that's grown
    this.Text("Cyberbane-Whispers-NeverAloneThatOne", "They never really walk alone. Their people are always close by.");
    this.Text("Cyberbane-Whispers-TouchThemAndTheirCrew", "Touch 'em and their crew's at your door next week.");
    this.Text("Cyberbane-Whispers-HeardTheyRunACrew", "Heard they've got a whole crew now. Took somebody's streets.");
    // The setting
    this.Text("Cyberbane-Settings-CrewTurf", "Your crew takes streets");
    this.Text("Cyberbane-Settings-CrewTurf-Desc", "Your crew counts for something on the street, and the more it counts for the more seriously people take you. Wars it wins give it a hold on that gang's streets; with enough of one it takes the district on the turf map, the beaten gang runs sooner there, people tell you your crew runs it, and the crew fund takes a street tax every day. The gang that lost it comes back at it. Off, and the crew never takes a district (wars still pay).");
    this.Text("Cyberbane-Settings-CrewWalksWithYou", "Crew joins you on its streets");
    this.Text("Cyberbane-Settings-CrewWalksWithYou-Desc", "In a district your crew holds, the ones hanging out on a corner come over and walk with you when you pass on foot. Off, they stay on their corner and leave you be: walk up and talk to one if you want them along, or call your crew as usual.");
  }

  protected func DefineCrewJobs() -> Void {
    this.Text("Cyberbane-Settings-CrewJobs", "Crew jobs and the crew fund");
    this.Text("Cyberbane-Settings-CrewJobs-Desc", "Send one of your crew on a job from their Orders: a hit on one of your Rivals (from Veteran up) or a gang's bag (from Soldier up). They are away a few hours and the odds decide how it goes, shown before you pick. What the crew brings in, from work and jobs, goes into the crew fund: it pays their weekly cut by itself, you can take it from the Hub when you are home, and a member running the money brings it to you every couple of days. Off: no jobs, and earnings come straight to you as before.");
    this.Text("Cyberbane-Settings-CrewDuels", "Challenges to your crew");
    this.Text("Cyberbane-Settings-CrewDuels-Desc", "Now and then the Tyger Claws or the Valentinos send a challenge: one of theirs against one of yours. Pick somebody on the Hub's Crew view to win respect and fear, or turn it down and lose face with them.");
    this.Text("Cyberbane-Settings-BagGoods", "Goods in stolen bags");
    this.Text("Cyberbane-Settings-BagGoods-Desc", "Now and then a bagman's bag holds the gang's goods instead of cash. Sell them to somebody of another gang (their enemies pay best and the owners hear of it), or back to the owners for less. Goods go stale in a few days.");
    // Orders and the Hub.
    this.Text("Cyberbane-CrewJobs-SendThemOnAJob", "Send them on a job");
    this.Text("Cyberbane-CrewJobs-JobsOff", "Off in Mod Settings (Crew jobs and the crew fund)");
    this.Text("Cyberbane-CrewJobs-OnAJob", "On a job");
    this.Text("Cyberbane-CrewJobs-AHitOrABag", "A Rival's hit, or a gang's bag");
    // The card, upper case like the others. {0} is hours.
    this.Text("Cyberbane-CrewJobs-ONAJOBH", "ON A JOB, {0}H");
    this.Text("Cyberbane-CrewJobs-AHit", "A hit");
    this.Text("Cyberbane-CrewJobs-TheirBag", "Their bag");
    this.Text("Cyberbane-CrewJobs-NoTargets", "Nothing for them to go after: no Rival they can reach, and no gang whose bag they would take.");
    // {0} is the member, {1} the rank a hit needs.
    this.Text("Cyberbane-CrewJobs-PickAJob", "Pick a job for {0}. A hit on a Rival needs {1} or better; a bag needs less. The number is their chance. A hit that misses can still leave the Rival wounded and holed up for you to finish; a job gone wrong can cost you {0}.");
    this.Text("Cyberbane-CrewJobs-RunningTheMoney", "running the money");
    this.Text("Cyberbane-CrewJobs-PutThemOnTheMoney", "Put them on running the money");
    this.Text("Cyberbane-CrewHome-PutThemOnWatch", "Put them on watching the house");
    this.Text("Cyberbane-CrewJobs-TakeTheKitty", "Take it all");
    this.Text("Cyberbane-CrewJobs-KittyEmpty", "empty");
    this.Text("Cyberbane-CrewKit-StyleNoBody", "Feels good. Hits harder. But I'm not changing how I fight now.");
    // Talking to your crew. {0} what they asked for: "a day off", "a cut of 500 eddies"
    this.Text("Cyberbane-CrewHome-AskYes", "[Yes: {0}] You got it.");
    this.Text("Cyberbane-CrewHome-AskNo", "[No: {0}] Not now...");
    this.Text("Cyberbane-CrewHome-AskAlreadySettled", "We already settled that.");
    this.Text("Cyberbane-CrewHome-AskThanks1", "Appreciate it. I won't forget.");
    this.Text("Cyberbane-CrewHome-AskThanks2", "Knew I could count on you.");
    this.Text("Cyberbane-CrewHome-AskShrug1", "Your call. Doesn't mean I like it.");
    this.Text("Cyberbane-CrewHome-AskShrug2", "Fine. I'll live.");
    this.Text("Cyberbane-CrewHome-AskWhatNext", "So what now?");
    this.Text("Cyberbane-CrewHome-AskWalkWithMe", "Come walk with me.");
    this.Text("Cyberbane-CrewHome-NextPayUs", "Honestly? Pay us what we're owed. Then we talk about what's next.");
    // {0} the gang
    this.Text("Cyberbane-CrewHome-NextHitThem", "{0} have been leaning on us. We hit them before they hit us. Start a war from the crew page and we're ready.");
    // {0} a Rival's name
    this.Text("Cyberbane-CrewHome-NextTakeRival", "We know where {0} is weak. Let's go and finish it.");
    this.Text("Cyberbane-CrewHome-NextBuyTraining", "There's enough in the crew fund for a training room. Some of us shoot like we learned it from braindances.");
    this.Text("Cyberbane-CrewHome-NextBuyArmoury", "There's enough in the crew fund for an armoury. I'm tired of fighting Militech plate with pawnshop iron.");
    this.Text("Cyberbane-CrewHome-NextBuyCar", "There's enough in the crew fund for a second car. Riding six deep in one Thorton is getting old.");
    this.Text("Cyberbane-CrewHome-NextKeepGoing1", "Keep doing what we're doing. People are starting to say our name, and not in a whisper.");
    this.Text("Cyberbane-CrewHome-NextKeepGoing2", "Nothing burning right now. Enjoy it while it lasts.");
    // {0} the word WITH YOU, {1} their health in percent
    this.Text("Cyberbane-Crew-WithYouHealth", "{0}  {1}%");
    this.Text("Cyberbane-Hud-ChromeTakeOut", "Take it out");
    this.Text("Cyberbane-Hud-HelpChromeOut", "Click to have it taken out: it goes back in your bag, and the slot is free for something else. An upgrade you crafted onto it does not come back.");
    // {0} the crew member, {1} the implant
    this.Text("Cyberbane-CrewKit-ChromeTakenOut", "{0} had {1} taken out. It's back in your bag.");
    this.Text("Cyberbane-CrewJobs-CrewFund", "The crew fund");
    this.Text("Cyberbane-CrewJobs-HelpCrewFund", "Take the money out, or put some of your own in.");
    // {0} eddies
    this.Text("Cyberbane-CrewJobs-PutIn", "Put in {0} eddies");
    this.Text("Cyberbane-CrewJobs-YouPutIn", "you put {0} eddies into the crew fund.");
    // {0} eddies in the fund, {1} eddies V has
    this.Text("Cyberbane-CrewJobs-FundIntro", "The crew fund holds {0} eddies, and you have {1}. What the crew earns goes in here: street tax, jobs, what it takes in a war. It pays the crew's cut and the squads' wages, and buys what the crew needs. Put your own money in to keep it going between jobs. You can only take money out or put it in at home or at your crew's place.");
    this.Text("Cyberbane-CrewJobs-AtHomeOnly", "at one of your homes");
    // {0} is the gang's, possessive (the Valentinos').
    this.Text("Cyberbane-CrewJobs-AnswerChallenge", "Answer {0} challenge");
    this.Text("Cyberbane-CrewJobs-ChallengeHoursLeft", "{0}h to answer");
    this.Text("Cyberbane-CrewJobs-TurnItDown", "Turn it down");
    this.Text("Cyberbane-CrewJobs-TheyWillSayYouAreScared", "they'll say your crew is scared of them");
    this.Text("Cyberbane-CrewJobs-YouTookTheKitty", "you took {0} eddies out of the crew fund.");
    this.Text("Cyberbane-CrewJobs-NoChallenge", "Nobody is challenging your crew right now.");
    this.Text("Cyberbane-CrewJobs-NobodyToSend", "Nobody to send: everybody is out with you, away, hurt or on watch.");
    this.Text("Cyberbane-CrewJobs-PickForTheChallenge", "Pick who fights for your crew against one of {0}. The number is their chance. A win earns respect and fear; a loss and they crow about it.");
    // Added to the crew summary; each starts with a space. {0} and {1} are numbers.
    this.Text("Cyberbane-CrewJobs-KittyLine", " The crew fund holds {0} eddies.");
    this.Text("Cyberbane-CrewJobs-GoodsLine", " You are holding goods from {0} bag(s), worth about {1} eddies.");
    // How many names are on a list: one, or {0} of them.
    this.Text("Cyberbane-Hud-OneName", "1 name");
    this.Text("Cyberbane-Hud-Names", "{0} names");
    // Texts from the crew. {0} is a Rival's name.
    this.Text("Cyberbane-CrewJobs-OnMyWayToHit", "Going after {0}. Don't wait up.");
    // {0} is the gang's, possessive ("the Mox's").
    this.Text("Cyberbane-CrewJobs-GoingForTheBag", "Going for {0} bag. Back in a few hours.");
    this.Text("Cyberbane-CrewJobs-IllTakeTheirBest", "I'll take their best. Tell {0} I'm coming.");
    this.Text("Cyberbane-CrewJobs-AlreadyGone", "Got there and they were already gone. Somebody beat me to it, or they skipped town.");
    this.Text("Cyberbane-CrewJobs-HitDone", "It's done. {0} won't be coming for you again.");
    // {0} is the Rival, {1} where they are ("in Kabuki").
    this.Text("Cyberbane-CrewJobs-HitWounded", "Put a round in {0}, but they got away. Holed up {1}. It's on your map. Finish it.");
    this.Text("Cyberbane-CrewJobs-HitWoundedLost", "Put a round in {0}, but they got away. Lost them after that.");
    // Sent from the Rival. {0} is your crew member.
    this.Text("Cyberbane-CrewJobs-HitKilledMember", "Your {0} came for me. Your {0} is not coming home.");
    this.Text("Cyberbane-CrewJobs-HitFailed", "{0} was ready for me. I got out, barely. They'll be worse now.");
    // {0} is the gang's, possessive; {1} eddies; {2} the gang.
    this.Text("Cyberbane-CrewJobs-BagDoneKnown", "Took {0} bag. {1} in the crew fund. Somebody saw me, so {2} know it was us.");
    this.Text("Cyberbane-CrewJobs-BagDone", "Took {0} bag. {1} in the crew fund, and nobody saw a thing.");
    // Sent from the gang. {0} is your crew member.
    this.Text("Cyberbane-CrewJobs-BagKilledMember", "{0} came for our money. {0} is not coming back.");
    this.Text("Cyberbane-CrewJobs-BagFailed", "{0} were waiting. Had to run for it. I'll heal.");
    // Sent from the gang. {0} is your crew member's first name.
    this.Text("Cyberbane-CrewJobs-DuelWon", "Your {0} fought clean and won. We'll remember that.");
    this.Text("Cyberbane-CrewJobs-DuelLost", "Your {0} went down in front of everybody. Send somebody better next time.");
    // {0} is the gang's, possessive.
    this.Text("Cyberbane-CrewJobs-DuelLostMember", "Lost to {0} best. I'll live. I want a rematch.");
    this.Text("Cyberbane-CrewJobs-Challenge", "One of yours against one of ours. Send your best, and everybody will know who won. You've got till tomorrow.");
    // A note after the challenge text: where V answers it.
    this.Text("Cyberbane-CrewJobs-ChallengeWhere", "a challenge for your crew: answer it or turn it down on the Hub's Crew view within a day.");
    this.Text("Cyberbane-CrewJobs-ChallengeRefused", "Nobody to send? We thought so.");
    this.Text("Cyberbane-CrewJobs-ChallengeIgnored", "No answer. Your crew's scared of us, and now everybody knows.");
    // {0} is eddies.
    this.Text("Cyberbane-CrewJobs-KittyPaidTheCut", "Paid the crew's cut out of the crew fund: {0}. Everybody's square.");
    this.Text("Cyberbane-CrewJobs-WorkIntoTheKitty", "The crew's work brought in {0} eddies today. It's in the crew fund.");
    this.Text("Cyberbane-CrewJobs-IllBringYouTheMoney", "I'll bring you the crew's money every couple of days.");
    // {0} is the gang, {1} eddies.
    // {0} the gang that jumped them, {1} the money lost
    this.Text("Cyberbane-CrewJobs-RunJumpedOnTheWay", "{0} jumped me on the way to you. Lost {1}. The rest is still in the crew fund.");
    // {0} the money, already in V's account
    this.Text("Cyberbane-CrewJobs-RunPaidYou", "Brought you {0} from the crew fund. It's in your account, count it if you like.");
    // A note. {0} is the gang's, possessive; {1} eddies.
    this.Text("Cyberbane-CrewJobs-BagWasGoods", "the bag isn't cash: it's {0} goods, worth about {1} eddies. Another gang will pay for them, or the owners will buy them back for less.");
    this.Text("Cyberbane-CrewJobs-GoodsWentStale", "goods you were holding went stale. Nobody will touch them now.");
    // Talk. {0} whose goods ("the Mox's").
    this.Text("Cyberbane-CrewJobs-SellBack", "[Deal: goods your people lost] Got somethin'... might interest you.");
    this.Text("Cyberbane-CrewJobs-SellTo", "[Deal: {0} goods] Got somethin'... might interest you.");
    this.Text("Cyberbane-CrewJobs-NothingToSell", "You got nothing I want.");
    // {0} the money ("1200 eddies" or as the game shows it)
    this.Text("Cyberbane-CrewJobs-BoughtBack", "That's ours. {0}, and be glad it's that much.");
    // {0} whose goods, capital first letter ("The Mox's"), {1} the money
    this.Text("Cyberbane-CrewJobs-BoughtGladly", "{0} stuff? With pleasure. {1}, and their faces when they hear.");
    // {0} the money
    this.Text("Cyberbane-CrewJobs-Bought", "{0} for the lot. Pleasure doing business.");
  }

  // Signature chrome and strongholds (Rivals/Signature.reds, Rivals/Strongholds.reds).
  protected func DefineRivalPlaces() -> Void {
    this.Text("Cyberbane-Settings-RivalSignature", "Signature chrome");
    this.Text("Cyberbane-Settings-RivalSignature-Desc", "Rivals who climb high enough come back on their gang's signature fighters: mantis blades for Maelstrom and the Mox, gorilla arms for the Tyger Claws and the Wraiths, heavy machine guns, a Voodoo Boys netrunner. The street tells you first, their file says how they fight now, they get a boss bar, and they are likelier to drop an iconic.");
    this.Text("Cyberbane-Settings-Strongholds", "Strongholds");
    this.Text("Cyberbane-Settings-Strongholds-Desc", "A gang that hates you may put one of its top Rivals in a place you cleared on a gig or an NCPD job on that gang's own streets, with lieutenants and a full squad. The street tells you where and it goes on your map. While they hold it, that Rival waits there instead of coming after you. Kill them to take it down for good: the gang loses the place and ground in the district, you get paid, and once the fight is over what they kept there is on the floor to go through. Left alone, they move on after a week, or sooner once that gang is no longer hostile to you. Only jobs finished with Cyberbane installed count.");
    // Said on the street. {0} is the Rival, {1} what they fight with now ("mantis blades").
    this.Text("Cyberbane-Signature-WordIs", "Word is {0} is back, with {1}.");
    this.Text("Cyberbane-Signature-Mantis", "mantis blades");
    this.Text("Cyberbane-Signature-Gorilla", "gorilla arms");
    this.Text("Cyberbane-Signature-Heavy", "a heavy machine gun");
    this.Text("Cyberbane-Signature-Netrunner", "a netrunner's deck");
    this.Text("Cyberbane-Signature-Blade", "a blade, and the speed to use it");
    this.Text("Cyberbane-Signature-Pistols", "a pistol in each hand");
    this.Text("Cyberbane-Signature-Shotgun", "a shotgun");
    this.Text("Cyberbane-Signature-Juice", "bare fists and a body full of Juice");
    this.Text("Cyberbane-Signature-Sniper", "a sniper rifle");
    // On a Rival's file.
    this.Text("Cyberbane-Signature-CardMantis", "Mantis blades. Fights up close.");
    this.Text("Cyberbane-Signature-CardGorilla", "Gorilla arms. Hits hard enough to break a guard.");
    this.Text("Cyberbane-Signature-CardHeavy", "A heavy machine gun. Keep moving, keep cover.");
    this.Text("Cyberbane-Signature-CardNetrunner", "A netrunner. Expect quickhacks; get to them fast.");
    this.Text("Cyberbane-Signature-CardBlade", "A blade. Fights up close, and fast.");
    this.Text("Cyberbane-Signature-CardPistols", "A pistol in each hand. Close the distance.");
    this.Text("Cyberbane-Signature-CardShotgun", "A shotgun. Deadly up close; stay out of reach.");
    this.Text("Cyberbane-Signature-CardJuice", "Bare fists and Juice. Keep them at range.");
    this.Text("Cyberbane-Signature-CardSniper", "A sniper rifle. Close in under cover.");
    // When the journal has no title for the gig.
    this.Text("Cyberbane-Strongholds-AnOldJob", "a place from one of your old jobs");
    // {0} is the Rival, {1} the place (a gig's title), {2} the district.
    this.Text("Cyberbane-Strongholds-TookOver", "Word is {0} has taken over {1} in {2}, with half their crew. It's on your map.");
    this.Text("Cyberbane-Strongholds-PinTitle", "{0}'s stronghold");
    // {0} is the place, {1} the gang ("The Valentinos").
    this.Text("Cyberbane-Strongholds-PinDesc", "{0}, held by {1}. Kill the one running it and the place falls.");
    this.Text("Cyberbane-Strongholds-Emptied", "{0} cleared out of {1}. Whoever ran it is gone.");
    // {0} is the Rival, {1} the place.
    this.Text("Cyberbane-Strongholds-MovedOn", "Word is {0} moved on from {1}.");
    // The way into a stronghold is shut for good (a gig's building locked after the gig), so they set up elsewhere.
    // {0} is the Rival, {1} the old place, {2} the new place, {3} its district.
    this.Text("Cyberbane-Strongholds-Relocated", "There's no way into {1} any more, so {0} moved the crew to {2} in {3}. It's on your map.");
    // The same, with nowhere else to go. {0} is the Rival, {1} the place.
    this.Text("Cyberbane-Strongholds-NoWayIn", "There's no way into {1} any more. {0} gave it up, and nobody knows where they went.");
    // A note. {0} is the place, {1} the gang, {2} eddies.
    this.Text("Cyberbane-Strongholds-Cleared", "you took {0} off {1}. They lost the place and the ground around it, and there were {2} eddies inside.");
    // On the Rival's file, with a line break at the end. {0} is the place.
    // Notes once a cleared stronghold's stash is laid. {0} is the place.
    this.Text("Cyberbane-Strongholds-Stash", "whatever they kept at {0} is on the floor where they left it. Go through it before you leave.");
    this.Text("Cyberbane-Strongholds-StashKept", "you went through what they kept at {0}. Anything worth having is in your inventory.");
    this.Text("Cyberbane-Strongholds-CardLine", "Holding {0} with half their crew.\n");
  }

  // ---- Your crew's own lives (Reactions/CrewLife.reds) -------------------------------------------------------
  protected func DefineCrewLife() -> Void {
    this.Text("Cyberbane-CrewLife-TemperHothead", "Hothead");
    this.Text("Cyberbane-CrewLife-TemperCareful", "Careful");
    this.Text("Cyberbane-CrewLife-TemperOldGang", "Old loyalties");
    this.Text("Cyberbane-CrewLife-TemperMoney", "In it for the money");
    // {0} a district; the space before it is kept
    this.Text("Cyberbane-CrewLife-InPlace", " in {0}");
    // {0} CrewLife-InPlace or nothing
    this.Text("Cyberbane-CrewLife-StoryJoined", "Joined{0}.");
    // {0} a Rival, {1} CrewLife-InPlace or nothing
    this.Text("Cyberbane-CrewLife-StoryScarBy", "Took a scar from {0}{1}.");
    this.Text("Cyberbane-CrewLife-StoryScar", "Took a scar{0}.");
    // {0} a rank
    this.Text("Cyberbane-CrewLife-StoryPromoted", "Made {0}.");
    this.Text("Cyberbane-CrewLife-StoryChrome", "Had new chrome put in.");
    // {0} a grade, small: legendary
    this.Text("Cyberbane-CrewLife-StoryWeapon", "Was handed a {0} weapon.");
    // {0} a gang
    this.Text("Cyberbane-CrewLife-StoryWarWon", "Won a war on {0}.");
    this.Text("Cyberbane-CrewLife-StoryWarLost", "Came back beaten from a war on {0}.");
    this.Text("Cyberbane-CrewLife-StoryTrained", "Trained, and came back better.");
    this.Text("Cyberbane-CrewLife-StoryMourned", "Buried one of the crew{0}.");
    this.Text("Cyberbane-CrewLife-StorySecond", "Made your second.");
    this.Text("Cyberbane-CrewLife-StoryAskDone", "Asked you for something, and you came through.");
    this.Text("Cyberbane-CrewLife-StoryAskIgnored", "Asked you for something, and never heard back.");
    // {0} a count
    this.Text("Cyberbane-CrewLife-StoryKills", "Reached {0} kills.");
    this.Text("Cyberbane-CrewLife-StoryWonOne", "Won one fight with you.");
    this.Text("Cyberbane-CrewLife-StoryWon", "Won {0} fights with you.");
    this.Text("Cyberbane-CrewLife-StoryKillOne", "Has put one enemy down.");
    this.Text("Cyberbane-CrewLife-StoryKillCount", "Has put {0} enemies down.");
    this.Text("Cyberbane-CrewLife-GainsLegend", "They break guards and dodge like nobody else.");
    this.Text("Cyberbane-CrewDoor-JoinMyCrew", "Join my crew");
    // {0} what holds them, in the words of the Cyberbane-SafeAreas- lines ("the NCPD are after you")
    this.Text("Cyberbane-Api-HeldHere", "Nobody will show up here yet: {0}.");
    this.Text("Cyberbane-Api-ConvoyEarly", "you're early. Keep out of sight, they'll be along in a moment.");
    // Each finishes "Nobody will show up here yet: {0}." (Cyberbane-Api-HeldHere)
    this.Text("Cyberbane-Api-ConvoyNoRoom", "there are too many people about already");
    this.Text("Cyberbane-Api-ConvoyNoRoad", "there is no road near here their cars can use");
    this.Text("Cyberbane-Api-ConvoyInSight", "they won't drive up where you can watch them come, so wait off the street");
    // An add-on's convoy on the Hub, after the add-on's own line for the job (a courier, a haul).
    // {0} one of the three reasons above
    this.Text("Cyberbane-Api-ConvoyLineHeld", "Held up at its start: {0}.");
    this.Text("Cyberbane-Api-ConvoyLineSettingOff", "About to set off.");
    this.Text("Cyberbane-Api-ConvoyLineOnItsWay", "On its way along its route.");
    this.Text("Cyberbane-Api-ConvoyLineBoarding", "Its people are getting in.");
    this.Text("Cyberbane-Api-ConvoyLineDriving", "On the road now.");
    this.Text("Cyberbane-Api-ConvoyLineFight", "In a fight.");
    this.Text("Cyberbane-Api-TopicShrug", "...");
    this.Text("Cyberbane-Settings-EsteemCounts", "The street makes up its own mind");
    this.Text("Cyberbane-Settings-EsteemCounts-Desc", "Each district keeps its own opinion of you. Never hurt the people there, put down the ones who prey on them and leave the beaten alive, and they stop backing away from you and start greeting you. Hurt them and they remember. Off, the street only ever fears you.");
    this.Text("Cyberbane-Esteem-TheirHero", "their hero");
    this.Text("Cyberbane-Esteem-AFriendOfTheBlock", "a friend of the block");
    this.Text("Cyberbane-Esteem-OneOfTheGoodOnes", "one of the good ones");
    this.Text("Cyberbane-Esteem-NobodyInParticular", "nobody in particular");
    this.Text("Cyberbane-Esteem-HudSoured", "\nThe people here have not forgotten what you did to one of them. Nothing you do here counts with them for a while.\n");
    this.Text("Cyberbane-Esteem-HudNotYet", "\nThe people here have no opinion of you yet. Leave them be, deal with the ones who prey on them, and they will.\n");
    // {0} how people see V, in a word, {1} the number
    this.Text("Cyberbane-Esteem-HudHere", "\nTo the people here you are {0} ({1} of 100).");
    this.Text("Cyberbane-Esteem-HudTheyGreetYou", " The ones who know your face greet you instead of backing away.");
    this.Text("Cyberbane-Esteem-Whisper1", "That's V. Cleared the gangers off our corner and never touched one of us.");
    this.Text("Cyberbane-Esteem-Whisper2", "Say what you want about mercs. That one looks out for the block.");
    this.Text("Cyberbane-Esteem-Whisper3", "V's around? Good. Nobody starts anything when V's around.");
    this.Text("Cyberbane-Esteem-Whisper4", "My kid wants to be V when she grows up. Could be worse.");
    this.Text("Cyberbane-Esteem-Whisper5", "Dangerous, sure. But not to us.");
    this.Text("Cyberbane-Esteem-Whisper6", "Wave if you see V. V waves back.");
    this.Text("Cyberbane-Esteem-PeoplesMerc", "The People's Merc");
    this.Text("Cyberbane-Esteem-PeoplesMercPerk", "Crowds back off from you a third less, the street comes round to you faster, and people greet you sooner.");
    // {0} a number
    this.Text("Cyberbane-Esteem-ReqDistricts", "Districts where the people think of you at {0} or more");
    this.Text("Cyberbane-Esteem-ReqConduct", "Conduct");
    // {0} a number of days
    this.Text("Cyberbane-Esteem-ReqClean", "And nobody of the street hurt by you for {0} days");
    this.Text("Cyberbane-CrewDoor-YourCrewIsSwitchedOff", "Your crew is switched off in Mod Settings.");
    this.Text("Cyberbane-CrewDoor-NobodyToBring", "There is nobody there to bring in.");
    this.Text("Cyberbane-CrewDoor-AlreadyOneOfYours", "They are already one of your crew.");
    this.Text("Cyberbane-CrewDoor-SoThisIsYourCrew", "So this is your crew. Count me in.");
    this.Text("Cyberbane-CrewDoor-YouWantMeIMIn", "You want me with your people? I'm in. Call when you need me.");
    this.Text("Cyberbane-CrewDoor-AFriendWhoThrewInWithYou", "a friend who threw in with you");
    this.Text("Cyberbane-CrewDoor-AFriend", "a friend");
    this.Text("Cyberbane-CrewDoor-TailAlly", " We go back, you and me. That's why I said yes.");
    this.Text("Cyberbane-CrewLife-GainsShareLegend", "They hold out and hit for at least {0}% of what you do, and stand up to MaxTac.");
    this.Text("Cyberbane-CrewLife-GainsShare", "They hold out and hit for at least {0}% of what you do.");
    this.Text("Cyberbane-CrewLife-GainsEnforcer", "They shrug off stuns and takedowns.");
    this.Text("Cyberbane-CrewLife-GainsLieutenant", "They use cover and shoot on the move.");
    this.Text("Cyberbane-CrewLife-GainsVeteran", "They dodge, and keep up with you.");
    this.Text("Cyberbane-CrewLife-GainsSoldier", "Tougher, and they hit harder.");
    this.Text("Cyberbane-CrewLife-GainsRookie", "Still learning: they fight like anybody off the street.");
    this.Text("Cyberbane-CrewLife-WinHot1", "That's it? I wanted more.");
    this.Text("Cyberbane-CrewLife-WinHot2", "Anybody else want some?");
    this.Text("Cyberbane-CrewLife-WinMoney1", "Done. That one should pay.");
    this.Text("Cyberbane-CrewLife-WinMoney2", "Clean. Remember who earned it.");
    this.Text("Cyberbane-CrewLife-WinCalm", "Clear. Checking the corners.");
    this.Text("Cyberbane-CrewLife-WinHot3", "Come on, I was just getting warmed up.");
    this.Text("Cyberbane-CrewLife-WinMoney3", "Easy work. Hope somebody's counting.");
    this.Text("Cyberbane-CrewLife-WinCalm2", "All clear. Breathe.");
    this.Text("Cyberbane-CrewLife-SecondStepsDown", "Back in the ranks, then. Fine by me.");
    // {0} a first name
    this.Text("Cyberbane-CrewLife-SecondNamed", "{0} is your second now: they speak for the crew and lead its wars.");
    this.Text("Cyberbane-CrewLife-AskGunShort", "a better gun");
    // {0} a Rival
    this.Text("Cyberbane-CrewLife-AskRevengeShort", "{0} dead");
    this.Text("Cyberbane-CrewLife-AskDayOffShort", "a day off");
    // {0} eddies
    this.Text("Cyberbane-CrewLife-AskCutShort", "a cut of {0} eddies");
    this.Text("Cyberbane-CrewLife-AskGun1", "This piece is falling apart. Got anything better for me?");
    this.Text("Cyberbane-CrewLife-AskGun2", "I keep getting outgunned out there. A better weapon would change that.");
    this.Text("Cyberbane-CrewLife-AskRevenge", "{0} put me on the ground. I want them gone. Do that, and I'm yours for good.");
    this.Text("Cyberbane-CrewLife-AskDayOff1", "I need a day. Just one. Nothing's wrong, I just need it.");
    this.Text("Cyberbane-CrewLife-AskDayOff2", "Can you spare me for a day? My head's not right.");
    this.Text("Cyberbane-CrewLife-AskCut", "We've done good work lately. I figure {0} eddies of it is mine.");
    this.Text("Cyberbane-CrewLife-AskWhereThread", "Answer me here, or on the Hub under my orders.");
    this.Text("Cyberbane-CrewLife-AskWhere", "Tell me on the Hub, under my orders.");
    this.Text("Cyberbane-CrewLife-AskRevengeDone", "Saw the news. They're done. I won't forget that.");
    this.Text("Cyberbane-CrewLife-AskDone1", "You came through. I won't forget it.");
    this.Text("Cyberbane-CrewLife-AskDone2", "That's why I ride with you.");
    this.Text("Cyberbane-CrewLife-AskIgnored1", "Guess you didn't have time for me.");
    this.Text("Cyberbane-CrewLife-AskIgnored2", "Forget I asked.");
    // {0} a first name
    this.Text("Cyberbane-CrewLife-DayOffGiven", "{0} has the day off.");
    // {0} a first name, {1} the hour, {2} a district
    this.Text("Cyberbane-CrewLife-FuneralSet", "We bury {0} tomorrow at {1}, in {2}. Be there.");
    this.Text("Cyberbane-CrewLife-FuneralMissed1", "You weren't there. We noticed.");
    this.Text("Cyberbane-CrewLife-FuneralMissed2", "We put them in the ground without you.");
    this.Text("Cyberbane-CrewLife-FuneralCame1", "You came. That means something.");
    this.Text("Cyberbane-CrewLife-FuneralCame2", "Good that you're here. They'd have wanted it.");
    // {0} hours
    this.Text("Cyberbane-CrewLife-DAYOFFH", "DAY OFF, {0}H");
    // {0} a way of fighting, small: shooter
    this.Text("Cyberbane-CrewKit-InTheirHands", "Fighting as a {0}, with it in my hands.");
    // {0} a way of fighting, small; {1} a grade, small
    this.Text("Cyberbane-CrewKit-FightAsWithGrade", "Fighting as a {0} now, with {1}-grade damage.");
    // {0} a first name
    this.Text("Cyberbane-CrewKit-FightsWithBlades", "fights with blades");
    this.Text("Cyberbane-CrewKit-FightsWithGorillaArms", "fights with gorilla arms");
    this.Text("Cyberbane-CrewKit-FightsAsAHeavy", "fights as a heavy");
    // {0} a number
    this.Text("Cyberbane-CrewKit-PctDamage", "+{0}% damage");
    this.Text("Cyberbane-CrewKit-PctArmour", "+{0}% armour");
    // {0} a number, {1} what it is
    this.Text("Cyberbane-CrewKit-PctOf", "+{0}% {1}");
    this.Text("Cyberbane-CrewKit-FlatOf", "+{0} {1}");
    this.Text("Cyberbane-CrewKit-NounArmour", "armour");
    this.Text("Cyberbane-CrewKit-NounHealth", "health");
    this.Text("Cyberbane-CrewKit-NounDodge", "dodge");
    this.Text("Cyberbane-CrewKit-NounMitigation", "chance to shrug off a hit");
    this.Text("Cyberbane-CrewKit-NounMitigationStrength", "less from a hit they shrug off");
    this.Text("Cyberbane-CrewKit-NounMachines", "damage to machines");
    // ---- The Crew page's views and help (UI/HubCrew.reds, UI/Hud.reds) ----
    this.Text("Cyberbane-Hud-ViewRoster", "Roster");
    this.Text("Cyberbane-Hud-ViewMember", "Member");
    this.Text("Cyberbane-Hud-ViewCrew", "Crew");
    this.Text("Cyberbane-Hud-HelpViewRoster", "Everybody on your crew, their rank and loyalty, and the calls.");
    this.Text("Cyberbane-Hud-HelpViewMember", "Everything about the one you picked: their story, their numbers, their weapon and chrome.");
    this.Text("Cyberbane-Hud-HelpViewCrew", "The crew itself: money and what it buys, the streets it runs and its own place, its name and colours, its home, the fallen, how each gang sees it.");
    // {0} a first name
    this.Text("Cyberbane-Hud-HelpSendOneHome", "{0} heads home. The rest stay with you.");
    this.Text("Cyberbane-Hud-HelpTakeBack", "Click again to take it back before you are back in the game.");
    this.Text("Cyberbane-Hud-HelpCallOne", "Calls just {0}. They join whoever's already out.");
    this.Text("Cyberbane-Hud-HelpOrdersFor", "Give {0} a weapon or chrome, train them, send them on a job, or let them go.");
    this.Text("Cyberbane-Hud-HelpSendCrewHome", "Everybody out with you heads home.");
    this.Text("Cyberbane-Hud-HelpCallCrew", "Calls everybody who's free, the same as the crew key.");
    // {0} eddies
    this.Text("Cyberbane-Hud-PayTheirCut", "Pay them their cut, {0} eddies");
    this.Text("Cyberbane-Hud-GiveThemTheDayOff", "Give them the day off");
    this.Text("Cyberbane-Hud-TheyAskedForIt", "they asked you for it");
    this.Text("Cyberbane-Hud-HelpPayCut", "What they asked for. Pay it and they think better of you; leave it and they notice.");
    this.Text("Cyberbane-Hud-HelpDayOffOut", "They're out with you. Send them home first, then give them the day.");
    this.Text("Cyberbane-Hud-SpareChrome", "{0} (spare: you wear another)");
    this.Text("Cyberbane-Hud-HelpDayOff", "They can't be called for a day. It's what they asked for.");
    this.Text("Cyberbane-Hud-StepDownAsSecond", "Stand them down as your second");
    this.Text("Cyberbane-Hud-MakeThemYourSecond", "Make them your second");
    this.Text("Cyberbane-Hud-YourSecondNow", "your second");
    this.Text("Cyberbane-Hud-HelpSecond", "Your second speaks for the crew, and a war they lead goes better.");
    this.Text("Cyberbane-Hud-HelpTakeBackWeapon", "The weapon comes back to your bag.");
    this.Text("Cyberbane-Hud-HelpGiveWeapon", "Hand them a weapon from your bag. They fight the way it does.");
    this.Text("Cyberbane-Hud-HelpChrome", "Put a piece of your spare chrome in them. The list shows what each one changes.");
    this.Text("Cyberbane-Hud-HelpTrain", "They go away for a while and come back a rank higher, with better gear.");
    this.Text("Cyberbane-Hud-HelpWar", "Send them, and whoever you pick, to take a gang's streets.");
    this.Text("Cyberbane-Hud-HelpSpar", "A round with you, fists or blades. It sharpens them, and enough of them count as training.");
    this.Text("Cyberbane-Hud-HelpWork", "Put them to work earning, recruiting, watching your place or running money.");
    this.Text("Cyberbane-Hud-HelpJob", "A hit on a Rival or a gang's bag, done without you.");
    this.Text("Cyberbane-Hud-HelpLetGo", "They leave the crew, and whatever of yours they carried comes back.");
    this.Text("Cyberbane-Hud-HelpRenameAndLook", "Give them a name and nickname of your own, then keep the look they have or get a new one.");
    this.Text("Cyberbane-Hud-OrdersShort", "Orders happen as you pick them; their texts come once you are back in the game.");
    this.Text("Cyberbane-Hud-CrewHomeMove", "Move the crew's home here");
    this.Text("Cyberbane-Hud-CrewHomeSet", "Make this the crew's home");
    // {0} a district
    this.Text("Cyberbane-Hud-CrewHomeIn", "in {0}");
    this.Text("Cyberbane-Hud-CrewHomeNone", "nowhere yet");
    this.Text("Cyberbane-Hud-HelpCrewHome", "One of your places, made theirs: a bed means the hurt are back on their feet sooner.");
    this.Text("Cyberbane-Hud-CrewHomeMade", "your crew's home is here now, in {0}.");
    this.Text("Cyberbane-Hud-HelpPickMember", "Pick {0}: their own call and orders, and their file on the Member view.");
    this.Text("Cyberbane-Hud-StatHealth", "Health");
    this.Text("Cyberbane-Hud-StatArmour", "Armour");
    this.Text("Cyberbane-Hud-StatDamage", "Damage");
    this.Text("Cyberbane-Hud-StatChrome", "Chrome");
    this.Text("Cyberbane-Hud-StatNothingMore", "nothing beyond the numbers above");
    this.Text("Cyberbane-Hud-StatYours", "yours {0}");
    this.Text("Cyberbane-Hud-StatShareOfYou", "{0}% of you");
    this.Text("Cyberbane-Hud-StatAfterFirstCall", "known after their first call");
    // {0} their health, {1} health counted with armour
    this.Text("Cyberbane-Hud-StatHealthValue", "{0} ({1} with armour)");
    // {0} health now, {1} full health, {2} health counted with armour
    this.Text("Cyberbane-Hud-StatHealthOut", "{0} of {1} ({2} armoured)");
    // Damage a second and shares: {0} a number
    this.Text("Cyberbane-Hud-StatDamageValue", "{0} a second");
    this.Text("Cyberbane-Hud-StatAtLeastYours", "at least {0}% of yours");
    this.Text("Cyberbane-Hud-StatOffTheStreet", "like anybody off the street");
    this.Text("Cyberbane-Hud-HelpStatHealth", "Their health, and in brackets what it comes to with their armour, the way damage meets it.");
    this.Text("Cyberbane-Hud-HelpStatArmour", "Their armour: every point takes a little off each hit, up to a point.");
    this.Text("Cyberbane-Hud-HelpStatDamage", "What they deal a second on anybody but you.");
    // {0} your health, {1} counted with armour
    this.Text("Cyberbane-Hud-HelpStatYourHealth", "Yours: {0} health, {1} with armour.");
    this.Text("Cyberbane-Hud-HelpStatYourDamage", "Yours: {0} a second with your best weapon.");
    // {0} the least their rank gives them, {1} what a Legend gets, both in percent
    this.Text("Cyberbane-Hud-HelpStatRankShare", "Their rank keeps them at {0}% of you at least; a Legend gets to {1}% and a match for MaxTac.");
    this.Text("Cyberbane-Hud-HelpStatNotSeen", "Their own numbers show once they have been out with you.");
    // {0} what changes ("armour"), {1} before, {2} after
    this.Text("Cyberbane-Hud-ChangeNumbers", "{0} {1} to {2}");
    // {0} before, {1} after
    this.Text("Cyberbane-Hud-ChangeDamage", "Damage {0} to {1} a second");
    this.Text("Cyberbane-Hud-HelpStatChrome", "What their chrome adds besides the numbers above.");
    this.Text("Cyberbane-Hud-StatRank", "Rank");
    this.Text("Cyberbane-Hud-HelpRankBar", "The bar is fights won towards their next rank. Training counts as a rank of its own.");
    this.Text("Cyberbane-Hud-SlotWeapon", "Weapon");
    this.Text("Cyberbane-Hud-SlotEmptyGive", "none: click to give one");
    // {0} a number
    this.Text("Cyberbane-Hud-SlotChrome", "Chrome {0}");
    this.Text("Cyberbane-Hud-SlotEmptyChrome", "empty: click to put chrome in");
    this.Text("Cyberbane-Hud-HelpBack", "One screen back.");
    this.Text("Cyberbane-Hud-OneChromeOnlyYours", "One more piece of your chrome isn't here: it only works for you.");
    this.Text("Cyberbane-Hud-ChromeOnlyYours", "{0} more pieces of your chrome aren't here: they only work for you.");
    // {0} a name, {1} temperament, {2} rank, {3} loyalty number, {4} loyalty word
    this.Text("Cyberbane-Hud-RosterLine", "{0}: {1}, {2}, loyalty {3} ({4}).");
    this.Text("Cyberbane-Hud-RosterSecond", " Your second.");
    // {0} CrewLife-Ask*Short
    this.Text("Cyberbane-Hud-RosterAsking", " Asking you for {0}.");
    this.Text("Cyberbane-Hud-RosterSeeMember", "\nTheir file is on the Member view.\n");
    // {0} a count
    this.Text("Cyberbane-Hud-AndMore", " and {0} more");
    // {0} what they put in or carry, {1} before, {2} after
    this.Text("Cyberbane-Hud-ChangeFromTo", "{0} x{1} to x{2}");
    this.Text("Cyberbane-Hud-StatArmourWord", "Armour");
    this.Text("Cyberbane-Hud-StatDamageWord", "Damage");
    this.Text("Cyberbane-Hud-StatHealthWord", "Health");
    // {0} a way of fighting, small
    this.Text("Cyberbane-Hud-HelpWeaponInHand", "They'd carry it into a fight, as a {0}.");
    // {0} a way of fighting, small; {1} a grade, small
    this.Text("Cyberbane-Hud-HelpWeaponPick", "They'd fight as a {0}, with {1}-grade damage. The weapon stays yours, kept for them.");
    // {0} a temperament
    this.Text("Cyberbane-Hud-MemberTemper", "{0}. ");
    // {0} state, {1} loyalty number, {2} loyalty word
    this.Text("Cyberbane-Hud-MemberNow", "{0}. Loyalty {1} of 100: {2}.\n");
    this.Text("Cyberbane-Hud-MemberSecond", "Your second: they speak for the crew and lead its wars.\n");
    // {0} CrewLife-Ask*Short, {1} hours
    this.Text("Cyberbane-Hud-MemberAsking", "Asking you for {0}, {1} more hours to answer.\n");
    // {0} rank, {1} its number, {2} CrewLife-Gains*
    this.Text("Cyberbane-Hud-MemberRank", "{0}, rank {1} of 6. {2}\n");
    // {0} CrewLife-Gains*
    this.Text("Cyberbane-Hud-MemberNextBrings", " Then: {0}\n");
    this.Text("Cyberbane-Hud-MemberStory", "THEIR STORY\n");
    // {0} a name
    this.Text("Cyberbane-Hud-PageSecond", "\nYour second: {0}.");
    this.Text("Cyberbane-Hud-PageNoSecond", "\nNo second yet: pick one in a member's orders.");
    // {0} CrewWar wars on word
    this.Text("Cyberbane-Hud-PageWars", "\nAt war: {0}.");
    // {0} a first name, {1} the hour, {2} a district
    this.Text("Cyberbane-Hud-PageFuneral", "\n{0} is buried tomorrow at {1}, in {2}.");
    // {0} a district
    this.Text("Cyberbane-Hud-PageHome", "\nThe crew's home: {0}.");
    this.Text("Cyberbane-Hud-OneOfYours", "One of yours");
    this.Text("Cyberbane-RivalTimeline-Made", "made a name off you");
    this.Text("Cyberbane-RivalTimeline-Escaped", "got away from you");
    this.Text("Cyberbane-RivalTimeline-Spared", "you let them live");
    this.Text("Cyberbane-RivalTimeline-KilledV", "put you down");
    this.Text("Cyberbane-RivalTimeline-Climbed", "climbed a rank");
    this.Text("Cyberbane-RivalTimeline-Slain", "died");
    this.Text("Cyberbane-RivalTimeline-ScarredCrew", "hurt one of your crew");
    this.Text("Cyberbane-RivalTimeline-LostThem", "you lost them");
    this.Text("Cyberbane-RivalTimeline-Card", "left you a calling card");
    this.Text("Cyberbane-RivalTimeline-Turned", "turned on their own gang");
    // {0} a district, {1} RivalTimeline-* above
    this.Text("Cyberbane-RivalTimeline-PlaceWord", "{0}: {1}.");
    // {0} the moments, in order
    this.Text("Cyberbane-RivalTimeline-Line", "Between you: {0}\n");
    // {0} a Rival
    this.Text("Cyberbane-RivalTimeline-CardPin", "{0}'s calling card");
    // {0} a district
    this.Text("Cyberbane-RivalTimeline-CardText", "Left you something in {0}. It's on your map. Come and see what I think of you.");
    // {0} a Rival, {1} eddies
    this.Text("Cyberbane-RivalTimeline-CardFound", "{0} left their mark here, and {1} eddies with a note: \"for the flowers\".");
    // {0} a gang
    this.Text("Cyberbane-RivalTimeline-TurnText", "{0} threw me out after what you did to me. I owe them nothing now. Maybe I owe you.");
    // The same, when they will text V tips on their old gang. {0} a gang
    this.Text("Cyberbane-RivalTimeline-TurnTextTips", "{0} threw me out after what you did to me. I owe them nothing now. I still hear things. Now you will too.");
    // {0} a Rival
    this.Text("Cyberbane-RivalTimeline-HuntsCrew", "{0} was waiting for me on the job. Same one who put me down last time. They're after me.");
    this.Text("Cyberbane-TalkMore-AskWhatAmIWorth", "[The price on my head] So how bad we talkin'?");
    this.Text("Cyberbane-TalkMore-WorthNothing1", "Right now? Nobody's paying for you. Give it time.");
    this.Text("Cyberbane-TalkMore-WorthNothing2", "No price on you. Not yet, anyway.");
    // {0} eddies
    this.Text("Cyberbane-TalkMore-WorthNoName", "{0} eddies. Nobody's saying who's paying.");
    // {0} eddies, {1} who pays
    this.Text("Cyberbane-TalkMore-Worth1", "{0} eddies, last I heard. {1} put it up.");
    // {0} who pays, {1} eddies
    this.Text("Cyberbane-TalkMore-Worth2", "{0} want you gone. {1} eddies to whoever does it.");
    // {0} a History line, a whole sentence of its own (capital first letter, full stop)
    this.Text("Cyberbane-TalkMore-Heard", "I heard about you. {0}");
    // {0} a first name
    this.Text("Cyberbane-TalkMore-AskAbout", "[Ask] What do you make of {0}?");
    this.Text("Cyberbane-TalkMore-OtherSame", "{0}? Same as me. We get each other.");
    this.Text("Cyberbane-TalkMore-OtherCarefulOnHot", "{0} goes in before thinking. One day that gets one of us killed.");
    this.Text("Cyberbane-TalkMore-OtherHotOnCareful", "{0} thinks too much. Fights don't wait for you to make up your mind.");
    this.Text("Cyberbane-TalkMore-OtherOnMoney", "{0}? Counts every eddie. Watch who's paying them more.");
    // {0} a first name, {1} a gang
    this.Text("Cyberbane-TalkMore-OtherOnOldGang", "{0} still talks about {1} like they never left. Makes me wonder.");
    this.Text("Cyberbane-TalkMore-OtherFine", "{0}'s alright. Pulls their weight.");
    this.Text("Cyberbane-TalkMore-OtherBetter", " Better than me in a fight, I'll give them that.");
    this.Text("Cyberbane-TalkMore-OtherScarred", " Taken more hits than anybody. Still standing.");
    // {0} the boss, {1} the gang's message
    this.Text("Cyberbane-GangBosses-Signed", "{0}: {1}");
    this.Text("Cyberbane-GangBosses-PerksAllied", "they lend you people, sell you leads cheap, warn you who's coming, and their streets are yours to walk");
    this.Text("Cyberbane-GangBosses-PerksFriendly", "they lend you people when you ask, ask you to their sit-downs, and leave you be on their streets");
    this.Text("Cyberbane-GangBosses-PerksNeutral", "they leave you alone unless you give them a reason");
    this.Text("Cyberbane-GangBosses-PerksHostile", "they send crews after you and turn on you in their streets; you can buy them off");
    this.Text("Cyberbane-GangBosses-PerksVendetta", "they send everything they have, their best included, and remember every name you take");
    // {0} the boss
    this.Text("Cyberbane-GangBosses-Boss", "Their boss: {0}.\n");
    this.Text("Cyberbane-GangBosses-BossRival", "Their boss: {0}, one of your Rivals.\n");
    // {0} CrewBosses-Perks*
    this.Text("Cyberbane-GangBosses-Perks", "Where you stand with them now: {0}.\n");
    // {0} the other gang, {1} the time
    this.Text("Cyberbane-GangBosses-Invite", "We sit down with {0} at {1}. It's on your map. Come and stand with us. Your word carries.");
    this.Text("Cyberbane-GangBosses-SpokeFor", "You stood with us at the table. They heard it. We won't forget.");
    // {0} the gang V hurt
    this.Text("Cyberbane-GangBosses-Helped", "Saw what you did to {0}. Whatever you need, ask.");
    // {0} a first name of V's crew
    this.Text("Cyberbane-Whispers-CrewWith1", "That's {0} with 'em. Don't even look.");
    this.Text("Cyberbane-Whispers-CrewWith2", "They brought {0}. That means business.");
    this.Text("Cyberbane-Whispers-CrewWith3", "You heard of {0}? Runs with them now.");
    // {0} V's title
    this.Text("Cyberbane-Whispers-Titled1", "There goes {0}.");
    this.Text("Cyberbane-Whispers-Titled2", "That's {0}. Keep walking.");
    this.Text("Cyberbane-CrewLife-ReplyWonHot", "Told you we'd walk it. Who's next?");
    this.Text("Cyberbane-CrewLife-ReplyWonMoney", "Good. Now let's talk about what it pays.");
    this.Text("Cyberbane-CrewLife-ReplyWonOld", "Never thought I'd see their streets ours. Strange feeling.");
    this.Text("Cyberbane-CrewLife-ReplyWonCareful", "Don't get comfortable. They'll want it back.");
    this.Text("Cyberbane-CrewLife-ReplyWonPlain", "Drinks are on whoever got hit least.");
    this.Text("Cyberbane-CrewLife-ReplyLostHot", "Next time I go in first. Mark it.");
    this.Text("Cyberbane-CrewLife-ReplyLostCareful", "We went in short. Told you we were short.");
    this.Text("Cyberbane-CrewLife-ReplyLostMoney", "And not a single eddie to show for it.");
    this.Text("Cyberbane-CrewLife-ReplyLostPlain", "We'll heal. We'll go back.");
    this.Text("Cyberbane-CrewLife-ReplyDeadHot", "Whoever did it, I want their name. Tonight.");
    this.Text("Cyberbane-CrewLife-ReplyDeadCareful", "Could've been any of us. Watch your backs.");
    this.Text("Cyberbane-CrewLife-ReplyDeadOld", "My old crew used to bury their own the same way. Didn't think I'd miss it.");
    this.Text("Cyberbane-CrewLife-ReplyDeadPlain", "Still can't believe it.");
    this.Text("Cyberbane-CrewLife-ReplyDeadMoney", "Who takes their share now? Somebody had to ask.");
    // {0} a loyalty word, in capitals
    this.Text("Cyberbane-Crew-ScanLoyalty", " / {0}");
    // {0} first names
    this.Text("Cyberbane-Hud-MapCrewLives", "Your crew who live here: {0}.\n");
    // {0} a gang
    this.Text("Cyberbane-Hud-MapCrewWar", "Your crew is at war with {0}, who hold it.\n");
    this.Text("Cyberbane-Hud-MapCounter", "{0} are coming back at your crew's corners here.\n");
    // {0} eddies
    this.Text("Cyberbane-Hud-MapTaxOwed", "The shops here owe your crew {0} eddies: go and collect.\n");
    this.Text("Cyberbane-Hud-MapCrewHome", "Your crew's home is here.\n");
    this.Text("Cyberbane-CrewLife-CounterPin", "{0} coming for your crew's corners");
    // {0} the items below, one after another
    this.Text("Cyberbane-Hud-RightNowBox", "RIGHT NOW: {0}");
    // {0} a gang
    this.Text("Cyberbane-Hud-NowHuntedBy", "{0} have people on you.");
    this.Text("Cyberbane-Hud-NowHunted", "Somebody has people on you.");
    // {0} a gang, {1} a time
    this.Text("Cyberbane-Hud-NowComing", "{0} are sending a crew, {1}.");
    // {0} a gang, {1} a district
    this.Text("Cyberbane-Hud-NowCounter", "{0} are coming for your crew's corners in {1}.");
    // {0} a district
    this.Text("Cyberbane-Hud-NowFuneral", "Your crew buries one of their own in {0}.");
    // {0} a first name, {1} CrewLife-Ask*Short
    this.Text("Cyberbane-Hud-NowAsk", "{0} is asking you for {1}.");
    // {0} a Rival, {1} a district
    this.Text("Cyberbane-Hud-NowCard", "{0} left you something in {1}.");
    // {0} Hud-Log* below
    this.Text("Cyberbane-Hud-LogFilter", "Showing: {0}");
    this.Text("Cyberbane-Hud-LogShowing", "Showing {0} only.\n");
    this.Text("Cyberbane-Hud-LogAll", "everything");
    this.Text("Cyberbane-Hud-LogFights", "fights");
    this.Text("Cyberbane-Hud-LogCrew", "the crew");
    this.Text("Cyberbane-Hud-LogMoney", "money");
    this.Text("Cyberbane-Hud-LogRivals", "Rivals");
    // {0} a gang
    this.Text("Cyberbane-StreetEvents-HeldByAJob", "{0} won't show while there's a job going on right here. Finish it, or come back.");
    this.Text("Cyberbane-Regroup-PullBack", "Pull back! Everybody pull back. We're bringing more.");
    this.Text("Cyberbane-CrewLoiter-OnTheCorner1", "Saw you come by. I'm on the corner down the street if you want me.");
    this.Text("Cyberbane-CrewLoiter-OnTheCorner2", "Hanging out on our streets, keeping an eye out. Come say hi.");
    this.Text("Cyberbane-CrewLoiter-JumpedOnTheCorner", "Got jumped on the corner. I'll live. Give me a few days.");
    this.Text("Cyberbane-CrewLoiter-Coming1", "Saw you on our streets. Coming over.");
    this.Text("Cyberbane-CrewLoiter-Coming2", "You're in our part of town. I'll walk with you a while.");
    this.Text("Cyberbane-CrewLoiter-Coming3", "Spotted you from the corner. On my way.");
    this.Text("Cyberbane-CrewLoiter-Join1", "There you are. Lead the way.");
    this.Text("Cyberbane-CrewLoiter-Join2", "Corner's quiet anyway. I'll walk with you.");
    this.Text("Cyberbane-CrewLoiter-Join3", "Figured you'd come by. Where are we headed?");
    this.Text("Cyberbane-CrewLoiter-Join4", "About time. I was running out of walls to look at.");
    this.Text("Cyberbane-CrewLoiter-Join5", "Good, company. After you.");
    this.Text("Cyberbane-CrewLoiter-WalkOurs1", "Nobody's tried to run us off these streets in a while. Feels good.");
    this.Text("Cyberbane-CrewLoiter-WalkOurs2", "See the guy at the noodle stand? He nods at us now. Used to look away.");
    this.Text("Cyberbane-CrewLoiter-WalkOurs3", "Our block. Still not used to saying that.");
    this.Text("Cyberbane-CrewLoiter-WalkOurs4", "Shops round here pay on time now. Nobody's had to ask twice.");
    this.Text("Cyberbane-CrewLoiter-WalkAway1", "Not our streets. Keep your eyes open.");
    this.Text("Cyberbane-CrewLoiter-WalkAway2", "Somebody's watching us from that window. Probably nothing.");
    this.Text("Cyberbane-CrewLoiter-WalkNight1", "Streets get ideas after dark. Stay close.");
    this.Text("Cyberbane-CrewLoiter-WalkNight2", "Neon's prettier than the people under it, this time of night.");
    this.Text("Cyberbane-CrewLoiter-Walk1", "You ever get used to the noise out here? I don't.");
    this.Text("Cyberbane-CrewLoiter-Walk2", "Somebody's cooking noodles somewhere. Now I'm hungry.");
    this.Text("Cyberbane-CrewLoiter-Walk3", "Anybody starts something, I'm right behind you.");
    this.Text("Cyberbane-CrewLoiter-Walk4", "Nice and quiet. Never lasts, does it.");
    this.Text("Cyberbane-Hud-HelpCancelName", "Leave the name as it was.");
    this.Text("Cyberbane-Hud-HelpCancelNickname", "Leave the nickname as it was. The name you just gave them stays.");
    this.Text("Cyberbane-Hud-HelpSaveNickname", "Save what you typed. Empty takes their nickname away.");
    this.Text("Cyberbane-Hud-HelpSaveName", "Save what you typed. Empty gives back the name they came with.");
    this.Text("Cyberbane-Hud-HelpPayBounty", "Pay off the price on your head, and the hunters after it stand down. Asks twice.");
    this.Text("Cyberbane-Hud-HelpPayOffGang", "Buy this gang off: their crews stop coming for you, for now. Asks twice.");
    this.Text("Cyberbane-Hud-HelpFindRival", "Pay to know where they are lying low, and catch them on your terms. Asks twice.");
    this.Text("Cyberbane-Hud-HelpSendWord", "Name a place, and they come to you there with their people.");
    this.Text("Cyberbane-Hud-HelpForgetRival", "Take this Rival off your board for good. Asks twice.");
    this.Text("Cyberbane-Hud-HelpForgetAll", "Take every Rival off your board. Asks twice.");
    this.Text("Cyberbane-Hud-HelpStoryLedger", "Switch between your story as the street tells it and the street's ledger.");
    this.Text("Cyberbane-Hud-HelpUndo", "Put back everything the last Start over erased. Asks twice.");
    this.Text("Cyberbane-Hud-HelpStartOver", "Erase everything Cyberbane knows of this playthrough and start fresh. Asks twice.");
    this.Text("Cyberbane-Hud-HelpSendWar", "Send the ones you picked to take the gang's streets.");
    this.Text("Cyberbane-Hud-HelpHire", "Pay what they ask and they join your crew.");
    this.Text("Cyberbane-CrewKit-ToughenedByAKillChrome", "a little more health, always on");
    this.Text("Cyberbane-CrewKit-SharperAfterADodgeChrome", "a little more damage, always on");
    this.Text("Cyberbane-CrewLife-Shopkeeper", "Shopkeeper");
    // {0} eddies
    this.Text("Cyberbane-CrewLife-TaxPaid", "Your crew's cut, {0} eddies. Same as always.");
    this.Text("Cyberbane-CrewLife-TaxPaidScared", "{0} eddies. All of it. Please, tell them I paid.");
    // {0} a gang, {1} a district, {2} the hour
    this.Text("Cyberbane-CrewLife-CounterComing", "{0} are coming for our corners in {1}, around {2}. Be there with us, or we lose ground.");
    // {0} a gang
    this.Text("Cyberbane-CrewLife-CounterHere", "You came. {0} are on their way. Stay close.");
    // {0} a district
    this.Text("Cyberbane-CrewLife-CounterHeld", "Held. {0} is still ours, and they know it now.");
    // {0} a gang, {1} a district
    this.Text("Cyberbane-CrewLife-CounterLost", "{0} hit our corners in {1} and nobody was there. We lost ground.");
    this.Text("Cyberbane-LivingStreet-BagmanRanWarning", "Somebody just came at our bagman. He got away with it. We know who you are.");
  }

  protected func DefineGangWar() -> Void {
    // {0} eddies
    this.Text("Cyberbane-GangWar-AskRipperShort", "a ripperdoc, {0} eddies");
    this.Text("Cyberbane-GangWar-AskRipper1", "I'm in bad shape. A ripper could have me back on my feet in no time. {0} eddies. Can you cover it?");
    this.Text("Cyberbane-GangWar-AskRipper2", "This is healing slow. There's a ripper who'd fix me up for {0} eddies. Your call.");
    this.Text("Cyberbane-GangWar-AskShortOfMoney", "You don't have {0} eddies on you. I can wait.");
    this.Text("Cyberbane-GangWar-AskDeclined1", "Fine. Another time.");
    this.Text("Cyberbane-GangWar-AskDeclined2", "Alright. Not happy about it, but alright.");
    this.Text("Cyberbane-GangWar-ReplyPayCut", "Sending {0} eddies now.");
    this.Text("Cyberbane-GangWar-ReplyRipper", "Get patched up. I'll cover the {0}.");
    this.Text("Cyberbane-GangWar-ReplyDayOff", "Take the day.");
    this.Text("Cyberbane-GangWar-ReplyNotNow", "Not now.");
    this.Text("Cyberbane-GangWar-HubSendToRipper", "Pay for a ripperdoc ({0} eddies)");
    this.Text("Cyberbane-GangWar-HubHelpRipper", "They are hurt and asked for a ripperdoc. Paying cuts most of their time out, and they remember who paid.");
    // {0} what happens, {1} the hour, {2} how to skip to it
    this.Text("Cyberbane-GangWar-SkipOffer", "{0} at {1}. {2}");
    // {0} a key
    this.Text("Cyberbane-GangWar-SkipHowKey", "Press {0} to skip to it.");
    this.Text("Cyberbane-GangWar-SkipHowHub", "Skip to it from the Hub's first page.");
    // {0} the hour
    this.Text("Cyberbane-GangWar-SkipButton", "Skip to {0}");
    this.Text("Cyberbane-GangWar-SkipNotNow", "you can't skip time right now.");
    this.Text("Cyberbane-GangWar-SkipAsked", "the clock moves on as soon as you're back in the game.");
    // {0} a Rival
    this.Text("Cyberbane-GangWar-SkipRivalHome", "{0} gets home");
    // {0} the hour
    this.Text("Cyberbane-GangWar-NobodyHomeUntil", "nobody home. They keep hours and are back at {0}.");
    // {0} a gang
    this.Text("Cyberbane-GangWar-SkipCounter", "{0} hit your crew's corners");
    this.Text("Cyberbane-GangWar-Betrayed1", "We stood with you. We remember who turns on their friends.");
    this.Text("Cyberbane-GangWar-Betrayed2", "So that's what your word is worth. You'll pay for this.");
    this.Text("Cyberbane-GangWar-Betrayed3", "Friends yesterday. Today you're just another target.");
    this.Text("Cyberbane-HubWar-Betrayal", "BETRAYAL");
    this.Text("Cyberbane-HubWar-HelpBetrayal", "They count you a friend. Go to war on them and they turn hostile at once, and every other gang that likes you trusts you less.");
  }

  protected func DefineGangWar2() -> Void {
    // {0} a district
    this.Text("Cyberbane-GangWar-WarName", "the {0} war");
    // {0} a gang, {1} the war's name
    this.Text("Cyberbane-GangWar-WeDeclared", "We're at war with {0}. {1} starts now. Give us an order on the Hub, and lead it yourself if you want a piece.");
    this.Text("Cyberbane-GangWar-TheyDeclared", "{0} declared war on us. {1} starts now, and they'll hit us soon. Give us an order on the Hub.");
    this.Text("Cyberbane-GangWar-OrderCorners", "Hit their corners");
    this.Text("Cyberbane-GangWar-OrderStash", "Raid a stash");
    this.Text("Cyberbane-GangWar-OrderLieutenant", "Go after a lieutenant");
    this.Text("Cyberbane-GangWar-OrderScout", "Scout them");
    this.Text("Cyberbane-GangWar-OrderHold", "Hold");
    this.Text("Cyberbane-GangWar-OrderStorm", "Storm their boss");
    this.Text("Cyberbane-GangWar-OrderNone", "No order yet");
    this.Text("Cyberbane-GangWar-HelpCorners", "Take their corners: the front moves, and their takings go into the crew fund.");
    this.Text("Cyberbane-GangWar-HelpStash", "Hit one of their stashes: their money and people drop, and the loot goes into the crew fund. Their losses stay lost for the rest of the war.");
    this.Text("Cyberbane-GangWar-HelpLieutenant", "Go after one of their Rivals where they were last seen. Win and they are dead or taken; lose and one of yours may be hurt or taken.");
    this.Text("Cyberbane-GangWar-HelpScout", "Watch them: their real strength, their next move and where one of their Rivals sleeps. No fighting.");
    this.Text("Cyberbane-GangWar-HelpHold", "No attack. Their next move meets the crew at full strength.");
    this.Text("Cyberbane-GangWar-HelpStorm", "The last move: their boss's place, stormed with you there. Win and the gang is broken and the war is over for good.");
    // {0} the order, {1} where, {2} the hour, {3} who goes
    this.Text("Cyberbane-GangWar-PlanLead", "{0}, {1}. We're waiting there for you until {2}, then we go in without you. {3} with us.");
    this.Text("Cyberbane-GangWar-PlanSend", "{0}, {1}. We go in at {2}. {3} going. Get there first if you want in.");
    // {0} the order, {1} where, {2} the hour
    this.Text("Cyberbane-GangWar-PlaceFound", "Found where it goes down. {0}, {1}, by {2}.");
    this.Text("Cyberbane-GangWar-PlanLeadCall", "{0}, {1}. It's yours to lead: be there by {2}, and whoever's free comes when you call.");
    // {0} a gang, {1} the hour
    this.Text("Cyberbane-GangWar-PlanScout", "We're watching {0}. We'll know what they've got by {1}.");
    this.Text("Cyberbane-GangWar-PlanHold", "We're holding our streets until {1}. Let {0} come to us.");
    this.Text("Cyberbane-GangWar-TheSquads", "the squads");
    this.Text("Cyberbane-GangWar-Nobody", "nobody");
    // {0} a gang
    this.Text("Cyberbane-GangWar-NoShow", "{0} never showed. Nobody of ours got a scratch.");
    this.Text("Cyberbane-GangWar-NoShowLieutenant", "{0} never brought their lieutenant out. Nobody bled for it, nobody won it.");
    this.Text("Cyberbane-GangWar-StormNoShow", "{0} kept their boss behind locked doors and nobody came out to meet us. Give the word again and we go back.");
    this.Text("Cyberbane-GangWar-StormWaits", "{0} can wait. We don't storm their boss without you: give the word again when you can be there.");
    this.Text("Cyberbane-GangWar-StormFailed", "{0} were ready for us at their boss's place. We got torn apart.");
    this.Text("Cyberbane-GangWar-TheyWereWaiting", "They knew we were coming.");
    // {0} first names
    this.Text("Cyberbane-GangWar-HurtTonight", "{0} got hurt.");
    // {0} a gang, {1} eddies
    this.Text("Cyberbane-GangWar-CornersWon", "{0} lost their corners to us.");
    this.Text("Cyberbane-GangWar-CornersWonPaid", "{0} lost their corners to us, and {1} eddies with them. It's in the crew fund.");
    this.Text("Cyberbane-GangWar-CornersEven", "{0} held their corners. Nobody gave an inch.");
    this.Text("Cyberbane-GangWar-CornersLost", "{0} threw us back off their corners.");
    this.Text("Cyberbane-GangWar-StashWon", "{0} are a stash short. {1} eddies of it went into the crew fund, and their money's tight now.");
    this.Text("Cyberbane-GangWar-StashLost", "{0} had their stash guarded better than we thought. We came back with nothing.");
    this.Text("Cyberbane-GangWar-LieutenantWon", "{0} are a lieutenant short.");
    this.Text("Cyberbane-GangWar-LieutenantLost", "{0} kept their lieutenant. We came back with nothing.");
    // {0} a Rival, {1} their gang, starting the sentence
    this.Text("Cyberbane-GangWar-LieutenantKilled", "{0} is dead. {1} are a lieutenant short.");
    this.Text("Cyberbane-GangWar-AtTheHouse", "at the house");
    // {0} a first name
    this.Text("Cyberbane-GangWar-WalkedAfterRout", "{0} is gone. Said they're done after that one.");
    // {0} a gang, {1} their strength
    this.Text("Cyberbane-GangWar-Scouted", "We've watched {0}: about {1} strong, and we'll know their next move before it comes.");
    this.Text("Cyberbane-GangWar-ScoutCaught", "{0} spotted our people watching. Nothing learned.");
    // {0} a Rival
    this.Text("Cyberbane-GangWar-TookRival", "We've got {0}. Alive. They'll be worth something.");
    // {0} a gang, {1} a district, {2} the hour
    this.Text("Cyberbane-GangWar-MoveCornerTold", "{0} are coming for our corners in {1}. They hit at {2}. Get there first and we fight it together.");
    // {0} a gang, {1} a district
    this.Text("Cyberbane-GangWar-MoveCornerNow", "{0} are hitting our corners in {1} right now! Get over here!");
    // {0} a gang, {1} a first name
    this.Text("Cyberbane-GangWar-MoveAmbushTold", "Word is {0} want to jump {1} on a job.");
    // {0} a gang, {1} the hour
    this.Text("Cyberbane-GangWar-MoveRaidTold", "{0} are coming for the house at {1}. Be there.");
    // {0} a gang
    this.Text("Cyberbane-GangWar-MoveRaidNow", "{0} are at the house right now! Get back here!");
    // {0} a gang, {1} a first name
    this.Text("Cyberbane-GangWar-MovePriceTold", "{0} put a price on {1}. Keep them close.");
    this.Text("Cyberbane-GangWar-MoveLeanTold", "{0} are leaning on our friends to stay out of it.");
    // {0} a gang, {1} another gang
    this.Text("Cyberbane-GangWar-MoveCoalitionTold", "{0} are talking to {1}. They want them in on this.");
    this.Text("Cyberbane-GangWar-MoveCalledOff", "Whatever {0} had planned, it's off. Nobody left to lead it.");
    // {0} a gang, {1} a district
    this.Text("Cyberbane-GangWar-MoveCornerHeld", "{0} hit our corners in {1}. We held.");
    this.Text("Cyberbane-GangWar-MoveCornerLost", "{0} hit our corners in {1}. We lost ground.");
    // {0} a gang, {1} a first name
    this.Text("Cyberbane-GangWar-MoveAmbushFailed", "{0} tried to jump {1} on a job. It didn't work.");
    this.Text("Cyberbane-GangWar-MoveAmbushHurt", "{0} jumped {1} on a job. They're hurt.");
    this.Text("Cyberbane-GangWar-MoveRaidHeld", "{0} came at the house. They didn't get in.");
    // {0} a gang, {1} eddies
    this.Text("Cyberbane-GangWar-MoveRaidLost", "{0} hit the house. They took {1} eddies from the crew fund.");
    // {0} a gang, {1} a first name
    this.Text("Cyberbane-GangWar-MovePriceFailed", "{0} put a price on {1}. Nobody collected.");
    this.Text("Cyberbane-GangWar-MovePriceHit", "{0} put a price on {1}, and somebody tried. {1} is hurt.");
    // {0} a gang, {1} another gang
    this.Text("Cyberbane-GangWar-MoveLeanDone", "{0} leaned on {1}. They're keeping out of it.");
    this.Text("Cyberbane-GangWar-MoveCoalitionDone", "{0} brought {1} in against us.");
    // {0} the gang the crew is at war with
    this.Text("Cyberbane-GangWar-AllyIn", "We're in. {0} won't know what hit them.");
    this.Text("Cyberbane-GangWar-TheyAskTerms", "Enough. Name your terms.");
    // {0} what they want
    this.Text("Cyberbane-GangWar-TheyDemandTerms", "You're done. {0}, and it stops.");
    // {0} eddies
    this.Text("Cyberbane-GangWar-TermsTribute", "{0} eddies a week");
    this.Text("Cyberbane-GangWar-TermsGround", "their streets");
    // {0} a Rival
    this.Text("Cyberbane-GangWar-TermsHandOver", "{0}, handed over");
    this.Text("Cyberbane-GangWar-ALieutenant", "a lieutenant");
    this.Text("Cyberbane-GangWar-TermsClient", "they work for us");
    // {0} eddies
    this.Text("Cyberbane-GangWar-TermsPay", "{0} eddies");
    this.Text("Cyberbane-GangWar-TermsGiveGround", "your ground back");
    this.Text("Cyberbane-GangWar-TermsGiveSomebody", "one of yours");
    this.Text("Cyberbane-GangWar-ToTheEnd", "Then we finish it.");
    // {0} eddies
    this.Text("Cyberbane-GangWar-CantPayDemand", "you can't cover {0} eddies between the crew fund and your pocket.");
    this.Text("Cyberbane-GangWar-DemandRefused", "Then we keep bleeding you.");
    // {0} the war's name, {1} a gang
    this.Text("Cyberbane-GangWar-EndTerms", "{0} is over. {1} took our terms.");
    this.Text("Cyberbane-GangWar-EndBroken", "{0} is over. {1} are finished, and their streets are open.");
    this.Text("Cyberbane-GangWar-EndLostTerms", "{0} is over. We gave {1} what they wanted. Not our best day.");
    this.Text("Cyberbane-GangWar-EndRouted", "{0} is over. {1} beat us.");
    this.Text("Cyberbane-GangWar-EndCalledOff", "We called off {0}. {1} won't forget it.");
    // {0} the war's name, {1} the gang: the war ends because V sided with that gang in Street Allegiance.
    this.Text("Cyberbane-GangWar-EndAllegiance", "{0} is over. You stand with {1} now, so we stand down.");
    // {0} the winner, {1} the loser, {2} the war's name
    this.Text("Cyberbane-GangWar-StreetSaysWon", "{0} beat {1}. {2} is over.");
    this.Text("Cyberbane-GangWar-StreetSaysLost", "{0} beat {1}. {2} is over.");
    this.Text("Cyberbane-GangWar-RivalSwears", "This isn't over. Not for me.");
    // {0} a gang, {1} eddies
    this.Text("Cyberbane-GangWar-TributeIn", "{0} paid their tribute: {1} eddies.");
    this.Text("Cyberbane-GangWar-BrokeTerms", "Our deal's done. We're coming back for what's ours.");
    // {0} a first name, {1} eddies
    this.Text("Cyberbane-GangWar-CaptivePrice", "We've got {0}. {1} eddies and they walk. Or come and try your luck.");
    this.Text("Cyberbane-GangWar-RescuedThanks", "You came for me. I won't forget that.");
    this.Text("Cyberbane-GangWar-FreedThanks", "I'm out. Thanks for getting me back.");
    // {0} a first name
    this.Text("Cyberbane-GangWar-CaptiveTalked", "{0} is back, but they broke first. Whatever we plan next, they know.");
    this.Text("Cyberbane-GangWar-CaptiveKilled", "{0} is dead. You took too long.");
    this.Text("Cyberbane-GangWar-FrontWinning", "winning");
    this.Text("Cyberbane-GangWar-FrontAhead", "ahead");
    this.Text("Cyberbane-GangWar-FrontEven", "even");
    this.Text("Cyberbane-GangWar-FrontBehind", "behind");
    this.Text("Cyberbane-GangWar-FrontLosing", "losing");
    this.Text("Cyberbane-GangWar-WearyFresh", "fresh");
    this.Text("Cyberbane-GangWar-WearyTired", "tired");
    this.Text("Cyberbane-GangWar-WearyDone", "spent");
    // {0} the gang, capital first letter, {1} why not yet
    this.Text("Cyberbane-GangWar-FightHeld", "{0} won't come at you yet: {1}.");
    // {0} the gang
    this.Text("Cyberbane-GangWar-FightHere", "Here they come: {0}, all of them. We're with you.");
    this.Text("Cyberbane-GangWar-FightHereWaves", "Here come {0}, and there's more behind them. Hold this place!");
    this.Text("Cyberbane-GangWar-WaveMore", "More of {0} coming in! Stay on them!");
    this.Text("Cyberbane-GangWar-WaveLast", "That's the last of {0}, and they brought their best. Finish it!");
    this.Text("Cyberbane-GangWar-FightSpoils", "They left their gear behind. The crew grabbed what was worth taking: it's yours.");
    // {0} the order, {1} a gang, {2} the hour
    this.Text("Cyberbane-GangWar-OrderPin", "{0}: {1}, by {2}");
    // {0} a gang, {1} the hour
    this.Text("Cyberbane-GangWar-MovePin", "{0} hit here by {1}");
    // {0} a first name
    this.Text("Cyberbane-GangWar-HeldPin", "{0} is held here");
    // {0} a first name, {1} a district
    this.Text("Cyberbane-GangWar-RunsIt", "{0} runs {1}");
    // {0} a place
    this.Text("Cyberbane-GangWar-UpgradeTraining", "A training room");
    this.Text("Cyberbane-GangWar-UpgradeArmoury", "An armoury");
    this.Text("Cyberbane-GangWar-UpgradeCar", "A second car");
    this.Text("Cyberbane-GangWar-UpgradeSafehouse", "A stronghold");
    this.Text("Cyberbane-GangWar-UpgradeTrainingHelp", "Training a member up a rank takes less time.");
    this.Text("Cyberbane-GangWar-UpgradeArmouryHelp", "Crates of guns and chrome at the best quality you can find right now, delivered to your stronghold's stash every week. Every member also counts for more in a war.");
    this.Text("Cyberbane-GangWar-UpgradeCarHelp", "A car of the crew's own is always ready when they follow you.");
    this.Text("Cyberbane-GangWar-UpgradeSafehouseHelp", "One of your homes becomes the crew's: a few of them are there whenever you come home, and the hurt heal faster. A gang at war with the crew raids it: you meet them at the building's fast travel terminal. Pick which home on the next screen.");
    this.Text("Cyberbane-GangWar-NoKitty", "the crew fund is empty.");
    this.Text("Cyberbane-GangWar-AlreadyBought", "the crew already has that.");
    // {0} eddies, {1} eddies a week
    this.Text("Cyberbane-GangWar-KittyShort", "the crew fund can't cover {0} eddies and still pay the squads' {1} a week.");
    this.Text("Cyberbane-GangWar-TierFriends", "a few friends");
    this.Text("Cyberbane-GangWar-TierCrew", "a crew");
    this.Text("Cyberbane-GangWar-TierGang", "a gang");
    this.Text("Cyberbane-GangWar-TierPower", "a power in the city");
    // {0} another gang
    this.Text("Cyberbane-GangWar-BossAsksHelp", "{0} have been moving on us. Your crew could settle it, and we'd stand with you.");
    this.Text("Cyberbane-GangWar-MarkLeg", "a bad leg");
    this.Text("Cyberbane-GangWar-MarkNerves", "nerves");
    this.Text("Cyberbane-GangWar-MarkArm", "a lost arm");
    this.Text("Cyberbane-GangWar-MarkLegLine", "My leg's not right since. I'll live, but I won't run like I did.");
    this.Text("Cyberbane-GangWar-MarkNervesLine", "I keep hearing it. The shots. I'm fine. Mostly.");
    this.Text("Cyberbane-GangWar-MarkArmLine", "They took my arm. Get me chrome and I'm back.");
    // {0} a first name
    this.Text("Cyberbane-GangWar-Retired", "{0} is done. Out alive, and still around if we need them.");
    this.Text("Cyberbane-GangWar-RetiredText1", "Quiet out here. Good quiet. Hope you're still standing.");
    this.Text("Cyberbane-GangWar-RetiredText2", "Saw your crew on the corner the other day. Brought back memories.");
    this.Text("Cyberbane-GangWar-RetiredText3", "Still owe you for getting me out in one piece.");
    // {0} a neighbourhood, {1} a gang
    this.Text("Cyberbane-GangWar-HoodTaken", "{0} is ours. {1} are out of it.");
    this.Text("Cyberbane-GangWar-HoodLost", "We lost {0}. {1} have it back.");
    this.Text("Cyberbane-GangWar-HoodHere", "{0}, held by {1}");
    this.Text("Cyberbane-GangWar-SquadGuns", "Fighters");
    this.Text("Cyberbane-GangWar-SquadEyes", "Lookouts");
    this.Text("Cyberbane-GangWar-SquadKnives", "Hitters");
    this.Text("Cyberbane-GangWar-SquadRunners", "Hustlers");
    this.Text("Cyberbane-GangWar-SquadWatch", "Guards");
    this.Text("Cyberbane-GangWar-SquadCutters", "Medics");
    this.Text("Cyberbane-GangWar-SquadGunsHelp", "The crew's muscle. They take ground and hold it, and add weight to every fight. Between wars they guard the crew's streets.");
    this.Text("Cyberbane-GangWar-SquadEyesHelp", "They watch the enemy: how strong they are, what they plan next, where their people sleep. Every order goes better with them, and their people show on your map in a fight.");
    this.Text("Cyberbane-GangWar-SquadKnivesHelp", "They take out one person at a time: the enemy's lieutenants first, which can call off the gang's plans. Between wars they take paid contracts.");
    this.Text("Cyberbane-GangWar-SquadRunnersHelp", "They make money: raids on enemy stashes, and the crew fund filled between wars. They pay their own way.");
    this.Text("Cyberbane-GangWar-SquadWatchHelp", "They protect what the crew has: ground stays taken, the crew's corners and your home are defended, and more tax comes in.");
    this.Text("Cyberbane-GangWar-SquadCuttersHelp", "They keep people alive: fewer of the crew die, the hurt heal sooner, and a downed member gets back up once in a fight.");
    this.Text("Cyberbane-GangWar-NoLeader", "Leaderless");
    // {0} a first name, {1} the kind
    this.Text("Cyberbane-GangWar-SquadName", "{0}'s {1}");
    // {0} a squad, {1} its job in the war
    this.Text("Cyberbane-GangWar-SquadTonight", "{0}: {1}");
    this.Text("Cyberbane-GangWar-MissingEyes", "No lookouts: the crew goes in blind.");
    this.Text("Cyberbane-GangWar-MissingWatch", "No guards: ground taken slips back.");
    this.Text("Cyberbane-GangWar-MissingCutters", "No medics: every hurt takes longer.");
    this.Text("Cyberbane-GangWar-JobTheOrder", "on the order");
    this.Text("Cyberbane-GangWar-JobEyes", "watching them");
    this.Text("Cyberbane-GangWar-JobKnives", "after their people");
    this.Text("Cyberbane-GangWar-JobRunners", "on their money");
    this.Text("Cyberbane-GangWar-JobWatch", "holding our streets");
    this.Text("Cyberbane-GangWar-JobCutters", "patching us up");
    this.Text("Cyberbane-GangWar-JobGuns", "backing the order");
    this.Text("Cyberbane-GangWar-ReportGuarded", "kept our streets");
    this.Text("Cyberbane-GangWar-ReportLead", "found where one of theirs sleeps");
    this.Text("Cyberbane-GangWar-ReportCutPaid", "kept the cut paid");
    // {0} eddies
    this.Text("Cyberbane-GangWar-ReportContract", "took a contract, {0} eddies");
    // {0} a gang
    this.Text("Cyberbane-GangWar-ReportKnives", "thinned out {0}");
    // {0} eddies
    this.Text("Cyberbane-GangWar-ReportRunners", "brought in {0} eddies");
    // {0} a squad, {1} how many
    this.Text("Cyberbane-GangWar-ReportUnpaid", "{0} went unpaid and {1} walked");
    // {0} how many
    this.Text("Cyberbane-GangWar-ReportHeads", "{0} new heads across the squads.");
    // {0} what happened
    this.Text("Cyberbane-GangWar-Report", "The day's report: {0}");
    // A new squad's leader, one line for each kind of squad.
    this.Text("Cyberbane-GangWar-SquadFormedGuns", "I've got a few people of my own now. Fighters. Point us at anybody.");
    this.Text("Cyberbane-GangWar-SquadFormedEyes", "I've got a few people of my own now. Lookouts. Nothing moves on our streets without us seeing it.");
    this.Text("Cyberbane-GangWar-SquadFormedKnives", "I've got a few people of my own now. Hitters. Give us a name and it goes away.");
    this.Text("Cyberbane-GangWar-SquadFormedRunners", "I've got a few people of my own now. Hustlers. Money's going to start coming in.");
    this.Text("Cyberbane-GangWar-SquadFormedWatch", "I've got a few people of my own now. Guards. Our corners and your place are covered.");
    this.Text("Cyberbane-GangWar-SquadFormedCutters", "I've got a few people of my own now. Medics. Fewer of us go home in a bag.");
    // {0} how many
    this.Text("Cyberbane-GangWar-SquadTurned", "And {0} of their people went with them.");
    // {0} a squad
    this.Text("Cyberbane-GangWar-SquadBrokeUp", "{0} broke up. Its people went where there was room.");
    // {0} heads, {1} the most, {2} skill, {3} morale
    this.Text("Cyberbane-GangWar-SquadLine", "{0} of {1}, {2}, morale {3}");
    this.Text("Cyberbane-GangWar-SkillGreen", "green");
    this.Text("Cyberbane-GangWar-SkillGood", "good");
    this.Text("Cyberbane-GangWar-SkillSharp", "sharp");
    this.Text("Cyberbane-GangWar-MoraleLow", "low");
    this.Text("Cyberbane-GangWar-MoraleSteady", "steady");
    this.Text("Cyberbane-GangWar-MoraleHigh", "high");
    // What each kind of squad can do between wars, three each.
    // {0} who is coming
    this.Text("Cyberbane-GangWar-EyesWarn", "Our lookouts saw {0} heading your way.");
    this.Text("Cyberbane-GangWar-KnivesStoppedHunter", "A hunter was on the way for you. Our hitters got to them first.");
    // {0} a district
    this.Text("Cyberbane-GangWar-GunsHeldCorners", "They came for our corners in {0}. Our fighters held them off.");
    this.Text("Cyberbane-GangWar-Standing1-0", "Guard the crew's streets");
    this.Text("Cyberbane-GangWar-Standing1-1", "Meet counterattacks");
    this.Text("Cyberbane-GangWar-Standing1-2", "Back the crew's jobs");
    this.Text("Cyberbane-GangWar-Standing2-0", "Warn you of trouble");
    this.Text("Cyberbane-GangWar-Standing2-1", "Find where Rivals sleep");
    this.Text("Cyberbane-GangWar-Standing2-2", "Catch loose tongues");
    this.Text("Cyberbane-GangWar-Standing3-0", "Take contracts");
    this.Text("Cyberbane-GangWar-Standing3-1", "Thin out your worst enemy");
    this.Text("Cyberbane-GangWar-Standing3-2", "Answer hunters who keep coming");
    this.Text("Cyberbane-GangWar-Standing4-0", "Sell goods");
    this.Text("Cyberbane-GangWar-Standing4-1", "Keep the cut paid");
    this.Text("Cyberbane-GangWar-Standing4-2", "Run the crew's cars");
    this.Text("Cyberbane-GangWar-Standing5-0", "Collect the street tax");
    this.Text("Cyberbane-GangWar-Standing5-1", "Keep order on the crew's streets");
    this.Text("Cyberbane-GangWar-Standing5-2", "Guard your home");
    this.Text("Cyberbane-GangWar-Standing6-0", "Heal the crew faster");
    this.Text("Cyberbane-GangWar-Standing6-1", "Bring the wounded back");
    this.Text("Cyberbane-GangWar-Standing6-2", "Keep the taken alive longer");
  }

  // Each gang's own words for its price. {0} is always an amount of eddies; the Refused lines have no slot.
  protected func DefineGangPrice() -> Void {
    // the Valentinos
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Valentinos-Demand1", "We haven't forgotten you, ese. {0} eddies and la familia lets it go.");
    this.Text("Cyberbane-GangPrice-Valentinos-Demand2", "You've been disrespecting the barrio. {0} eddies says you're sorry. Think about it, hermano.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Valentinos-Sworn1", "Every Valentino in Heywood knows your face. {0} eddies, or you keep looking over your shoulder.");
    this.Text("Cyberbane-GangPrice-Valentinos-Sworn2", "You bled la familia. {0} eddies is the only reason we'd ever let that go.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Valentinos-Ask1", "Or you send {0} eddies, con respeto, and this stops.");
    this.Text("Cyberbane-GangPrice-Valentinos-Ask2", "Unless {0} eddies finds its way to us first, mano.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Valentinos-Broken1", "We've buried too many, ese. {0} eddies for the funerals and we're done.");
    // you paid
    this.Text("Cyberbane-GangPrice-Valentinos-Paid1", "{0} eddies. That's respect. Walk our streets, just don't make us regret it.");
    // you said no
    this.Text("Cyberbane-GangPrice-Valentinos-Refused1", "Then pray, cabrón. We'll be seeing you.");
    this.Text("Cyberbane-GangPrice-Valentinos-Refused2", "Your choice, ese. Remember you made it.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Valentinos-CantPay1", "{0} eddies, hermano. Come back when your pockets match your mouth.");
    // the Tyger Claws
    // putting their price to you
    this.Text("Cyberbane-GangPrice-TygerClaws-Demand1", "This can still be settled as business. {0} eddies, and you are no longer our concern.");
    this.Text("Cyberbane-GangPrice-TygerClaws-Demand2", "The Claws have long memories and short patience. {0} eddies buys you some of both.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-TygerClaws-Sworn1", "You have cost us face. {0} eddies is what face costs.");
    this.Text("Cyberbane-GangPrice-TygerClaws-Sworn2", "Every Claw in Japantown carries your picture. {0} eddies takes it down.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-TygerClaws-Ask1", "Or {0} eddies, and we consider the matter closed.");
    this.Text("Cyberbane-GangPrice-TygerClaws-Ask2", "Unless you would rather pay. {0} eddies.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-TygerClaws-Broken1", "We are not too proud to end this. {0} eddies, and the Claws withdraw.");
    // you paid
    this.Text("Cyberbane-GangPrice-TygerClaws-Paid1", "{0} eddies, received. The matter is closed. Do not reopen it.");
    // you said no
    this.Text("Cyberbane-GangPrice-TygerClaws-Refused1", "Then we will do this the other way.");
    this.Text("Cyberbane-GangPrice-TygerClaws-Refused2", "Disappointing. You will be seen to.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-TygerClaws-CantPay1", "You do not have {0} eddies. Do not waste our time until you do.");
    // Maelstrom
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Maelstrom-Demand1", "Meat with a price tag. {0} eddies and we stop counting your parts.");
    this.Text("Cyberbane-GangPrice-Maelstrom-Demand2", "We can hear you through the static. {0} eddies makes the noise stop.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Maelstrom-Sworn1", "You broke our chrome. {0} eddies, or we take yours out piece by piece.");
    this.Text("Cyberbane-GangPrice-Maelstrom-Sworn2", "Every optic in Northside is looking for you. {0} eddies and they look away.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Maelstrom-Ask1", "Or pay {0} eddies, meat. Your call.");
    this.Text("Cyberbane-GangPrice-Maelstrom-Ask2", "Unless {0} eddies hits our account first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Maelstrom-Broken1", "Too many of us in the scrap pile. {0} eddies, and we stop.");
    // you paid
    this.Text("Cyberbane-GangPrice-Maelstrom-Paid1", "{0} eddies. Clean transfer. You're off the list, meat. For now.");
    // you said no
    this.Text("Cyberbane-GangPrice-Maelstrom-Refused1", "Good. We wanted your chrome anyway.");
    this.Text("Cyberbane-GangPrice-Maelstrom-Refused2", "Then we'll see what you look like on the inside.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Maelstrom-CantPay1", "{0} eddies, meat. You don't have it. Come back when you do.");
    // 6th Street
    // putting their price to you
    this.Text("Cyberbane-GangPrice-SixthStreet-Demand1", "Listen up, soldier. {0} eddies and the patrols stand down.");
    this.Text("Cyberbane-GangPrice-SixthStreet-Demand2", "This neighborhood keeps score. {0} eddies settles yours.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-SixthStreet-Sworn1", "You've been hitting our people like it's a war zone. {0} eddies, or we treat it like one.");
    this.Text("Cyberbane-GangPrice-SixthStreet-Sworn2", "Every patrol from Santo Domingo to Arroyo has your face. {0} eddies takes it off the board.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-SixthStreet-Ask1", "Or wire {0} eddies and we call off the patrol.");
    this.Text("Cyberbane-GangPrice-SixthStreet-Ask2", "Unless {0} eddies reaches the post first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-SixthStreet-Broken1", "We've lost good people. {0} eddies, and we stand down. For real this time.");
    // you paid
    this.Text("Cyberbane-GangPrice-SixthStreet-Paid1", "{0} eddies, confirmed. Ceasefire's on. Don't be the one who breaks it.");
    // you said no
    this.Text("Cyberbane-GangPrice-SixthStreet-Refused1", "Roger that. See you on the street.");
    this.Text("Cyberbane-GangPrice-SixthStreet-Refused2", "Your funeral, soldier.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-SixthStreet-CantPay1", "You're short. {0} eddies, or don't waste the post's time.");
    // the Animals
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Animals-Demand1", "You hit hard, I'll give you that. {0} eddies and the boys leave you alone.");
    this.Text("Cyberbane-GangPrice-Animals-Demand2", "{0} eddies. Cheaper than the hospital bill, trust me.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Animals-Sworn1", "The pack wants your bones. {0} eddies, and maybe I can hold them back.");
    this.Text("Cyberbane-GangPrice-Animals-Sworn2", "You broke some of ours. {0} eddies, or we break you back. Simple.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Animals-Ask1", "Or pay {0} eddies and walk away in one piece.");
    this.Text("Cyberbane-GangPrice-Animals-Ask2", "Unless {0} eddies shows up first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Animals-Broken1", "The pack's hurting. {0} eddies and we call it.");
    // you paid
    this.Text("Cyberbane-GangPrice-Animals-Paid1", "{0} eddies. Fine. You're off the menu.");
    // you said no
    this.Text("Cyberbane-GangPrice-Animals-Refused1", "Good. I was hoping you'd say that.");
    this.Text("Cyberbane-GangPrice-Animals-Refused2", "Then we do it the fun way.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Animals-CantPay1", "Where's the {0} eddies? Don't come back empty-handed.");
    // the Voodoo Boys
    // putting their price to you
    this.Text("Cyberbane-GangPrice-VoodooBoys-Demand1", "The Net remembers you. {0} eddies, and it forgets.");
    this.Text("Cyberbane-GangPrice-VoodooBoys-Demand2", "The loa have named a price for you. {0} eddies.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-VoodooBoys-Sworn1", "We have been inside your life for days. {0} eddies, and we leave.");
    this.Text("Cyberbane-GangPrice-VoodooBoys-Sworn2", "Every screen in Pacifica shows us where you are. {0} eddies dims them.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-VoodooBoys-Ask1", "Or {0} eddies, and the spirits rest.");
    this.Text("Cyberbane-GangPrice-VoodooBoys-Ask2", "Unless {0} eddies comes to us through the Net first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-VoodooBoys-Broken1", "Too many of us have gone quiet. {0} eddies, and we go quiet too.");
    // you paid
    this.Text("Cyberbane-GangPrice-VoodooBoys-Paid1", "{0} eddies. The loa are satisfied. Do not test them.");
    // you said no
    this.Text("Cyberbane-GangPrice-VoodooBoys-Refused1", "As you wish. We will find you in the dark.");
    this.Text("Cyberbane-GangPrice-VoodooBoys-Refused2", "Then the Net keeps watching.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-VoodooBoys-CantPay1", "Your account says otherwise. {0} eddies. We can see it, you know.");
    // the Mox
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Mox-Demand1", "Nobody here wants more blood. {0} eddies and we call it even.");
    this.Text("Cyberbane-GangPrice-Mox-Demand2", "You hurt people we look after. {0} eddies goes to them, and we're done.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Mox-Sworn1", "Every girl on our streets knows your face now. {0} eddies, or that never changes.");
    this.Text("Cyberbane-GangPrice-Mox-Sworn2", "We protect our own. {0} eddies is the only thing that makes you not a threat.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Mox-Ask1", "Or send {0} eddies for the ones you hurt, and it stops.");
    this.Text("Cyberbane-GangPrice-Mox-Ask2", "Unless {0} eddies gets to us first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Mox-Broken1", "We can't keep burying people. {0} eddies and it's over. Please.");
    // you paid
    this.Text("Cyberbane-GangPrice-Mox-Paid1", "{0} eddies. It'll help the ones who need it. Now stay away from our girls.");
    // you said no
    this.Text("Cyberbane-GangPrice-Mox-Refused1", "Then you know where we'll be.");
    this.Text("Cyberbane-GangPrice-Mox-Refused2", "Fine. We don't back down either.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Mox-CantPay1", "That's not {0} eddies. Come back when it is.");
    // the Scavengers
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Scavengers-Demand1", "Everything has a price. Yours is {0} eddies. Cheaper than your kidneys.");
    this.Text("Cyberbane-GangPrice-Scavengers-Demand2", "{0} eddies, and nobody comes for your parts.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Scavengers-Sworn1", "We've been pricing your organs. {0} eddies beats what the market pays.");
    this.Text("Cyberbane-GangPrice-Scavengers-Sworn2", "Every Scav in Watson is shopping for you. {0} eddies closes the shop.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Scavengers-Ask1", "Or {0} eddies, and you keep everything you were born with.");
    this.Text("Cyberbane-GangPrice-Scavengers-Ask2", "Unless {0} eddies reaches us before we reach you.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Scavengers-Broken1", "Business is bad. {0} eddies and we walk away.");
    // you paid
    this.Text("Cyberbane-GangPrice-Scavengers-Paid1", "{0} eddies. Pleasure doing business. Keep your parts.");
    // you said no
    this.Text("Cyberbane-GangPrice-Scavengers-Refused1", "Then we'll take it out of you. Literally.");
    this.Text("Cyberbane-GangPrice-Scavengers-Refused2", "Fine. Somebody's always buying.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Scavengers-CantPay1", "No {0} eddies, no deal. You know how this works.");
    // the Wraiths
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Wraiths-Demand1", "Out here everything gets paid for. {0} eddies and the road forgets you.");
    this.Text("Cyberbane-GangPrice-Wraiths-Demand2", "The sand's got your scent. {0} eddies washes it off.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Wraiths-Sworn1", "Every Wraith between here and the dam wants a piece of you. {0} eddies, or they get it.");
    this.Text("Cyberbane-GangPrice-Wraiths-Sworn2", "You bled us on our own road. {0} eddies, or you bleed on it next.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Wraiths-Ask1", "Or pay {0} eddies and drive on.");
    this.Text("Cyberbane-GangPrice-Wraiths-Ask2", "Unless {0} eddies finds us first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Wraiths-Broken1", "The road's emptying out. {0} eddies and we let you pass.");
    // you paid
    this.Text("Cyberbane-GangPrice-Wraiths-Paid1", "{0} eddies. The road's open. Don't make us close it.");
    // you said no
    this.Text("Cyberbane-GangPrice-Wraiths-Refused1", "Then keep your eyes on the mirror.");
    this.Text("Cyberbane-GangPrice-Wraiths-Refused2", "The desert takes everybody. Even you.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Wraiths-CantPay1", "{0} eddies. Nothing less. Come back with it.");
    // the Aldecaldos
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Aldecaldos-Demand1", "The family doesn't want this. {0} eddies, and we're square.");
    this.Text("Cyberbane-GangPrice-Aldecaldos-Demand2", "We settle things straight. {0} eddies for what you did, and it's behind us.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Aldecaldos-Sworn1", "You've hurt the family. {0} eddies, or every Aldecaldo keeps your name.");
    this.Text("Cyberbane-GangPrice-Aldecaldos-Sworn2", "We don't forget easy. {0} eddies is how you make us.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Aldecaldos-Ask1", "Or {0} eddies, and we call it fair.");
    this.Text("Cyberbane-GangPrice-Aldecaldos-Ask2", "Unless {0} eddies reaches the camp first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Aldecaldos-Broken1", "We've got families to feed and too few left to feed them. {0} eddies and it's done.");
    // you paid
    this.Text("Cyberbane-GangPrice-Aldecaldos-Paid1", "{0} eddies. We're square. The family keeps its word.");
    // you said no
    this.Text("Cyberbane-GangPrice-Aldecaldos-Refused1", "Then we do it the hard way. Family always does.");
    this.Text("Cyberbane-GangPrice-Aldecaldos-Refused2", "Your call. We'll be around.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Aldecaldos-CantPay1", "You're short, choom. {0} eddies. Come back when you've got it.");
    // Barghest
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Barghest-Demand1", "Command has set your price: {0} eddies. Pay it and this ends.");
    this.Text("Cyberbane-GangPrice-Barghest-Demand2", "Our terms stand. {0} eddies, and you stop being a target.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Barghest-Sworn1", "You are a priority target in Dogtown. {0} eddies takes you off the list.");
    this.Text("Cyberbane-GangPrice-Barghest-Sworn2", "Every checkpoint in Dogtown has your profile. {0} eddies and they stop looking.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Barghest-Ask1", "Or transfer {0} eddies and we stand down.");
    this.Text("Cyberbane-GangPrice-Barghest-Ask2", "Unless {0} eddies is received first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Barghest-Broken1", "Our losses are no longer acceptable. {0} eddies, and we disengage.");
    // you paid
    this.Text("Cyberbane-GangPrice-Barghest-Paid1", "{0} eddies received. Hostilities are over. Do not make us revisit them.");
    // you said no
    this.Text("Cyberbane-GangPrice-Barghest-Refused1", "Understood. We will be seeing you.");
    this.Text("Cyberbane-GangPrice-Barghest-Refused2", "Then you remain a target.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Barghest-CantPay1", "Insufficient funds. {0} eddies. Contact us when you have it.");
    // the Scrappers
    // putting their price to you
    this.Text("Cyberbane-GangPrice-Scrappers-Demand1", "We salvage everything. {0} eddies and we'll salvage this too.");
    this.Text("Cyberbane-GangPrice-Scrappers-Demand2", "You're worth more to us as scrap. {0} eddies changes that.");
    // putting their price to you while out for your blood
    this.Text("Cyberbane-GangPrice-Scrappers-Sworn1", "Every junker in the yards wants you in pieces. {0} eddies, or they get you.");
    this.Text("Cyberbane-GangPrice-Scrappers-Sworn2", "You wrecked our crews. {0} eddies, or we strip you for parts.");
    // said after a threat
    this.Text("Cyberbane-GangPrice-Scrappers-Ask1", "Or {0} eddies and we call it even.");
    this.Text("Cyberbane-GangPrice-Scrappers-Ask2", "Unless {0} eddies shows up first.");
    // a gang you broke, asking to stop
    this.Text("Cyberbane-GangPrice-Scrappers-Broken1", "Not much of us left to scrap. {0} eddies and we're done.");
    // you paid
    this.Text("Cyberbane-GangPrice-Scrappers-Paid1", "{0} eddies. Deal's done. Don't make us pick you apart.");
    // you said no
    this.Text("Cyberbane-GangPrice-Scrappers-Refused1", "Then we'll pick through whatever's left of you.");
    this.Text("Cyberbane-GangPrice-Scrappers-Refused2", "Fine. Scrap is scrap.");
    // you tried to pay without the money
    this.Text("Cyberbane-GangPrice-Scrappers-CantPay1", "That's not {0} eddies. Come back with the real thing.");
  }

  protected func DefineHubWar() -> Void {
    this.Text("Cyberbane-HubWar-STREETS", "STREETS");
    this.Text("Cyberbane-HubWar-PastHeader", "PAST WARS");
    // {0} the war, {1} a gang, {2} how it ended, {3} days, {4} the crew's dead and taken
    this.Text("Cyberbane-HubWar-PastLine", "{0} against {1}: {2} after {3} days, {4} of ours lost.");
    this.Text("Cyberbane-HubWar-PastTerms", "they took terms");
    this.Text("Cyberbane-HubWar-PastBroken", "they were broken");
    this.Text("Cyberbane-HubWar-PastCalledOff", "called off");
    this.Text("Cyberbane-HubWar-PastAllegiance", "ended by your allegiance");
    this.Text("Cyberbane-HubWar-PastLost", "lost");
    // {0} the order, {1} a gang, {2} the hour
    this.Text("Cyberbane-HubWar-NowOrder", "War: {0} on {1}, by {2}.");
    // {0} a gang
    this.Text("Cyberbane-HubWar-NowNoOrder", "Your crew is ready for an order in the war on {0}.");
    // {0} a gang, {1} the hour
    this.Text("Cyberbane-HubWar-NowMove", "{0} hit the crew by {1}.");
    // {0} a gang
    this.Text("Cyberbane-HubWar-NowTerms", "{0} want to talk terms.");
    // {0} a first name, {1} a gang
    this.Text("Cyberbane-HubWar-NowHeld", "{0} is held by {1}.");
    // {0} a gang
    this.Text("Cyberbane-HubWar-WarOnHere", "Your crew is at war with {0} here.\n");
    this.Text("Cyberbane-HubWar-StreetsBlurb", "Who holds each district, and where in Night City your name carries.");
    this.Text("Cyberbane-HubWar-ShowYourName", "Show where your name carries");
    this.Text("Cyberbane-HubWar-ShowWhoHolds", "Show who holds the streets");
    this.Text("Cyberbane-HubWar-HelpStreetsReading", "The same map, read two ways: whose streets they are, or what they think of you there.");
    this.Text("Cyberbane-HubWar-ViewWar", "War");
    this.Text("Cyberbane-HubWar-ViewSquads", "Squads");
    this.Text("Cyberbane-HubWar-HelpViewWar", "The crew's wars: how each stands, the crew's order and their next move, terms, and anybody taken alive.");
    this.Text("Cyberbane-HubWar-HelpViewSquads", "The people your Lieutenants lead: what each squad does, in a war and between wars.");
    this.Text("Cyberbane-HubWar-HELD", "HELD");
    this.Text("Cyberbane-HubWar-YOURS", "YOURS");
    // {0} a gang
    this.Text("Cyberbane-HubWar-ByGang", "by {0}");
    this.Text("Cyberbane-HubWar-OfGang", "of {0}");
    // {0} a number
    this.Text("Cyberbane-HubWar-DayN", "day {0}");
    this.Text("Cyberbane-HubWar-StateAsk", "they ask for terms");
    this.Text("Cyberbane-HubWar-StateDemand", "they demand terms");
    this.Text("Cyberbane-HubWar-StateToTheEnd", "to the end");
    // {0} the war, {1} a gang, {2} how it stands, {3} their weariness, {4} the crew's
    this.Text("Cyberbane-HubWar-FileHead", "{0} against {1}: {2}. They are {3}, we are {4}.");
    // {0} the hour
    this.Text("Cyberbane-HubWar-Regrouping", "The crew is regrouping. Ready for the next order at {0}.");
    this.Text("Cyberbane-HubWar-Ready", "The crew is ready for an order.");
    // {0} a first name, {1} the hour
    this.Text("Cyberbane-HubWar-ReadySecond", "The crew is ready for an order. If you give none, {0} sends one at {1}.");
    // {0} the order
    this.Text("Cyberbane-HubWar-FightingNow", "{0}: the fight is on right now.");
    // {0} the order, {1} where, {2} the hour, {3} who goes
    this.Text("Cyberbane-HubWar-OrderOn", "{0}, {1}. They go in at {2}: be there before then and it's your fight too. Going: {3}.");
    // {0} the order, {1} the hour
    this.Text("Cyberbane-HubWar-OrderQuiet", "{0}, until {1}.");
    // {0} their move, {1} where, {2} the hour
    this.Text("Cyberbane-HubWar-TheirMovePlaced", "Their move: {0}, {1}, by {2}. Get there first.");
    // {0} their move, {1} the hour
    this.Text("Cyberbane-HubWar-TheirMoveKnown", "Their move: {0}, by {1}.");
    this.Text("Cyberbane-HubWar-TheirMoveUnknown", "Their next move: unknown until it starts. Scout them, or keep lookouts on them, to know it ahead.");
    // {0} the hour
    this.Text("Cyberbane-HubWar-TheirNextAround", "Their next move comes around {0}.");
    // {0} their strength
    this.Text("Cyberbane-HubWar-TheirWeight", "Scouted: they are about {0} strong.");
    // {0} a gang
    this.Text("Cyberbane-HubWar-AllyWithUs", "{0} fight on our side.");
    this.Text("Cyberbane-HubWar-AllyWithThem", "{0} fight on theirs.");
    // {0} the crew's dead and taken, {1} the gang ("the Mox")
    this.Text("Cyberbane-HubWar-Losses", "Lost so far: {0} of ours, {1} of theirs.");
    this.Text("Cyberbane-HubWar-MoveCorner", "a hit on our corners");
    this.Text("Cyberbane-HubWar-MoveAmbush", "an ambush on one of ours");
    this.Text("Cyberbane-HubWar-MoveRaid", "a raid on the house");
    this.Text("Cyberbane-HubWar-MovePrice", "a price on your second");
    this.Text("Cyberbane-HubWar-MoveLean", "leaning on our friends");
    this.Text("Cyberbane-HubWar-MoveCoalition", "bringing in another gang");
    this.Text("Cyberbane-HubWar-GiveOrder", "Give an order");
    this.Text("Cyberbane-HubWar-ChangeOrder", "Change the order");
    this.Text("Cyberbane-HubWar-FightUnderWay", "Fight under way");
    // {0} the hour
    this.Text("Cyberbane-HubWar-ReadyAt", "Ready at {0}");
    this.Text("Cyberbane-HubWar-HelpOrder", "What the crew does next: pick an order, then who goes. Lead it yourself, or send them.");
    this.Text("Cyberbane-HubWar-EndThisWar", "Terms or an end");
    this.Text("Cyberbane-HubWar-TheyAskTerms", "They ask for terms");
    this.Text("Cyberbane-HubWar-TheyDemandTerms", "They demand terms");
    this.Text("Cyberbane-HubWar-HelpTerms", "Take their terms, answer what they demand, or call the war off.");
    // {0} a gang
    this.Text("Cyberbane-HubWar-AskIn", "Ask {0} in");
    this.Text("Cyberbane-HubWar-HelpAskIn", "A gang friendly with you fights on the crew's side for the rest of this war. It takes a share of the spoils and a favour, and the enemy hates them for it.");
    this.Text("Cyberbane-HubWar-HelpGoToWar", "Open a war on a gang. It lasts until terms or ruin: you give the crew orders, and the gang hits back every few hours.");
    this.Text("Cyberbane-HubWar-NoWar", "No wars. Go to war on a gang and it runs day and night: you give the crew orders and lead the fights yourself, and the gang hits back every few hours. Get there in time and every fight is yours too.");
    this.Text("Cyberbane-HubWar-PickAGang", "Pick a gang to go to war on. The number is what they put up in a war: their people, money, names and friends.");
    // {0} the most at once
    this.Text("Cyberbane-HubWar-TooManyWars", "your crew can't take on another war yet ({0} at once).");
    // {0} a gang
    this.Text("Cyberbane-HubWar-OrdersIntro", "What the crew does next against {0}. Lead an order and the crew waits for you at the place; send them and they go in within the hour. Be there and it's your fight too, worth three times as much.");
    // {0} their strength
    this.Text("Cyberbane-HubWar-TheyPutUp", "they put up about {0}");
    this.Text("Cyberbane-HubWar-NoFight", "no fighting");
    // {0} the order, {1} a gang, {2} their strength
    this.Text("Cyberbane-HubWar-PartyHeader", "{0} on {1}: they put up about {2}.");
    // {0} the crew's strength, {1} the odds, {2} a percentage
    this.Text("Cyberbane-HubWar-PartyOdds", " Your side about {0}: {1} ({2}% to win).");
    this.Text("Cyberbane-HubWar-SquadsGoToo", "\nThe squads go too, each on its own work.");
    // {0} the order
    this.Text("Cyberbane-HubWar-OrderGiven", "the crew is on its way: {0}. They go in within the hour, game time, so close the Hub and you'll hear how it went.");
    this.Text("Cyberbane-HubWar-OrderLed", "the crew is waiting for you: {0}. Go to the place on your map; they won't start without you.");
    this.Text("Cyberbane-HubWar-SquadGrowth", "New people join your squads every day, shared between them: about 3 a week for each district your crew holds (more as your crew grows; you hold {0}), about 4 a week with one of your crew on recruiting work, and a couple a week on your name alone. Breaking a gang brings its soldiers over. A Lieutenant leads up to 4, an Enforcer 8, a Legend 12.");
    this.Text("Cyberbane-HubWar-LeadIt", "Lead it yourself");
    // {0} hours
    this.Text("Cyberbane-HubWar-HelpLeadIt", "The crew goes to the place and waits for you there, up to {0} hours. Get there and the fight starts.");
    this.Text("Cyberbane-HubWar-SendIt", "Send them");
    this.Text("Cyberbane-HubWar-HelpSendIt", "They go in within the hour without waiting for you. You can still join them if you get there first.");
    this.Text("Cyberbane-HubWar-HelpStormLed", "Their boss is only ever stormed with you there.");
    this.Text("Cyberbane-HubWar-TermsNone", "Nobody is asking for terms. You can still call the war off: it stops, and they remember it.");
    this.Text("Cyberbane-HubWar-TermsAskIntro", "They have had enough. Take one of these and the war is over, or refuse and finish it: their boss is the last move.");
    this.Text("Cyberbane-HubWar-TermsDemandIntro", "They think they have won. Give them what they ask and the war is over, or refuse and fight on.");
    this.Text("Cyberbane-HubWar-TakeThese", "take these terms");
    this.Text("Cyberbane-HubWar-RefuseToTheEnd", "Refuse: to the end");
    this.Text("Cyberbane-HubWar-StormTheirBoss", "their boss is next");
    // {0} what they ask
    this.Text("Cyberbane-HubWar-GiveIn", "Give in: {0}");
    this.Text("Cyberbane-HubWar-WarEnds", "the war ends");
    this.Text("Cyberbane-HubWar-Refuse", "Refuse");
    this.Text("Cyberbane-HubWar-FightOn", "the war goes on");
    this.Text("Cyberbane-HubWar-CallOff", "Call the war off");
    this.Text("Cyberbane-HubWar-ClickAgainCallOff", "Click again: call it off");
    this.Text("Cyberbane-HubWar-TheyRemember", "they remember it");
    // {0} a first name, {1} a gang, {2} eddies, {3} hours
    this.Text("Cyberbane-HubWar-CaptiveFile", "{0} is held by {1}. They want {2} eddies. In {3} hours they kill them, or break them.");
    // {0} eddies
    this.Text("Cyberbane-HubWar-PayRansom", "Pay {0} eddies");
    this.Text("Cyberbane-HubWar-HelpPayRansom", "From your own pocket. They come home hurt.");
    this.Text("Cyberbane-HubWar-TradeForThem", "Trade one of theirs for them");
    this.Text("Cyberbane-HubWar-HelpTrade", "Give back one of their people the crew holds.");
    this.Text("Cyberbane-HubWar-GoGetThem", "Go and get them");
    this.Text("Cyberbane-HubWar-OnYourWay", "On your way to them");
    this.Text("Cyberbane-HubWar-HelpRescue", "Puts the place they are held on your map. Get there and beat the guards to free them.");
    // {0} a first name
    this.Text("Cyberbane-HubWar-RescuePinned", "the place {0} is held is on your map.");
    // {0} a Rival, {1} a gang
    this.Text("Cyberbane-HubWar-PrisonerFile", "{0} of {1} is in the crew's hands. Sell them back, or turn them.");
    this.Text("Cyberbane-HubWar-SellBack", "Sell them back");
    this.Text("Cyberbane-HubWar-HelpSellBack", "Their gang pays to have them back.");
    // {0} eddies
    this.Text("Cyberbane-HubWar-SoldBack", "sold back for {0} eddies.");
    this.Text("Cyberbane-HubWar-TurnThem", "Turn them");
    this.Text("Cyberbane-HubWar-HelpTurn", "They join the crew's squads, or the best are offered a place in the crew.");
    // {0} a first name, {1} a gang
    this.Text("Cyberbane-HubWar-HeldBy", "{0} is held by {1}.");
    this.Text("Cyberbane-HubWar-InTheWar", "in the war");
    // {0} the squad, {1} its kind, {2} heads, skill and morale, {3} jobs, {4} people lost
    this.Text("Cyberbane-HubWar-SquadFile", "{0}, {1}: {2}. {3} jobs done, {4} people lost.");
    this.Text("Cyberbane-HubWar-SquadLeaderless", "Its leader is gone. It holds a few days under its own second: hand it to another Lieutenant, or it breaks up.");
    // {0} eddies, {1} eddies
    this.Text("Cyberbane-HubWar-SquadWage", "Wages: {0} eddies a week from the crew fund ({1} for every squad).");
    this.Text("Cyberbane-HubWar-SquadPaysItsWay", "Hustlers pay their own way: no wages.");
    // {0} the standing job
    this.Text("Cyberbane-HubWar-BetweenWars", "Between wars: {0}");
    this.Text("Cyberbane-HubWar-HelpStanding", "What the squad does when no war needs it. Click for the next of its three.");
    // {0} a kind of squad
    this.Text("Cyberbane-HubWar-MakeThem", "Make them {0}");
    this.Text("Cyberbane-HubWar-HelpChangeKind", "Only while the squad is small: half its people leave over it, and it starts its new work at half its skill.");
    this.Text("Cyberbane-HubWar-RenameSquad", "Rename the squad");
    this.Text("Cyberbane-HubWar-HelpRenameSquad", "A name of your choosing. Empty gives it back its leader's.");
    this.Text("Cyberbane-HubWar-ANameForTheSquad", "A name for the squad");
    this.Text("Cyberbane-HubWar-TypeSquadName", "Type a name for the squad. Leave it empty and it goes by its leader's name again.");
    // {0} a first name
    this.Text("Cyberbane-HubWar-HandTo", "Hand them to {0}");
    this.Text("Cyberbane-HubWar-NobodyToLead", "Nobody to lead them");
    this.Text("Cyberbane-HubWar-HelpHandTo", "A Lieutenant or better with no squad of their own takes it over. Click again for the next.");
    this.Text("Cyberbane-HubWar-StopTaking", "Stop taking people");
    this.Text("Cyberbane-HubWar-TakePeople", "Take people again");
    this.Text("Cyberbane-HubWar-HelpRecruit", "New people come on their own from the streets the crew holds. Stopped, the squad stays the size it is.");
    // {0} a rank
    this.Text("Cyberbane-HubWar-NoSquads", "No squads yet. From {0}, a member gathers people of their own: four at first, twelve at Legend. They grow from the streets the crew holds, and a few of them fight beside you in the war.");
    this.Text("Cyberbane-HubWar-WhatKittyBuys", "What the crew fund buys");
    // {0} a number
    this.Text("Cyberbane-HubWar-BoughtOf", "{0} of 4 bought");
    this.Text("Cyberbane-HubWar-WhoRunsOurStreets", "Who runs our streets");
    this.Text("Cyberbane-HubWar-OneDistrict", "one district");
    // {0} a number
    this.Text("Cyberbane-HubWar-Districts", "{0} districts");
    this.Text("Cyberbane-HubWar-Nobody", "nobody");
    this.Text("Cyberbane-HubWar-HelpRunner", "Click for the next Lieutenant or better. Whoever runs a district brings in its tax by their temper, leads its defence and hangs out on its corner.");
    // {0} a rank
    this.Text("Cyberbane-HubWar-RunnersIntro", "Each district the crew holds can have somebody of {0} rank or more in charge. Nobody in charge, its tax comes in at half.");
    this.Text("Cyberbane-HubWar-NoStreetsYet", "The crew holds no streets yet. Win ground in its wars and the districts it takes show here.");
    this.Text("Cyberbane-HubWar-Bought", "bought");
    // {0} eddies in the kitty, {1} wages a week
    this.Text("Cyberbane-HubWar-UpgradesIntro", "The crew fund: {0} eddies. The squads' wages come first, {1} a week; whatever is left can buy these.");
    // {0} what was bought
    this.Text("Cyberbane-HubWar-UpgradeBought", "bought: {0}.");
    // {0} the tier, {1} the crew's power
    this.Text("Cyberbane-HubWar-TierLine", "Your crew is {0} (power {1}).\n");
    // {0} neighbourhoods
    this.Text("Cyberbane-HubWar-HoodsLine", "Neighbourhoods it holds: {0}.\n");
    // {0} a squad, {1} heads
    this.Text("Cyberbane-HubWar-MemberLeads", "Leads {0}, {1} strong.\n");
    // {0} a district
    this.Text("Cyberbane-HubWar-MemberRuns", "Runs {0} for the crew.\n");
    // {0} what the wars left
    this.Text("Cyberbane-HubWar-MemberMarks", "Carries {0}.\n");
    this.Text("Cyberbane-HubWar-LetThemRetire", "Let them retire");
    this.Text("Cyberbane-HubWar-HeldByYourCrew", "Held by your crew.");
    this.Text("Cyberbane-HubWar-ClickAgainRetire", "Click again: let them retire");
    this.Text("Cyberbane-HubWar-HelpRetire", "They leave alive, a friend on the street who still sends word now and then.");
    // History. {0} a gang
    this.Text("Cyberbane-HubWar-LogBegan", "Your crew went to war on {0}");
    this.Text("Cyberbane-HubWar-LogBeganByThem", "{0} went to war on your crew");
    // {0} the order, {1} a gang, {2} how it went
    this.Text("Cyberbane-HubWar-LogNight", "{0} against {1}: {2}");
    this.Text("Cyberbane-HubWar-LogWon", "won");
    this.Text("Cyberbane-HubWar-LogEven", "nobody gave ground");
    this.Text("Cyberbane-HubWar-LogLost", "lost");
    // {0} a gang, {1} their move, {2} how it went
    this.Text("Cyberbane-HubWar-LogMove", "{0} tried {1}: {2}");
    this.Text("Cyberbane-HubWar-LogHeld", "the crew held");
    this.Text("Cyberbane-HubWar-LogNotHeld", "it worked");
    // {0} a gang
    this.Text("Cyberbane-HubWar-LogEndTerms", "{0} took your crew's terms");
    this.Text("Cyberbane-HubWar-LogEndBroken", "Your crew broke {0}");
    this.Text("Cyberbane-HubWar-LogEndCalledOff", "Your crew called off its war on {0}");
    // {0} a gang
    this.Text("Cyberbane-HubWar-LogEndAllegiance", "Your crew ended its war on {0} when you sided with them");
    this.Text("Cyberbane-HubWar-LogEndLost", "Your crew lost its war with {0}");
    this.Text("Cyberbane-HubWar-LogTaken", "{0} took one of your crew alive");
    this.Text("Cyberbane-HubWar-LogTookRival", "Your crew took one of {0} alive");
    this.Text("Cyberbane-HubWar-LogAlly", "{0} joined your crew's war");
    this.Text("Cyberbane-HubWar-LogHood", "Your crew took a neighbourhood from {0}");
    // {0} what was bought
    this.Text("Cyberbane-HubWar-LogBought", "Your crew bought {0}");
  }

  protected func DefineTracking() -> Void {
    this.Text("Cyberbane-Tracking-BountyHunter", "Bounty hunter");
    // {0} owed
    this.Text("Cyberbane-Tracking-OwesMoney", "Owes {0} money");
    this.Text("Cyberbane-Tracking-OwesAGangMoney", "Owes a gang money");
    this.Text("Cyberbane-Tracking-SawYourRival", "Saw your Rival");
    this.Text("Cyberbane-Tracking-Bagman", "bagman");
    this.Text("Cyberbane-Tracking-Lookout", "lookout");
    this.Text("Cyberbane-Tracking-Patrol", "patrol");
    this.Text("Cyberbane-Tracking-HangingOut", "hanging out");
    this.Text("Cyberbane-Tracking-Gathering", "gathering");
    this.Text("Cyberbane-Tracking-ApexSquad", "apex squad");
    this.Text("Cyberbane-Tracking-Crew", "crew");
    this.Text("Cyberbane-Tracking-Hunter", "hunter");
    this.Text("Cyberbane-Tracking-ADebtToCollectTalkThem", "A debt to collect: talk them into paying (Intimidate or Antagonize). If they put their fists up, beat it out of them, but leave them breathing: nobody pays from a body bag.");
    this.Text("Cyberbane-Tracking-AtTheirPlaceNotLookingFor", "At their place, not looking for you. Yet.");
    this.Text("Cyberbane-Tracking-CarryingTheTakeRobThemOr", "Carrying the take. Rob them, or let them walk.");
    this.Text("Cyberbane-Tracking-AFavourWatchingYourFriendsCorner", "A favour: watching your friends' corner. They will fight. Put them down or make them run.");
    this.Text("Cyberbane-Tracking-GangBusinessCrashItOrLeave", "Gang business. Crash it, or leave them to it.");
    this.Text("Cyberbane-Tracking-HereToWatchAndToTell", "Here to watch, and to tell everybody how it went.");
    this.Text("Cyberbane-Tracking-OutToMakeANameOff", "Out to make a name off you. Fists only.");
    this.Text("Cyberbane-Tracking-SawYourRivalAskThemPay", "Saw your Rival. Ask them, pay them, or they may run ahead and warn them.");
    this.Text("Cyberbane-Tracking-WalkingTheirTurf", "Walking their turf.");
    this.Text("Cyberbane-Tracking-TheOneYouAreAfter", "The one you're after.");
    this.Text("Cyberbane-Tracking-HangingOutOnTheirOwnStreets", "Hanging out on their own streets. Somebody of theirs to talk to.");
  }

  protected func DefineCrewHQ() -> Void {
    this.Text("Cyberbane-Stronghold-HomeH10", "Megabuilding H10");
    this.Text("Cyberbane-Stronghold-HomeJapantown", "Japantown apartment");
    this.Text("Cyberbane-Stronghold-HomeNorthside", "Northside apartment");
    this.Text("Cyberbane-Stronghold-HomeGlen", "The Glen apartment");
    this.Text("Cyberbane-Stronghold-HomeCorpoPlaza", "Corpo Plaza apartment");
    this.Text("Cyberbane-Stronghold-HomeDogtown", "Dogtown hideout");
    this.Text("Cyberbane-StealthRunner-Hero", "You got them out alive. That gets around. Conduct up.");
    // {0} the answer, {1} its price
    this.Text("Cyberbane-Api-PricedAnswer", "{0} [Pay {1} eddies]");
    // {0} a number
    this.Text("Cyberbane-Stronghold-HomeOther", "Your place no. {0}");
    // {0} the place
    this.Text("Cyberbane-Stronghold-HomeBy", "Your place by {0}");
    this.Text("Cyberbane-Stronghold-NoSuchHome", "that home is not one Cyberbane knows any more.");
    this.Text("Cyberbane-Stronghold-AlreadyThere", "the crew already live there.");
    // {0} the home's name
    this.Text("Cyberbane-Stronghold-MovingIn", "Moving our stuff into {0}. Don't worry, we'll keep it clean. Mostly.");
    // {0} the home's name
    this.Text("Cyberbane-Stronghold-Picked", "{0} is the crew's stronghold now.");
    this.Text("Cyberbane-Stronghold-PickAHome", "Pick a home");
    this.Text("Cyberbane-Stronghold-ItIsTheStronghold", "Your stronghold");
    this.Text("Cyberbane-Stronghold-MoveHere", "Move the crew here");
    // {0} eddies
    this.Text("Cyberbane-Stronghold-MakeItForEb", "Make it theirs: {0} eddies");
    this.Text("Cyberbane-Stronghold-PickIntro", "One of your homes becomes the crew's. Whenever you come home to it, a few of them are there: to talk to, to drink with, healing up when they're hurt. The armoury's crates are delivered to its stash, and a gang at war with the crew comes for it: you meet them at the building's fast travel terminal. Bought once from the crew fund; moving it later costs nothing.");
    this.Text("Cyberbane-Stronghold-NoHomesYet", "Cyberbane doesn't know any of your homes yet. Walk into one of your apartments, sleep in your bed, or mark a place as home in Mod Settings, then come back here.");
    this.Text("Cyberbane-Stronghold-HurtAtHome", "They came for us at the house. I'm hurt, I'll heal. Watch yourself.");
    this.Text("Cyberbane-Stronghold-HelloFirst1", "Welcome home. Took the couch, hope that's fine.");
    this.Text("Cyberbane-Stronghold-HelloFirst2", "Hey. Nice place. We moved in, in case you were wondering who ate your food.");
    this.Text("Cyberbane-Stronghold-HelloFirst3", "There you are. Feels weird having a real roof. Good weird.");
    this.Text("Cyberbane-Stronghold-HelloHurt1", "Don't mind me. Just bleeding on your sofa.");
    this.Text("Cyberbane-Stronghold-HelloHurt2", "Doc says rest. So I'm resting. Hate it.");
    this.Text("Cyberbane-Stronghold-HelloHurt3", "Back on my feet soon. Thanks for the bed.");
    this.Text("Cyberbane-Stronghold-HelloInvited1", "You said meet you here. So. Here I am.");
    this.Text("Cyberbane-Stronghold-HelloInvited2", "Got your text. Came straight over. What's up?");
    this.Text("Cyberbane-Stronghold-HelloCut", "Boss. About the cut... we can talk later. Welcome home.");
    this.Text("Cyberbane-Stronghold-HelloLate1", "Late one, huh? There's still something in the fridge.");
    this.Text("Cyberbane-Stronghold-HelloLate2", "Couldn't sleep either? Pull up a chair.");
    this.Text("Cyberbane-Stronghold-HelloLate3", "Shh. Half the crew's asleep. Welcome back.");
    this.Text("Cyberbane-Stronghold-HelloMorning1", "Morning. Coffee's synthetic, but it's hot.");
    this.Text("Cyberbane-Stronghold-HelloMorning2", "You're up early. Or late. Hard to tell with you.");
    this.Text("Cyberbane-Stronghold-HelloHothead1", "Finally! Thought I'd go crazy sitting here. Anything to hit?");
    this.Text("Cyberbane-Stronghold-HelloHothead2", "Boss is home! Tell me we're going out tonight.");
    this.Text("Cyberbane-Stronghold-HelloCareful1", "Checked the windows twice. We're good. Welcome back.");
    this.Text("Cyberbane-Stronghold-HelloCareful2", "Nobody followed you? Good. Come in.");
    this.Text("Cyberbane-Stronghold-HelloOldGang1", "Hey, family. Good to have you under the same roof.");
    this.Text("Cyberbane-Stronghold-HelloOldGang2", "Reminds me of the old days, this. Everyone in one place. Welcome home.");
    this.Text("Cyberbane-Stronghold-HelloMoney1", "Boss. Rent-free living. Best perk of this job.");
    this.Text("Cyberbane-Stronghold-HelloMoney2", "Welcome back. Just so you know, I counted the eddies in the drawer. Out of habit.");
    // {0} somebody from the story
    this.Text("Cyberbane-Stronghold-GuestNamed1", "{0}'s here? Say no more. We'll be out of your hair.");
    // {0} somebody from the story
    this.Text("Cyberbane-Stronghold-GuestNamed2", "Oh. Hey, {0}. We were just leaving. Right, everyone?");
    // {0} somebody from the story
    this.Text("Cyberbane-Stronghold-GuestNamed3", "You and {0}... got it. Place is yours tonight.");
    this.Text("Cyberbane-Stronghold-Guest1", "You've got company. We'll clear out, give you two some time.");
    this.Text("Cyberbane-Stronghold-Guest2", "Right. We'll be somewhere else. Somewhere far. Have fun.");
    this.Text("Cyberbane-Stronghold-Guest3", "Say no more. Everyone out. Now.");
    // {0} somebody from the story
    this.Text("Cyberbane-Stronghold-GuestText", "Saw {0} come up with you. Place is yours tonight, we're staying out.");
    this.Text("Cyberbane-Stronghold-GuestTextNoName", "Saw you've got company at home. We'll stay out of the way.");
    this.Text("Cyberbane-Stronghold-Crates1", "The armoury's crates came in. They're in the stash at home. Best we could get our hands on.");
    this.Text("Cyberbane-Stronghold-Crates2", "New guns and chrome in the stash at home. Top shelf, for once.");
    this.Text("Cyberbane-Stronghold-AskHowIsThePlace", "How's it goin' over here?");
    // {0} days
    this.Text("Cyberbane-Stronghold-LifeHurt", "Better than a ripper's chair. Another {0} days, the doc says, and I'm back out there.");
    // {0} another crew member
    this.Text("Cyberbane-Stronghold-LifeWith", "{0} snores, by the way.");
    this.Text("Cyberbane-Stronghold-LifeQuiet", "Quiet when it's just me.");
    this.Text("Cyberbane-Stronghold-LifeArmoury", "And the armoury's stocked. Feels good, knowing it's there.");
    this.Text("Cyberbane-Stronghold-LifeNoArmoury", "Could use an armoury, if the fund ever stretches that far.");
    this.Text("Cyberbane-Stronghold-LifeHothead", "Too quiet. I keep checking the door hoping somebody tries something.");
    this.Text("Cyberbane-Stronghold-LifeCareful", "Good walls. One way in. I sleep better here than anywhere.");
    this.Text("Cyberbane-Stronghold-LifeOldGang", "Feels like a real crew now. A place to come back to.");
    this.Text("Cyberbane-Stronghold-LifeMoney", "Free bed, free water, nobody asking for rent. I'm not complaining.");
    this.Text("Cyberbane-Stronghold-NoStronghold", "We don't have a place of our own yet. Buy one with the crew fund on the Hub.");
    this.Text("Cyberbane-Stronghold-InviteWithYou", "I'm right here with you, boss.");
    this.Text("Cyberbane-Stronghold-InviteAway", "Can't, I'm tied up. Later.");
    this.Text("Cyberbane-CrewLoiter-PinCaption", "{0}, your crew");
    // {0} where, as the game names it
    this.Text("Cyberbane-CrewLoiter-Where", " Around {0}.");
    this.Text("Cyberbane-CrewLoiter-OnYourMap", " Put a pin on your map.");
    this.Text("Cyberbane-CrewHome-NextBuyStronghold", "There's enough in the crew fund to make one of your places ours. A stronghold. Think about it.");
    this.Text("Cyberbane-Stronghold-BanterA0", "Who finished the coffee?");
    this.Text("Cyberbane-Stronghold-BanterB0", "Define finished.");
    this.Text("Cyberbane-Stronghold-BanterA1", "Boss looks tired.");
    this.Text("Cyberbane-Stronghold-BanterB1", "Boss always looks tired. Boss is fine.");
    this.Text("Cyberbane-Stronghold-BanterA2", "If I see one more noodle cup in this sink, I'm moving out.");
    this.Text("Cyberbane-Stronghold-BanterB2", "Moving where? You've got nowhere else.");
    this.Text("Cyberbane-Stronghold-BanterA3", "Remember that job in Kabuki?");
    this.Text("Cyberbane-Stronghold-BanterB3", "Don't. I still have the scar.");
    this.Text("Cyberbane-Stronghold-BanterA4", "Crew fund's looking healthy.");
    this.Text("Cyberbane-Stronghold-BanterB4", "Say that louder and something'll happen to it.");
    this.Text("Cyberbane-Stronghold-BanterA5", "Saw somebody watching the building earlier.");
    this.Text("Cyberbane-Stronghold-BanterB5", "Saw them too. They left in a hurry once they saw me.");
    this.Text("Cyberbane-Stronghold-BanterA6", "You ever think about getting out?");
    this.Text("Cyberbane-Stronghold-BanterB6", "Every day. Then I remember there's no out.");
    this.Text("Cyberbane-Stronghold-BanterA7", "That's my spot.");
    this.Text("Cyberbane-Stronghold-BanterB7", "It's a couch. Nobody owns a couch.");
    this.Text("Cyberbane-Stronghold-BanterA8", "Twenty eddies says I can hit the bin from here.");
    this.Text("Cyberbane-Stronghold-BanterB8", "Thirty says you hit the window.");
    this.Text("Cyberbane-Stronghold-BanterA9", "Quiet tonight.");
    this.Text("Cyberbane-Stronghold-BanterB9", "Don't say that. Never say that out loud.");
    this.Text("Cyberbane-Stronghold-BanterA10", "Who keeps changing the radio?");
    this.Text("Cyberbane-Stronghold-BanterB10", "Whoever's got taste. So not you.");
    this.Text("Cyberbane-Stronghold-BanterA11", "My knee's been acting up since the last fight.");
    this.Text("Cyberbane-Stronghold-BanterB11", "That's not the fight. That's you getting old.");
    this.Text("Cyberbane-Stronghold-BanterA12", "Heard the gangs are scared of us now.");
    this.Text("Cyberbane-Stronghold-BanterB12", "Good. Scared people don't shoot first.");
    this.Text("Cyberbane-Stronghold-BanterA13", "Think the boss trusts us?");
    this.Text("Cyberbane-Stronghold-BanterB13", "Gave us a key, didn't they?");
    this.Text("Cyberbane-Stronghold-BanterA14", "I cleaned my rifle three times today.");
    this.Text("Cyberbane-Stronghold-BanterB14", "That's not cleaning. That's nerves.");
    this.Text("Cyberbane-Stronghold-BanterA15", "Food's here. Real food, for once.");
    this.Text("Cyberbane-Stronghold-BanterB15", "Real food in this city? Check what's in it first.");
  }

  protected func DefineCrewHeart() -> Void {
    // {0} how they feel, in a word
    this.Text("Cyberbane-CrewHeart-MemberLine", "With you: {0}.");
    this.Text("Cyberbane-CrewHeart-WordCrew", "just crew");
    this.Text("Cyberbane-CrewHeart-WordWarm", "warming up to you");
    this.Text("Cyberbane-CrewHeart-WordClose", "close");
    this.Text("Cyberbane-CrewHeart-WordFamily", "like family");
    this.Text("Cyberbane-CrewHeart-SaySit", "Just... wanna talk for a little.");
    this.Text("Cyberbane-CrewHeart-SayDrink", "I'll have a drink.");
    this.Text("Cyberbane-CrewHeart-SayThanks", "Thanks for everything.");
    this.Text("Cyberbane-CrewHeart-SitAgain1", "Again? Not that I mind. I'm running out of stories, though.");
    this.Text("Cyberbane-CrewHeart-SitAgain2", "We already talked my ear off today. Tomorrow, yeah?");
    this.Text("Cyberbane-CrewHeart-DrinkAgain1", "Easy. One's a drink, two's a habit.");
    this.Text("Cyberbane-CrewHeart-DrinkAgain2", "I'm cutting you off. Somebody has to.");
    this.Text("Cyberbane-CrewHeart-ThanksAgain1", "You said. I heard. We're good.");
    this.Text("Cyberbane-CrewHeart-ThanksAgain2", "Twice in a day? You going soft on me?");
    this.Text("Cyberbane-CrewHeart-StoryHothead0", "First fight I ever won, I was eleven. Kid twice my size. Broke two fingers on his face, and I've been chasing that feeling ever since.");
    this.Text("Cyberbane-CrewHeart-StoryHothead1", "My old man used to say I'd die young. Every year I don't, I send him a message. He never answers. I keep sending them.");
    this.Text("Cyberbane-CrewHeart-StoryHothead2", "I can't sit still. Never could. The doc says it's the chrome. It's not the chrome.");
    this.Text("Cyberbane-CrewHeart-StoryCareful0", "I count the exits in every room. Been doing it since a raid when I was a kid. Two ways out, always.");
    this.Text("Cyberbane-CrewHeart-StoryCareful1", "My sister's in Night City somewhere. Haven't talked in years. I check the morgue lists. Never her. That's enough.");
    this.Text("Cyberbane-CrewHeart-StoryCareful2", "Most people who die in this city die in a hurry. I don't plan on being in a hurry.");
    this.Text("Cyberbane-CrewHeart-StoryOldGang0", "The gang I came up in had a rule: nobody eats till everybody eats. We didn't always keep it. But we said it, and that meant something.");
    this.Text("Cyberbane-CrewHeart-StoryOldGang1", "I still have my first jacket. Too small now. Can't throw it away.");
    this.Text("Cyberbane-CrewHeart-StoryOldGang2", "Lost a lot of people before you. I keep their names in my head. Saying them helps, sometimes.");
    this.Text("Cyberbane-CrewHeart-StoryMoney0", "Grew up in a stack, nine people in two rooms. Every eddie I make, I think about that room. I'm never going back.");
    this.Text("Cyberbane-CrewHeart-StoryMoney1", "A fixer stiffed me once. Twenty thousand. I found him and took it back with interest. That's when I learned to always count.");
    this.Text("Cyberbane-CrewHeart-StoryMoney2", "I'm saving for a place on the coast. Somewhere with no neon. Don't laugh.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadClose0", "You want the truth? I pick fights because I'm scared of the quiet. You're the first person who's made the quiet feel okay.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadClose1", "When you go down in a fight, I stop thinking. Just... red. You should know that about me.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadClose2", "Never had anybody watch my back before you. Didn't know what it'd feel like. It feels good.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulClose0", "I don't trust people. Never have. I trust you, and that scares me more than anything out there.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulClose1", "I made a plan once for getting out of the city if it all went wrong. Lately the plan has two seats.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulClose2", "I listen for your footsteps on the stairs. Didn't notice I was doing it till last week.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangClose0", "My old crew was family. Then they weren't. I swore I'd never let that happen again. Then you came along.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangClose1", "If they ever come for you, they come through me first. I mean that.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangClose2", "I used to think home was a gang. Now I think it might be a person.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyClose0", "You know what I've never told anybody? I'd do this for nothing. For you. Don't spread it around, it's bad for my rates.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyClose1", "That place on the coast I'm saving for? Been wondering if you'd like it.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyClose2", "Everybody wants something from me. You're the first one who asks how I'm doing first.");
    this.Text("Cyberbane-CrewHeart-ToastHothead0", "To the ones we put in the ground. And to the next ones. Drink!");
    this.Text("Cyberbane-CrewHeart-ToastHothead1", "Bottoms up. Last one to finish starts the next fight.");
    this.Text("Cyberbane-CrewHeart-ToastCareful0", "To making it through another night. Small sips. We might need to move fast.");
    this.Text("Cyberbane-CrewHeart-ToastCareful1", "To good locks and better friends.");
    this.Text("Cyberbane-CrewHeart-ToastOldGang0", "To the ones who didn't make it. They'd be drinking with us if they could.");
    this.Text("Cyberbane-CrewHeart-ToastOldGang1", "To family. The kind you pick.");
    this.Text("Cyberbane-CrewHeart-ToastMoney0", "To getting paid. And to you, for paying.");
    this.Text("Cyberbane-CrewHeart-ToastMoney1", "This bottle costs more than my first gun. Worth every eddie.");
    this.Text("Cyberbane-CrewHeart-ThanksHothead0", "Don't thank me. Point me at the next one.");
    this.Text("Cyberbane-CrewHeart-ThanksHothead1", "Hah. Anytime. Seriously, anytime.");
    this.Text("Cyberbane-CrewHeart-ThanksCareful0", "You don't have to. But I'm glad you did.");
    this.Text("Cyberbane-CrewHeart-ThanksCareful1", "Just watching your back. Somebody has to.");
    this.Text("Cyberbane-CrewHeart-ThanksOldGang0", "That's what we do for each other. Always.");
    this.Text("Cyberbane-CrewHeart-ThanksOldGang1", "You'd do the same for me. You already have.");
    this.Text("Cyberbane-CrewHeart-ThanksMoney0", "Thanks are nice. Eddies are nicer. But... thanks.");
    this.Text("Cyberbane-CrewHeart-ThanksMoney1", "Careful, boss. Gratitude's how they get you working for free.");
    this.Text("Cyberbane-CrewHeart-TextCheckIn", "How you holding up?");
    this.Text("Cyberbane-CrewHeart-TextMeetHome", "Meet me at the stronghold.");
    this.Text("Cyberbane-CrewHeart-TextThanks", "Thanks. For everything.");
    this.Text("Cyberbane-CrewHeart-ReplyHurt", "Still sore. The doc's got me on the good stuff, though. Thanks for asking.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInHotheadGood", "Bored out of my skull. Got anything that needs hitting?");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInHotheadLow", "Honestly? Sick of sitting around while you do whatever. Give me something real.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInCarefulGood", "All quiet. Watching the streets. You?");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInCarefulLow", "I'm fine. Just wondering where all this is going.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInOldGangGood", "Good, family. Better now you asked.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInOldGangLow", "Been thinking about the old crew. About how things end. I'll be fine.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInMoneyGood", "Counting eddies. Best kind of day.");
    this.Text("Cyberbane-CrewHeart-ReplyCheckInMoneyLow", "Could be better. My account could definitely be better.");
    this.Text("Cyberbane-CrewHeart-ReplyMeet1", "Heading over now. See you there.");
    this.Text("Cyberbane-CrewHeart-ReplyMeet2", "Sure thing. I'll grab a bottle on the way.");
    this.Text("Cyberbane-CrewHeart-ReplyThanksHothead", "For what, kicking ass? Anytime.");
    this.Text("Cyberbane-CrewHeart-ReplyThanksCareful", "You're welcome. Stay safe.");
    this.Text("Cyberbane-CrewHeart-ReplyThanksOldGang", "Always. You know that.");
    this.Text("Cyberbane-CrewHeart-ReplyThanksMoney", "Thanks accepted. Tips also accepted.");
    this.Text("Cyberbane-CrewHeart-WordSore", "sore at you");
    this.Text("Cyberbane-CrewHeart-WordBitter", "bitter about you");
    this.Text("Cyberbane-CrewHeart-SayPush", "[Harsh] Shut up and pull yourself together.");
    this.Text("Cyberbane-CrewHeart-SayBelittle", "[Harsh] You talk too much.");
    this.Text("Cyberbane-CrewHeart-SayWarn", "[Threaten] Don't make me repeat myself.");
    this.Text("Cyberbane-CrewHeart-PushHothead", "Pull myself together? I'm the one holding this crew together, you ungrateful- Fine. Fine.");
    this.Text("Cyberbane-CrewHeart-PushCareful", "...Right. Understood. Won't happen again.");
    this.Text("Cyberbane-CrewHeart-PushOldGang", "My old boss talked to me like that once. Once.");
    this.Text("Cyberbane-CrewHeart-PushMoney", "Sure, boss. You pay, I pull. That's the deal.");
    this.Text("Cyberbane-CrewHeart-BelittleHothead", "I talk too much? Keep that up and you'll be doing your own talking, alone.");
    this.Text("Cyberbane-CrewHeart-BelittleCareful", "Okay. I'll keep my mouth shut, then. You won't hear from me.");
    this.Text("Cyberbane-CrewHeart-BelittleOldGang", "Funny. Back in my old crew, people listened when I talked.");
    this.Text("Cyberbane-CrewHeart-BelittleMoney", "Noted. Talking's free. Guess that's why it's worth nothing to you.");
    this.Text("Cyberbane-CrewHeart-WarnHothead", "You threatening me? Say that again. I dare you.");
    this.Text("Cyberbane-CrewHeart-WarnCareful", "N-no need. I heard you the first time.");
    this.Text("Cyberbane-CrewHeart-WarnOldGang", "I've taken orders from worse than you. Didn't like them either.");
    this.Text("Cyberbane-CrewHeart-WarnMoney", "Threats don't scare me, boss. Missing a payday does. You won't have to repeat yourself.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadFamily0", "If I go down out there, don't make a speech. Just get whoever did it. That's all I want from you.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadFamily1", "I used to think I'd die alone in some alley. Now I figure if I die, at least you'll be mad about it.");
    this.Text("Cyberbane-CrewHeart-StoryHotheadFamily2", "You're the only one who ever told me to calm down and I actually listened. Don't let it go to your head.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulFamily0", "I wrote my sister a message last week. First in years. Told her I've got people now. Meant you.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulFamily1", "I stopped counting the exits when you're in the room. I only noticed yesterday.");
    this.Text("Cyberbane-CrewHeart-StoryCarefulFamily2", "You want to know my real name? Not the street one. ...Another time. But you'd be the first.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangFamily0", "I'd die for this crew. I'd have said that about the old one too. Difference is, I think you'd die for me back.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangFamily1", "Took that old jacket of mine and cut the patch off last night. Didn't feel right wearing their colours any more.");
    this.Text("Cyberbane-CrewHeart-StoryOldGangFamily2", "When this is over, whatever over means here, I want us all at one table. Same as tonight. That's my whole dream.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyFamily0", "Put you in my will. Don't laugh, I've got a will. You get the place on the coast if I don't make it.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyFamily1", "Turned down a job yesterday. Good money. It was against you. I didn't even think about it.");
    this.Text("Cyberbane-CrewHeart-StoryMoneyFamily2", "Funny thing about counting eddies your whole life. Takes you forever to notice the things you can't count.");
    this.Text("Cyberbane-CrewHeart-ToastHothead2", "To the next fight. May it be loud.");
    this.Text("Cyberbane-CrewHeart-ToastCareful2", "To nobody following us home tonight.");
    this.Text("Cyberbane-CrewHeart-ToastOldGang2", "To the ones who stood with us when it counted.");
    this.Text("Cyberbane-CrewHeart-ToastMoney2", "To a full fund and an empty bottle.");
    // ---- Crew bonds (Reactions/CrewBonds.reds) ----
    this.Text("Cyberbane-CrewBonds-NotNow", "Not now.");
    // A name with its nickname, for every crew member, Rival and hunter. {0} first name, {1} nickname, {2} last name.
    // Put the nickname wherever your language has it, in front of the name if you like; keep its straight quotes.
    this.Text("Cyberbane-CrewBonds-NameWithNick", "{0} \"{1}\" {2}");
    // The same with a first name only. {0} first name, {1} nickname.
    this.Text("Cyberbane-CrewBonds-NameWithNickShort", "{0} \"{1}\"");
    this.Text("Cyberbane-CrewBonds-OutThere", " out there");
    // {0} " in" and a district, or " out there"
    this.Text("Cyberbane-CrewBonds-RecallScar", "This scar? Got it{0}. Still aches when it rains. Worth it, though.");
    // {0} the Rival's name
    this.Text("Cyberbane-CrewBonds-RecallScarBy", "{0} gave me this one. I haven't forgotten. Next time it goes the other way.");
    // {0} the rank they made
    this.Text("Cyberbane-CrewBonds-RecallPromoted", "Remember when you made me {0}? Didn't think I'd last that long. Didn't think you'd notice.");
    // {0} the gang
    this.Text("Cyberbane-CrewBonds-RecallWarWon", "I still think about the war with {0}. We hit them and they folded. Good day.");
    // {0} the gang
    this.Text("Cyberbane-CrewBonds-RecallWarLost", "{0} pushed us back that time. I still owe them for it. We all do.");
    // {0} how many
    this.Text("Cyberbane-CrewBonds-RecallKills", "{0} put down with you now. Not that I'm counting. I'm counting.");
    // {0} " in" and a district, or " out there"
    this.Text("Cyberbane-CrewBonds-RecallMourned", "I think about the one we buried{0}. Could've been any of us.");
    this.Text("Cyberbane-CrewBonds-RecallTrained", "All that training you paid for? Saved my life twice. Didn't tell you. Telling you now.");
    this.Text("Cyberbane-CrewBonds-RecallChrome", "First chrome I ever had put in was on your eddies. Still feels strange. Good strange.");
    this.Text("Cyberbane-CrewBonds-RecallNothing", "We haven't done much yet, you and me. Give it time.");
    // {0} days
    this.Text("Cyberbane-CrewBonds-BonusInDays", "Another one in {0} days");
    // {0} first name
    this.Text("Cyberbane-CrewBonds-BonusFor", "A bonus for {0}");
    // {0} first name
    this.Text("Cyberbane-CrewBonds-HelpBonusFor", "Out of your own pocket, sized by {0}'s weekly cut. Warms them and earns loyalty. One soon after another counts for less.");
    this.Text("Cyberbane-CrewBonds-BonusRow0", "Something for the week");
    this.Text("Cyberbane-CrewBonds-BonusRow1", "A real thank-you");
    this.Text("Cyberbane-CrewBonds-BonusRow2", "Something they won't forget");
    // {0} first name, {1} their weekly cut
    this.Text("Cyberbane-CrewBonds-BonusIntro", "A bonus for {0}, out of your own pocket. Their cut is {1} eddies a week, and a bonus is one, two or four of those. The bigger it is, the more it means to them. One every few days at most, and one soon after the last means less than the first.");
    // {0} first name, {1} eddies
    this.Text("Cyberbane-CrewBonds-YouGaveBonus", "you gave {0} a bonus of {1} eddies.");
    this.Text("Cyberbane-CrewBonds-Bonus0Hothead", "Ha! Drinks are on me tonight. Well. On you.");
    this.Text("Cyberbane-CrewBonds-Bonus0Careful", "Thanks. I'll put it somewhere safe.");
    this.Text("Cyberbane-CrewBonds-Bonus0OldGang", "Didn't have to. Appreciated all the same.");
    this.Text("Cyberbane-CrewBonds-Bonus0Money", "Now that's a thank-you I understand.");
    this.Text("Cyberbane-CrewBonds-Bonus1Hothead", "That's a lot of eddies. Whoever's next on the list, they're mine.");
    this.Text("Cyberbane-CrewBonds-Bonus1Careful", "That's generous. Too generous, maybe. Thank you.");
    this.Text("Cyberbane-CrewBonds-Bonus1OldGang", "You look after your own. That's rare out here.");
    this.Text("Cyberbane-CrewBonds-Bonus1Money", "Now we're talking. You just bought yourself a lot of goodwill.");
    this.Text("Cyberbane-CrewBonds-Bonus2Hothead", "...Choom. I don't know what to say. I'd walk into fire for you. I mean, I already do.");
    this.Text("Cyberbane-CrewBonds-Bonus2Careful", "This is too much. I mean it. ...I'm keeping it, though.");
    this.Text("Cyberbane-CrewBonds-Bonus2OldGang", "Nobody's ever done that for me. Not once. I won't forget it.");
    this.Text("Cyberbane-CrewBonds-Bonus2Money", "Okay. You've got me. Whatever you need, whenever.");
    this.Text("Cyberbane-CrewBonds-BonusAgainHothead", "Again? Not complaining. Not complaining at all.");
    this.Text("Cyberbane-CrewBonds-BonusAgainCareful", "Another one? You sure? ...Thanks.");
    this.Text("Cyberbane-CrewBonds-BonusAgainOldGang", "You keep doing this. You know you don't have to.");
    this.Text("Cyberbane-CrewBonds-BonusAgainMoney", "Wouldn't say no. Never say no.");
    // {0} percent
    this.Text("Cyberbane-CrewBonds-ShareRow", "Share {0}% of it with the crew");
    this.Text("Cyberbane-CrewBonds-HelpShare", "Out of the crew fund, to everybody on the roster. Earns loyalty from all of them. Once a week.");
    this.Text("Cyberbane-CrewBonds-HelpShareWin", "Out of the crew fund, to everybody on the roster. After a win like this one it means more. Once a week.");
    // {0} days
    this.Text("Cyberbane-CrewBonds-ShareInDays", "Shared lately: again in {0} days");
    // {0} eddies shared out
    this.Text("Cyberbane-CrewBonds-YouShared", "you shared {0} eddies of the crew fund with the crew.");
    // {0} eddies each
    this.Text("Cyberbane-CrewBonds-Shared", "Fund paid out, {0} each. Nobody's complaining.");
    // {0} eddies each
    this.Text("Cyberbane-CrewBonds-SharedAfterWin", "{0} each, right after a win like that. The crew's not going to forget it.");
    // {0} the district
    this.Text("Cyberbane-CrewBonds-PartyDistrict", "Your crew is celebrating {0}. It's theirs now, and they know who to thank.");
    // {0} the gang
    this.Text("Cyberbane-CrewBonds-PartyWar", "Your crew is celebrating the war with {0}. Loud music, cheap synth-booze, everybody still breathing.");

    // ---- Netrunning (Reactions/Netrunning.reds) ----
    this.Text("Cyberbane-Netrunning-SayBreach", "[Breach] Let's see what you got.");
    this.Text("Cyberbane-Netrunning-Emptied1", "That was everything I had! Everything!");
    this.Text("Cyberbane-Netrunning-Emptied2", "You cleaned me out... Happy now?");
    this.Text("Cyberbane-Netrunning-NothingLeft", "You already took it all. There's nothing left.");
    this.Text("Cyberbane-Netrunning-NoDeck", "With what? You don't even have a deck.");
    // {0} the eddies
    this.Text("Cyberbane-Netrunning-YouTook", "you emptied their account: {0} eddies.");
    // {0} the place, {1} the gang, {2} the eddies
    this.Text("Cyberbane-Netrunning-StrongholdBreached", "you breached the network at {0}. {1} lost {2} eddies of their take, and you can see every one of them in there.");
    this.Text("Cyberbane-CrewTitles-Kingpin", "Kingpin");
    this.Text("Cyberbane-CrewTitles-Conqueror", "Conqueror");
    this.Text("Cyberbane-CrewTitles-FamilyHead", "Head of the Family");
    this.Text("Cyberbane-CrewTitles-Kingmaker", "Kingmaker");
    this.Text("Cyberbane-CrewTitles-Turncoat", "Turncoat");
    this.Text("Cyberbane-CrewTitles-BloodThicker", "Blood Is Thicker");
    this.Text("Cyberbane-CrewTitles-IronHand", "Iron Hand");
    this.Text("Cyberbane-CrewTitles-OneRoof", "Under One Roof");
    this.Text("Cyberbane-CrewTitles-HowKingpin", "Have your crew hold three districts");
    this.Text("Cyberbane-CrewTitles-HowConqueror", "Win three wars with your crew");
    this.Text("Cyberbane-CrewTitles-HowFamilyHead", "Grow your crew into a gang.");
    this.Text("Cyberbane-CrewTitles-HowKingmaker", "Put one of your lieutenants in charge of three of your districts");
    this.Text("Cyberbane-CrewTitles-HowTurncoat", "Take your crew to war against a gang that counts you a friend.");
    this.Text("Cyberbane-CrewTitles-HowBloodThicker", "Have three of your crew who count you as family");
    this.Text("Cyberbane-CrewTitles-HowIronHand", "Be hard on your crew, again and again");
    this.Text("Cyberbane-CrewTitles-HowOneRoof", "Make one of your homes the crew's stronghold, with at least three of them on the roster.");
    this.Text("Cyberbane-CrewTitles-PerkKingpin", "Street tax and tribute pay 20% more, and your kills hurt a gang's hold on its streets 10% more.");
    this.Text("Cyberbane-CrewTitles-PerkConqueror2", "Your crew counts for 15% more in a gang war, and enemies are 10% more likely to break.");
    this.Text("Cyberbane-CrewTitles-PerkFamilyHead2", "Your crew warms to you 25% faster, and your name grows 5% faster.");
    this.Text("Cyberbane-CrewTitles-PerkKingmaker2", "Your crew counts for 10% more in a gang war, and your kills hurt a gang's hold on its streets 15% more.");
    this.Text("Cyberbane-CrewTitles-PerkTurncoat", "Enemies are 15% more likely to break, but every gang thinks 25% worse of you for what you do to them.");
    this.Text("Cyberbane-CrewTitles-PerkBloodThicker2", "Your crew warms to you 50% faster and holds 25% less against you.");
    this.Text("Cyberbane-CrewTitles-PerkIronHand2", "Your crew holds half as much against you when you're hard on them, and enemies are 10% more likely to break, but the street warms to you 10% slower.");
    this.Text("Cyberbane-CrewTitles-PerkOneRoof2", "Your crew holds 25% less against you, and people greet you on the street sooner.");
  }

  // ---- The crew's health bars (UI/CrewBars.reds). ----------------------------------------------------------------
  protected func DefineCrewBars() -> Void {
    // {0} is the crew member's name.
    this.Text("Cyberbane-CrewBars-Down", "{0}   down");
  }

  // ---- At their mercy (Reactions/Mercy.reds): beaten, or giving up, and what the gang calls you after. -------------
  protected func DefineMercy() -> Void {
    // Said by the one standing over you. Their gang is the speaker.
    // The Hub's log. {0} is the gang.
    this.Text("Cyberbane-Hud-YouWereBeatenBy", "{0} beat you and let you live.");
    this.Text("Cyberbane-Hud-YouWereBeaten", "A gang beat you and let you live.");
    this.Text("Cyberbane-Hud-YouGaveYourselfUpTo", "You gave yourself up to {0}.");
    this.Text("Cyberbane-Hud-YouGaveYourselfUp", "You gave yourself up to a gang.");
    this.Text("Cyberbane-Hud-YouWentBackOnYourWordTo", "You went back on your word to {0} and walked into their streets.");
    this.Text("Cyberbane-Hud-YouWentBackOnYourWord", "You went back on your word to a gang.");
    this.Text("Cyberbane-Mercy-GloatStayDown", "Stay down. That's all we wanted to see.");
    this.Text("Cyberbane-Mercy-GloatKnowYourPlace", "Now you know your place. Walk away.");
    this.Text("Cyberbane-Mercy-GloatNotWorthIt", "Not worth the bullet. Remember this.");
    this.Text("Cyberbane-Mercy-TermsGaveUp", "Smart. Now let's talk about what this costs you.");
    this.Text("Cyberbane-Mercy-TermsStayDown", "Stay down. Nobody shoots. Now we talk terms.");
    this.Text("Cyberbane-Mercy-TermsNowWeTalk", "Still breathing? Good. Now you pay.");
    this.Text("Cyberbane-Mercy-TooLateToBeg", "Too late to beg.");
    this.Text("Cyberbane-Mercy-NoSurrender", "Hands up? Not for you.");
    // A note: {0} is the gang.
    this.Text("Cyberbane-Mercy-TalkHint", "{0} want something before you walk: talk to the one standing over you, and don't take long.");
    this.Text("Cyberbane-Mercy-NobodyToGiveUpTo", "nobody here to give up to.");
    // What you can say. {0} eddies; {0} the car; {0} the district, {1} days.
    this.Text("Cyberbane-Mercy-PayLine", "[Pay {0} eddies] Fine. Here you go.");
    this.Text("Cyberbane-Mercy-CarLine", "[Give up the {0}] Fine, be my guest.");
    this.Text("Cyberbane-Mercy-LeaveLine", "[Stay out of {0} for {1} days] Stay outta your hair, then.");
    this.Text("Cyberbane-Mercy-RefuseLine", "[Refuse] No way.");
    this.Text("Cyberbane-Mercy-YourCar", "car");
    // Their answers. {0} the car or the district.
    this.Text("Cyberbane-Mercy-PaidSmart", "Pleasure doing business. Now crawl home.");
    this.Text("Cyberbane-Mercy-PaidPleasure", "Smart choice. We never met.");
    this.Text("Cyberbane-Mercy-CantPay", "You can't cover that. Wrong answer.");
    this.Text("Cyberbane-Mercy-CarTaken", "Nice ride. The {0}'s ours now. Want it back? Come and take it.");
    this.Text("Cyberbane-Mercy-CarNoGoodCash", "Car's no good to us. We'll take the eddies.");
    this.Text("Cyberbane-Mercy-LeaveDone", "Stay out of {0}. We'll be watching.");
    this.Text("Cyberbane-Mercy-WrongAnswer", "Wrong answer.");
    this.Text("Cyberbane-Mercy-YourFuneral", "Your funeral.");
    // Texts from the gang. {0} eddies; {0} the district; {0} the gang, {1} the name.
    this.Text("Cyberbane-Mercy-RobbedText", "Took {0} eddies off you while you lay there. Call it a lesson.");
    this.Text("Cyberbane-Mercy-BarWarning", "You said you'd stay out of {0}. Leave now, or we come for you.");
    this.Text("Cyberbane-Mercy-BarBroken", "You broke your word about {0}. Deal's off.");
    this.Text("Cyberbane-Mercy-NameEarned", "Everybody in {0} calls you \"{1}\" now. Get used to it.");
    // Notes. {0} the gang, {1} the name.
    this.Text("Cyberbane-Mercy-NameGone", "{0} don't call you \"{1}\" any more.");
    this.Text("Cyberbane-Mercy-CarsBack", "{0} couldn't keep what they took: your cars are back in your garage.");
    // What a gang calls you. {0} is the gang. Lost to them:
    this.Text("Cyberbane-Mercy-NameBeaten0", "{0}'s Doormat");
    this.Text("Cyberbane-Mercy-NameBeaten1", "{0}'s Punching Bag");
    this.Text("Cyberbane-Mercy-NameBeaten2", "Kneels-for-{0}");
    this.Text("Cyberbane-Mercy-NameBeatenCrude0", "{0}'s Bitch");
    this.Text("Cyberbane-Mercy-NameBeatenCrude1", "{0}'s Spittoon");
    this.Text("Cyberbane-Mercy-NameBeatenCrude2", "{0}'s Sorry Ass");
    // Gave up to them ({0} is the gang):
    this.Text("Cyberbane-Mercy-NameGaveUp0", "{0}'s Lapdog");
    this.Text("Cyberbane-Mercy-NameGaveUp1", "{0}'s White Flag");
    this.Text("Cyberbane-Mercy-NameGaveUp2", "Begged-{0}");
    this.Text("Cyberbane-Mercy-NameGaveUpCrude0", "{0}'s Bootlicker");
    this.Text("Cyberbane-Mercy-NameGaveUpCrude1", "{0}'s Little Bitch");
    this.Text("Cyberbane-Mercy-NameGaveUpCrude2", "Pissed-Themself-for-{0}");
    // Kept running from their Rivals ({0} is the gang):
    this.Text("Cyberbane-Mercy-NameRan0", "Runs-from-{0}");
    this.Text("Cyberbane-Mercy-NameRan1", "{0}'s Rabbit");
    this.Text("Cyberbane-Mercy-NameRan2", "Never-Faced-{0}");
    this.Text("Cyberbane-Mercy-NameRanCrude0", "{0}'s Chickenshit");
    this.Text("Cyberbane-Mercy-NameRanCrude1", "Shat-and-Ran-from-{0}");
    this.Text("Cyberbane-Mercy-NameRanCrude2", "{0}'s Yellow Ass");
  }

  // The guide (UI/Guide.reds): the button on every Hub screen, and a page for each part of the mod. A page has a name for
  // the list, a short opening text (-Text), and up to four parts (-How, -Do, -Tips, -Settings), shown under the headings
  // below in that order. A part is a list of points, one to a line: keep every \n between them. The game puts the heading
  // over each part and the Point line around each point. Words in quotes are a button, screen or setting, so give them
  // the words you gave those. A page longer than the English is drawn a little smaller to fit.
  protected func DefineGuide() -> Void {
    this.Text("Cyberbane-Guide-Button", "Guide");
    this.Text("Cyberbane-Guide-Close", "Close the guide");
    this.Text("Cyberbane-Guide-Help", "How everything here works, a page at a time.");
    this.Text("Cyberbane-Guide-Blurb", "How it all works. Pick a page on the left, or a screen above to go back.");
    // {0} the name of a Hub screen, as on its tab
    this.Text("Cyberbane-Guide-GoTo", "Go to the {0} screen");
    // {0} the title of an expansion's card, e.g. The Nations
    this.Text("Cyberbane-Guide-GoToCard", "Open {0}");
    this.Text("Cyberbane-Guide-GoHelp", "Closes the guide and takes you there.");
    // The headings over a page's parts.
    this.Text("Cyberbane-Guide-Head-How", "HOW IT WORKS");
    this.Text("Cyberbane-Guide-Head-Do", "WHAT TO DO");
    this.Text("Cyberbane-Guide-Head-Tips", "GOOD TO KNOW");
    this.Text("Cyberbane-Guide-Head-Settings", "IN MOD SETTINGS");
    // {0} one point of a part, as it is written in the page's text
    this.Text("Cyberbane-Guide-Point", "- {0}");
    // A chapter, as a heading in the list, and its pages.
    this.Text("Cyberbane-Guide-ChapterBasics", "The basics");
    this.Text("Cyberbane-Guide-Start", "Start here");
    this.Text("Cyberbane-Guide-Start-Text", "Cyberbane makes Night City remember you. The gangs, the street and the people you beat all react to what you do.");
    this.Text("Cyberbane-Guide-Start-How", "There's nothing to switch on. Do your gigs, walk around and get into fights, and it finds you.\nHurt a gang and it sends people after you. Help one and it starts to help you.\nSomebody who gets away from you may come back later as a Rival, with a scar and a grudge.\nOnce people know your name, you can hire a crew and take streets from the gangs.\nIt starts slow. Below Street Cred 20 gangs and Rivals come less often, and apex squads and bounty hunters wait until 15.");
    this.Text("Cyberbane-Guide-Start-Do", "Talk to people. Put your gun away, look at somebody and press F.\nOpen the Hub to see where you stand, and press \"Guide\" when you want to know how something works.");
    this.Text("Cyberbane-Guide-Hub", "Reading the Hub");
    this.Text("Cyberbane-Guide-Hub-Text", "The Hub is Cyberbane's tab in the game menu, after the Journal. Its seven screens run along the top.");
    this.Text("Cyberbane-Guide-Hub-How", "Standing shows your four scores, who is on their way and any price on your head.\nGangs lists every gang and corporation and how each one sees you.\nStreets shows who holds each district, or how far your name carries there.\nRivals are the people with a personal reason to find you.\nCrew has your own people, your wars and your squads.\nTitles lists what the street calls you, and History everything you've done.");
    this.Text("Cyberbane-Guide-Hub-Do", "Click a row to pick it. The buttons at the bottom right act on what you picked, and pointing at one tells you what it does.\nAnything you can't take back asks you to click twice.\nPress \"Show as a list\" at the top left to swap a picture for a list.\nTurn on \"Hub in the pause menu\" to open it from Escape as well.");
    this.Text("Cyberbane-Guide-Name", "Your name and your scores");
    this.Text("Cyberbane-Guide-Name-Text", "Four scores on the Standing screen say what the city thinks of you. Every district keeps its own opinion as well.");
    this.Text("Cyberbane-Guide-Name-How", "Renown is how far your name has travelled. Your Street Cred gives you a start.\nDread is how frightening you are. It makes people step back, run or give up.\nVisible chrome is what people see when you walk past.\nConduct goes up when you spare people and down when you kill bystanders or somebody who gave up.");
    this.Text("Cyberbane-Guide-Name-Do", "Win a district over by putting gangers down where people can see it, sparing people and bringing cyberpsychos in alive.\nKill a civilian and that district turns its back on you for a week.\nWear a mask and people can't be sure it's you.");
    this.Text("Cyberbane-Guide-Name-Tips", "People talk about you as you pass. Masked, they can only guess.");
    this.Text("Cyberbane-Guide-Talk", "Talking to people");
    this.Text("Cyberbane-Guide-Talk-Text", "You can talk to almost anybody on the street. People answer in their own voice, and V talks back.");
    this.Text("Cyberbane-Guide-Talk-Do", "Put your gun away, walk up and look at them, then press F, or A on a controller.\nAsk what's going on, or who runs these streets.\nBuy a Rival's hiding place or safe passage from a ganger, or pay them to call off a crew.\nGreet them, lean on them, or talk one down before anybody draws.\nTo make somebody talk, grab a ganger from behind, crouch over one you've put down, or scan one.");
    this.Text("Cyberbane-Guide-Talk-Tips", "While you talk to one of a gang, the others hold their fire. Reach for a weapon and the talk is over.\nWhen somebody won't talk, the prompt goes grey and says why.\nFixers, vendors, ripperdocs and joytoys keep the game's own conversations.");
    this.Text("Cyberbane-Guide-Phone", "Texts and map pins");
    this.Text("Cyberbane-Guide-Phone-Text", "Gangs, Rivals, brokers and your crew text you. Anything with a place and a time goes on your map.");
    this.Text("Cyberbane-Guide-Phone-How", "Some texts ask you something. Answer in the thread with the replies it offers.\nAt dawn a broker texts you what happened overnight and what is coming.\nAfter something big a pin marks the spot for a day. Point at a pin to see what it is.\nA pin under a fast travel point shows when you zoom in, or when you hide Fast Travel in the map's filters.");
    this.Text("Cyberbane-Guide-Phone-Settings", "\"Where messages go\" sends them to the phone, to cards on screen, or nowhere.\n\"How much you hear\" spaces out the chatter. Warnings, offers and your crew always come through.\n\"How long messages stay on screen\" gives you longer to read.");
    this.Text("Cyberbane-Guide-Peace", "Staying out of trouble");
    this.Text("Cyberbane-Guide-Peace-Text", "Some places are always quiet, and a gang that has sent people after you can still lose you.");
    this.Text("Cyberbane-Guide-Peace-How", "Nobody comes for you at home, which takes in your apartment's lobby and car park.\nSafe areas, jobs and story scenes are quiet too, and nobody new is sent while the police are after you.\nAfter a fight everybody backs off for a while, and a night in your own bed buys a few hours more.");
    this.Text("Cyberbane-Guide-Peace-Do", "Change how you look, wear a mask, leave the district, ride the metro or go home. One sends them the wrong way, two may lose them.\nIf you live in a house from another mod, stand inside it and turn on \"Make where I stand a home\".");
    this.Text("Cyberbane-Guide-Peace-Tips", "None of that shakes a gang in a vendetta with you, one with a tracker on you, or one whose streets you're on.");
    this.Text("Cyberbane-Guide-ChapterGangs", "Gangs and Rivals");
    this.Text("Cyberbane-Guide-Gangs", "Friends and enemies");
    this.Text("Cyberbane-Guide-Gangs-Text", "Every gang and corporation sees you as Allied, Friendly, Neutral, Hostile or Vendetta.");
    this.Text("Cyberbane-Guide-Gangs-How", "Kill their people and you slide down. Do them favours, fight beside them or hurt their enemies and you climb.\nHostile gangs send crews after you, and in a vendetta their people shoot on sight.\nFriendly gangs help you and charge you less, and now and then they ask for something back.");
    this.Text("Cyberbane-Guide-Gangs-Do", "Pick a gang on the Gangs screen to see where you stand with them and why.\nPay an enemy off for real peace, or pay less every few days to be left alone, which makes them richer and you look weaker.");
    this.Text("Cyberbane-Guide-Gangs-Settings", "\"How gangs and corps see you\" puts any of them where you want them, and \"Factions\" switches one off.");
    this.Text("Cyberbane-Guide-InTheGang", "In the gang");
    this.Text("Cyberbane-Guide-InTheGang-Text", "Stay Allied with a gang and sooner or later they ask you to join.");
    this.Text("Cyberbane-Guide-InTheGang-How", "You start as a prospect. Duties, enemy Rivals put down and their people saved raise you to soldier, lieutenant, right hand.\nBreak their one rule and you're warned; again within a week and you're out.\nDues are taken weekly, less at each rank.");
    this.Text("Cyberbane-Guide-InTheGang-Do", "Their people greet you by rank, and their enemies' Rivals come for you first.\nAs right hand, you name who leads when two of theirs fight over the chair.");
    this.Text("Cyberbane-Guide-InTheGang-Tips", "Kill one of theirs in cold blood in front of people and you're warned. Twice, or one of their Rivals, and you're a traitor.\n\"One of theirs\" in Mod Settings switches all of it off.");
    this.Text("Cyberbane-Guide-TheLaw", "The law");
    this.Text("Cyberbane-Guide-TheLaw-Text", "NCPD keeps its own view of you, on the Gangs screen like any gang's.");
    this.Text("Cyberbane-Guide-TheLaw-How", "Every Rival you bring down and every cyberpsycho you put down alive raises it. Hurting officers drops it.");
    this.Text("Cyberbane-Guide-TheLaw-Do", "At Friendly or better, officers say they owe you. NCPD pays a bounty on every Rival you bring down, and once a day an officer tells you where a Rival is lying low, free.");
    this.Text("Cyberbane-Guide-TheLaw-Tips", "None of it changes how the police hunt you: a crime is still a crime.\n\"NCPD and MaxTac\" under \"Factions\" in Mod Settings switches it off.");
    this.Text("Cyberbane-Guide-Hunted", "When they come for you");
    this.Text("Cyberbane-Guide-Hunted-Text", "A gang that hates you sends people after you in its own time. The Standing screen shows whose turn is next.");
    this.Text("Cyberbane-Guide-Hunted-How", "They come sooner if you've just hurt them, if you're on their streets, and at night.\nA scout often comes first. Stop the scout or pay them off and the crew never finds you.\nSometimes a crew waits for you on a road you're driving.\nWhen most of a crew is down the rest run, and they may come back with more.\nKill enough of one gang and it sends its apex squad, its best fighters, ready for your level and your chrome.");
    this.Text("Cyberbane-Guide-Hunted-Settings", "\"How eager gangs are\" and \"Apex squads\" turn it down or off.\nNobody appears within 25 metres of you. \"Nearest an enemy appears (metres)\" moves that out to 100.");
    this.Text("Cyberbane-Guide-Price", "A price on your head");
    this.Text("Cyberbane-Guide-Price-Text", "Make somebody angry enough and they put money on you. Hunters come, one or two at a time, for as long as the price stands.");
    this.Text("Cyberbane-Guide-Price-How", "It can be a gang that wants blood, a corporation that hates you, or a top Rival.\nA corporation that wants you dead sends its own kill teams as well.\nSome hunters leave a tracker on you, and for half a day the people after you know where you are.\nA gang that has buried a lot of people because of you can call open season, with a fresh crew every hour for a day.");
    this.Text("Cyberbane-Guide-Price-Do", "The Standing screen shows who is paying and how much, and you can pay it off there.\nSpend a minute somewhere safe and you find a tracker and dig it out.");
    this.Text("Cyberbane-Guide-Price-Settings", "\"A price on your head\", \"Trackers\", \"Open season\" and \"The corporations hire killers\" each switch one off.");
    this.Text("Cyberbane-Guide-Losing", "Losing a fight");
    this.Text("Cyberbane-Guide-Losing-Text", "Going down to a gang doesn't have to be the end.");
    this.Text("Cyberbane-Guide-Losing-How", "A gang that hates you most finishes it.\nThe rest name a price: eddies, one of your cars, or a few days out of the district. Answer fast or they take your cash.\nA gang whose people you've spared may just gloat and leave.\nLose to one gang again, or keep running from its Rivals, and it gives you a name. Its people are harder to scare while the name sticks.");
    this.Text("Cyberbane-Guide-Losing-Do", "Set \"Give up (key)\" to give up in the middle of a fight.\nIf you promised to stay out of a district, stay out. You get one warning.\nBeat one of the gang's crews or kill one of its Rivals and the name goes, the promise is off and your cars come home.");
    this.Text("Cyberbane-Guide-Losing-Settings", "\"At their mercy\" turns all of this off.");
    this.Text("Cyberbane-Guide-Rivals", "Rivals");
    this.Text("Cyberbane-Guide-Rivals-Text", "A Rival is somebody who walked away from you. They have a name, a face and a memory, and they come back tougher.");
    this.Text("Cyberbane-Guide-Rivals-How", "You make one when somebody escapes a fight, when you let somebody live, or when somebody kills you.\nThey climb in their gang while you're busy. At the top they carry chrome worth taking, bring bodyguards and fight like a boss.\nSome have a weak spot, and somebody on the street knows it.\nKilling one usually ends it, though family may take their place and some people don't stay dead.");
    this.Text("Cyberbane-Guide-Rivals-Do", "Put one down alive and talk. Let them go, make them name another Rival, run them out of town, shame them or hire them.\nCall it even, or pay their gang in [Deal] if it likes you, to end it.");
    this.Text("Cyberbane-Guide-Rivals-Settings", "\"Max active Rivals\" and \"Rival strength\" set how many and how hard.");
    this.Text("Cyberbane-Guide-RivalComing", "When a Rival comes for you");
    this.Text("Cyberbane-Guide-RivalComing-Text", "A Rival doesn't just turn up. Word reaches you first, then they pick up your trail, then they wait for their moment.");
    this.Text("Cyberbane-Guide-RivalComing-How", "First a broker texts that somebody is asking about you.\nThen the Rival says how they mean to come: a call-out, a calling card, their people first, or a wait.\nOnce close they wait for a moment: you leaving a car or a shop, a job done, you on their streets, or night where they come from.\nTheir gang's people know when they're close, and so does anybody who saw them asking.\nThey open with what you did to them last time.\nOnce the fight is over you hear what it changed for them.");
    this.Text("Cyberbane-Guide-RivalAhead", "Staying ahead of a Rival");
    this.Text("Cyberbane-Guide-RivalAhead-Text", "You can't stop a Rival coming, but you can choose how it goes.");
    this.Text("Cyberbane-Guide-RivalAhead-Do", "Drive out of the district while they're close and you lose them once.\nLie low at home or sleep it off and they wait, but bring more people.\nThe Rivals screen shows how close they are and what's riding on it.");
    this.Text("Cyberbane-Guide-RivalAhead-Tips", "A Rival meets you once a day at most.\nOne who has killed you twice running stops bringing help.");
    this.Text("Cyberbane-Guide-RivalAhead-Settings", "\"Slow time as a Rival walks up\" turns off the slow moment when they arrive.\n\"Chance a Rival comes unannounced\" sets how often one skips all of this.");
    this.Text("Cyberbane-Guide-RivalDeal", "Dealing with a Rival");
    this.Text("Cyberbane-Guide-RivalDeal-Text", "You don't have to wait for a Rival to find you.");
    this.Text("Cyberbane-Guide-RivalDeal-How", "A strong Rival may move into a place you cleared on an old gig. It goes on your map, with their crew and everything they own inside.\nWhen one gets close and nobody has fired yet, you can talk. Stare them down, draw first, walk away, or make it just the two of you.");
    this.Text("Cyberbane-Guide-RivalDeal-Do", "Pick one on the Rivals screen and read their file: what you did to them, what they did to you and how high they've climbed.\nPay to learn where they're lying low and catch them on your terms.\nPress \"Call them out\" and they come to a place you name, with their people.\nAsk a ganger where a Rival is hiding, and pay for it or frighten it out of them.\nPress \"Forget this rival\" to take one off the board for good.");
    this.Text("Cyberbane-Guide-ChapterStreets", "The streets");
    this.Text("Cyberbane-Guide-Events", "Gang events near you");
    this.Text("Cyberbane-Guide-Events-Text", "Gangs hold funerals, parties, arms deals, shakedowns and sit-downs. You hear about them, and they go on your map with a time.");
    this.Text("Cyberbane-Guide-Events-Do", "Be there when it starts. If you're early, wait out of sight or skip to the hour from the Standing screen.\nWalk up to one side before the shooting starts and say you're with them, and they fight beside you.\nA gang that likes you may invite you to its sit-down. Stand close when it's settled and you speak for them.\nBreak one up with a gun and you take what was on the table, and maybe make a Rival.");
    this.Text("Cyberbane-Guide-Events-Tips", "They wait a while if you're late, and text you if held up.\nIn a street fight, a side down to its last one or two runs.");
    this.Text("Cyberbane-Guide-Events-Settings", "\"Skip time (key)\" skips to the hour without opening the Hub.\n\"How often gangs get together\" sets the pace.");
    this.Text("Cyberbane-Guide-Money", "Bagmen, favours and debts");
    this.Text("Cyberbane-Guide-Money-Text", "There's money moving on every street, and some of it can end up yours.");
    this.Text("Cyberbane-Guide-Money-How", "Bagmen carry a gang's money across the district, and one who sees trouble coming runs.\nA bag holds eddies or goods. Sell the goods to the owners' enemies for a good price, or back to the owners for half.\nFriendly gangers sometimes need a hand, often with a debt. Some debtors pay because they've heard of you and others would rather fight.");
    this.Text("Cyberbane-Guide-Money-Do", "Walk up to a bagman with your gun put away.\nAsk a friendly ganger if they need a hand.\nAsk where a gang's people hang out, and its home goes on your map.");
    this.Text("Cyberbane-Guide-Money-Tips", "A gang that fears you may start paying you, and shops on friendly streets charge you less.");
    this.Text("Cyberbane-Guide-Bianca", "Bianca V's contracts");
    this.Text("Cyberbane-Guide-Bianca-Text", "Bianca V is the corporations' middleman. Now and then she texts you work from one that doesn't hate you.");
    this.Text("Cyberbane-Guide-Bianca-How", "The job is one of a competitor's people, at a place on your map, with two bodyguards.\nYou have about an hour. Put the target down and you're paid well, and the client thinks better of you.\nThe corporation that lost somebody thinks worse of you.\nShe also passes on what the corporations have to say, and warns you when one of them turns on you.");
    this.Text("Cyberbane-Guide-Bianca-Tips", "With the Corpo Expansion she has a lot more work, and it has its own pages in this guide.");
    this.Text("Cyberbane-Guide-Bianca-Settings", "\"Work for the corporations\" turns her contracts off.");
    this.Text("Cyberbane-Guide-ChapterCrew", "Your crew");
    this.Text("Cyberbane-Guide-CrewFind", "Finding your people");
    this.Text("Cyberbane-Guide-CrewFind-Text", "Your crew is up to five people who fight for you. Most start as Rookies, and every one has a temper, a past and your number.");
    this.Text("Cyberbane-Guide-CrewFind-Do", "Talk to a ganger whose gang isn't against you and ask them to join. The bigger your name there, the likelier a yes.\nSpare a Rival, then ask them the next time you put them down or when they text you.\nFrighten a ganger badly enough and they join on the spot.\nBrokers text you about solos for hire, more often while your crew is small. Hire one on the Crew screen.\nA gang that likes you may put forward one of its own.");
    this.Text("Cyberbane-Guide-CrewFind-Tips", "Each ganger answers you once.");
    this.Text("Cyberbane-Guide-CrewFind-Settings", "\"Your crew\" turns the whole crew off, and \"Frightened into joining\" sets how often a scared ganger joins.");
    this.Text("Cyberbane-Guide-CrewCall", "Calling them");
    this.Text("Cyberbane-Guide-CrewCall-Text", "Your crew stays out of the way until you call.");
    this.Text("Cyberbane-Guide-CrewCall-How", "Three come to a fight and go home when it's over. With nothing to fight, two walk with you.\nThey come to gigs and side jobs and ride in your car, and whoever has no seat follows in their own.\nThey stay out of the main story and safe places, and say why when they can't come.");
    this.Text("Cyberbane-Guide-CrewCall-Do", "On the phone, open My crew and send \"Need you. Now.\"\nIn the Hub, press \"Call your crew\" on the Crew screen, or set \"Call your crew (key)\".\nFor just one of them, pick them on the Crew screen and use the first button, or write to them in their own thread.");
    this.Text("Cyberbane-Guide-CrewCall-Settings", "\"Your crew on jobs\" sets where they may come, and \"Crew joins you on its streets\" whether they walk over to you.");
    this.Text("Cyberbane-Guide-CrewLoyalty", "Keeping them loyal");
    this.Text("Cyberbane-Guide-CrewLoyalty-Text", "Loyalty decides whether your people stand by you. The Hub warns you when somebody's is running low.");
    this.Text("Cyberbane-Guide-CrewLoyalty-How", "Be hard on them and they remember it. Let loyalty run low and somebody sells you out or turns on you.\nThey can be hurt and be out for a few hours, or die. The crew buries its own the next evening and remembers whether you came.\nNow and then, when a hit would have killed you, one of them gets you back on your feet.");
    this.Text("Cyberbane-Guide-CrewLoyalty-Do", "Sit with them, share a drink at home, thank them or write to ask how they are. Each counts once a day.\nWhen they ask for a day off, their cut, a better gun or a ripperdoc, give them an answer.\nWhen their cut is owed, pay it on the Crew view.");
    this.Text("Cyberbane-Guide-CrewLoyalty-Settings", "\"Your crew can die\" and \"Betrayal\" are under Your crew.");
    this.Text("Cyberbane-Guide-CrewWork", "Gear and ranks");
    this.Text("Cyberbane-Guide-CrewWork-Text", "Your people get better by winning fights, and by what you give them.");
    this.Text("Cyberbane-Guide-CrewWork-How", "They climb from Rookie to Legend by winning fights, and a Legend fights close to your own level.\nA Soldier can go after a gang's bag, a Veteran after one of your Rivals, and a Lieutenant brings a squad.");
    this.Text("Cyberbane-Guide-CrewWork-Do", "Pick somebody on the Crew screen and press \"Orders for\" and their name.\nGive them a weapon from your bag, and they fight the way it does.\nPut your spare chrome in them. The list shows what a piece changes before you choose.\nSend them to train, or spar with them yourself.\n\"Name, nickname and look\" renames them or changes their look.");
    this.Text("Cyberbane-Guide-CrewWork-Settings", "\"How hard your crew has it\" sets how fast they climb and how hard their wars are.");
    this.Text("Cyberbane-Guide-CrewJobs", "Jobs and the crew fund");
    this.Text("Cyberbane-Guide-CrewJobs-Text", "When you don't need them beside you, your people can work.");
    this.Text("Cyberbane-Guide-CrewJobs-How", "What they bring in goes to the crew fund, which pays their cut every week.\nThe fund buys a training room, an armoury, a second car and a stronghold.\nWhoever runs the money brings it to you every couple of days, and can get jumped on the way.");
    this.Text("Cyberbane-Guide-CrewJobs-Do", "In their orders, set them to earn, look for people, watch your house or run the crew's money.\nPress \"Send them on a job\" to send one after a gang's bag or one of your Rivals. You see the odds first.\nPut money of your own into the crew fund on the Crew view.");
    this.Text("Cyberbane-Guide-CrewJobs-Settings", "\"Crew jobs and the crew fund\" turns this off, and \"The weekly cut\" sets their pay.");
    this.Text("Cyberbane-Guide-CrewHome", "Home and stronghold");
    this.Text("Cyberbane-Guide-CrewHome-Text", "Give your crew a home and they're there when you walk in.");
    this.Text("Cyberbane-Guide-CrewHome-How", "A few of them are there when you walk in, talking or arguing about the coffee, and the first one to see you says hello.\nBring somebody home for the night and they clear out.\nA gang at war with your crew knows where you live. If they come for the house you hear about it, and you meet them outside.");
    this.Text("Cyberbane-Guide-CrewHome-Do", "Stand in one of your apartments, open the Crew view and make it the crew's home. The hurt heal faster there.\nBuy the stronghold from the crew fund and pick which home it is, and they move in. With the armoury too, crates of guns and chrome land in its stash every week.\nSet somebody to watch the house and they stand at your door and in the car park while you're in.");
    this.Text("Cyberbane-Guide-CrewHome-Settings", "\"Guards at home\" sets how many stand guard, from 0 to 3.");
    this.Text("Cyberbane-Guide-CrewSquads", "Squads");
    this.Text("Cyberbane-Guide-CrewSquads-Text", "Once somebody makes Lieutenant they start bringing people of their own, a squad.");
    this.Text("Cyberbane-Guide-CrewSquads-How", "A squad starts at four and grows to twelve at Legend. Its people come from the streets your crew holds and from your name, so it takes time.\nEach squad does one thing. There are fighters, lookouts, hitters, hustlers, guards and medics.\nAll of them count in a war, a few stand beside you when you lead an attack, and between wars they have quieter work.\nSquads are paid from the crew fund, except hustlers, who pay their own way.");
    this.Text("Cyberbane-Guide-CrewSquads-Do", "Click a squad on the Squads view to pick it.\nRename it, change what it does while it's still small, or hand it to somebody else when its leader is gone.");
    this.Text("Cyberbane-Guide-CrewLeave", "Sending home, letting go");
    this.Text("Cyberbane-Guide-CrewLeave-Text", "Your people can go home for now, or leave the crew for good.");
    this.Text("Cyberbane-Guide-CrewLeave-How", "Whoever leaves gives back anything of yours they carried.\nA Veteran or better retires instead, with \"Let them retire\", and stays a friend on the street who still sends word.\nPeople also leave on their own if you give them enough reasons.");
    this.Text("Cyberbane-Guide-CrewLeave-Do", "Press \"Send your crew home\" on the Crew screen, tell them on the phone, or use your key. They're still yours.\nTo let somebody go, pick them in the Roster on the Crew screen and press \"Orders for\" and their name, then \"Let them go\" twice.\nIf they're out with you, send them home first.");
    this.Text("Cyberbane-Guide-ChapterWar", "War and territory");
    this.Text("Cyberbane-Guide-WarStart", "Starting a war");
    this.Text("Cyberbane-Guide-WarStart-Text", "With a crew behind you, you can go to war with a gang and take its streets.");
    this.Text("Cyberbane-Guide-WarStart-How", "Lead it and the crew waits at the pin up to three hours. Being there counts for a lot, and walking away loses it.\nSent alone, they go in within the hour.\nScout first. A fight you go into blind may be an ambush.\nWar on a friend is a betrayal that your other friends remember.");
    this.Text("Cyberbane-Guide-WarStart-Do", "On the Crew screen, open the War view, press \"Go to war\" and pick a gang.\nOrder them to hit the gang's corners, raid a stash, go after a lieutenant, scout, or hold what you have.\nChoose who goes, then press \"Lead it yourself\" or \"Send them\".");
    this.Text("Cyberbane-Guide-WarStart-Settings", "Give no order for a few hours and your second gives one. \"Your second runs the wars\" off makes the crew wait for you.");
    this.Text("Cyberbane-Guide-WarEnd", "Winning and losing a war");
    this.Text("Cyberbane-Guide-WarEnd-Text", "A war ends with terms, a broken gang, or you calling it off.");
    this.Text("Cyberbane-Guide-WarEnd-How", "They hit back every few hours at your corners, your people out on jobs, or your home. Lookouts warn you, and if you get there in time you fight beside your people.\nA worn-out gang asks for terms: money, its streets, a lieutenant, or working for you. When you're the one losing, they name the terms.\nA gang you break stays broken for weeks.");
    this.Text("Cyberbane-Guide-WarEnd-Do", "Answer terms on the War view. Refuse them and the last move is their boss, with you at the door.\nIf one of yours is taken, pay for them, trade one of theirs, or go and get them within three days.\nSell back somebody of theirs you're holding, or turn them.\nYou can call a war off at any time, and they remember it.");
    this.Text("Cyberbane-Guide-WarEnd-Tips", "Every war gets a name and a page in History.");
    this.Text("Cyberbane-Guide-Territory", "Streets you hold");
    this.Text("Cyberbane-Guide-Territory-Text", "Win fights in a district and your crew gets a foothold there. Get enough and the district is yours.");
    this.Text("Cyberbane-Guide-Territory-How", "Your people stand on its corners. Half of what it makes goes to the crew fund and the shops keep the other half for you.\nWhoever lost it wants it back. You get a few hours' warning and a place on your map, and staying away loses you ground.\nGangs take streets from each other too, with or without you.");
    this.Text("Cyberbane-Guide-Territory-Do", "Walk up to a shopkeeper there to collect.\nPut a Lieutenant in charge of each district on the Crew view. A district with nobody in charge brings in half.\nSee who holds what on the Streets screen. With TweakXL, the world map lists your crew among its gangs.");
    this.Text("Cyberbane-Guide-Territory-Settings", "\"Turf wars\" off keeps every gang on its own streets.");
    this.Text("Cyberbane-Guide-Share", "Sharing a district");
    this.Text("Cyberbane-Guide-Share-Text", "A gang that counts you as a friend may offer to run a district together with your crew.");
    this.Text("Cyberbane-Guide-Share-How", "They text you once your crew means something on the streets, and after that the offer waits on their page on the Gangs screen.\nSay yes and the gangs in the way turn on you. You fight them one at a time, about a day apart, with your friends beside you.\nThen the streets are split, and your share goes to the crew fund every day.");
    this.Text("Cyberbane-Guide-Share-Do", "Every few days somebody tries to take it back. Go yourself, send some of your people, or say no.\nLose and you lose ground. Let your friends down three times in a row and the deal is off.");
    this.Text("Cyberbane-Guide-Share-Tips", "Nobody shares Dogtown or City Center.");
    this.Text("Cyberbane-Guide-ChapterYou", "You");
    this.Text("Cyberbane-Guide-Titles", "Titles and fighting styles");
    this.Text("Cyberbane-Guide-Titles-Text", "Do enough of one thing and the street finds a word for you. How you fight gets a name as well.");
    this.Text("Cyberbane-Guide-Titles-How", "Each title does something while you go by it. The Titles screen shows what earns each one and what it does.\nYour fighting style comes from what you do most. You can be a Butcher, a Ghost, an Operator, a Brawler, a Netrunner or Chromed.\nPeople talk about how you fight and gangs prepare for it. Fight another way for a while and it changes.");
    this.Text("Cyberbane-Guide-Titles-Do", "Click a title you've earned to wear it, or leave it on \"Automatic\".\nThe History screen shows how strong each style is.");
    this.Text("Cyberbane-Guide-Titles-Settings", "\"Title effects\" and \"Gangs adapt to how you fight\" turn those off.");
    this.Text("Cyberbane-Guide-Story", "Your story so far");
    this.Text("Cyberbane-Guide-Story-Text", "History is the street's ledger of what you did, where, and who it was done to.");
    this.Text("Cyberbane-Guide-Story-Do", "The button at the top left shows one kind of thing at a time.\nPress \"Tell my story\" and it's told the way somebody in a bar would tell it.\n\"Start over\" wipes everything Cyberbane knows about this playthrough. Your gigs, gear and the rest of your save stay.\nIf you change your mind, press \"Undo the last Start over\" and load a save from before it.");
    this.Text("Cyberbane-Guide-Story-Tips", "Each playthrough keeps its own record. If two of your characters got theirs mixed up, turn on \"This save is another character\" in one of them.");
    this.Text("Cyberbane-Guide-Settings", "Making it yours");
    this.Text("Cyberbane-Guide-Settings-Text", "Everything can be turned up, down or off in Mod Settings, under Cyberbane. The first page has what most people change.");
    this.Text("Cyberbane-Guide-Settings-How", "\"Preset\" sets the mood in one go. Subtle, Default and Dramatic go from quiet to loud, Blood feud puts Rivals first, Turf war the gangs, and Quiet life leaves hardly anybody after you.\nHow often they come has how eager gangs and Rivals are, and the break after each fight.\nYour crew has how hard your crew has it and what they may do.\nReputation and money has how fast your name grows and how much Cyberbane pays.\nMessages and HUD has what you see on screen and for how long.");
    this.Text("Cyberbane-Guide-Settings-Tips", "Point at a setting to read what it does.\n\"Factions\" switches off any gang you'd rather not deal with.");
    this.Text("Cyberbane-Guide-Trouble", "If something seems wrong");
    this.Text("Cyberbane-Guide-Trouble-Text", "Cyberbane usually tells you why something isn't happening, and these are the places to look.");
    this.Text("Cyberbane-Guide-Trouble-Do", "If nobody ever comes, the Standing screen says why. You may be at home, on a job or in a safe area, or the police are after you, or everybody is resting.\nIf nobody is at a pin, check its time. A message says what is holding them up.\nIf somebody won't talk, put your weapon away. The grey prompt says why.\nIf your crew won't come, point at the button and it says why.\nIf Mod Settings shows codes like Cyberbane-Settings-Enabled, update Codeware and RED4ext for your game version.");
    this.Text("Cyberbane-Guide-Trouble-Tips", "Early on it's slow on purpose.\nReport a bug on the mod's Nexus page, with your game version.");
  }
}
