// Cyberbane - Voices in a conversation
//
// The person V talks to answers with a line of their own voice, when their voice has one that means the answer
// (UI/Sounds.reds, CBVoiceLineFor). V says the picked option from V's own recordings, shipped for AudioXL, when AudioXL
// is installed and V speaks English; options without a recording, and every option without AudioXL, stay text only.

public func CBTalkVoiceUnder() -> Int32 = 1
public func CBTalkVoiceTheirs() -> Int32 = 2

// The answer being voiced, one conversation at a time (on the runtime).
public class CBTalkVoiceNow {
  public let who: EntityID;
  public let until: Float;     // sim seconds: a line of theirs before then is this answer's
  public let theirs: Bool;     // their words are the answer
  public let fallback: String; // Cyberbane's words, if theirs never come
  public let speaker: String;
  public let dueAt: Float;     // when to stop waiting for theirs
  public let heard: String;    // their words, as the subtitles saw them
  public let done: Bool;       // the answer's subtitle is up
}

public func CBTalkVoiceState() -> ref<CBTalkVoiceNow> {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) ? rt.GetTalkVoice() : null;
}

// Says it in their voice: `entry` the line of their voice the answer names, `mode` Theirs or Under, `ours` the answer's
// own words. The engine picks which of their recordings of that line plays. False when nothing is said: their voice has
// no such line, or the engine would refuse it; an answer in their words then goes up in Cyberbane's at once.
public func CBTalkVoiceSay(sys: ref<CyberbaneSystem>, game: GameInstance, npc: ref<ScriptedPuppet>, entry: CName, mode: Int32,
                           ours: String, speaker: String) -> Bool {
  let v = CBTalkVoiceState();
  if !IsDefined(v) || !CBVoicesOn() || !IsNameValid(entry) || mode <= 0 || !CBNpcSafe(sys, npc) || npc.IsDead()
     || !npc.IsAttached() || CBPlayerInScene(game) || CBStoryHoldNow(game) {
    return false;
  }
  let said = CBVoiceLineFor(npc, entry);
  if !IsNameValid(said) {
    return false;
  }
  let now = CBSoundNow(game);
  v.who = npc.GetEntityID();
  v.until = now + CBConfig.TalkVoiceWindow();
  v.theirs = mode == CBTalkVoiceTheirs();
  v.fallback = ours;
  v.speaker = speaker;
  v.dueAt = now + CBConfig.TalkVoiceWait();
  v.heard = "";
  v.done = !v.theirs;
  if !CBVoicePlay(game, npc, said) {
    v.done = true;
    return false;
  }
  return true;
}

// A new session (CyberbaneSystem.StartSession): nothing of a voice from before is taken as an answer here. Not when a
// conversation ends, which is often the very answer still waiting for its words.
public func CBTalkVoiceClear() -> Void {
  let v = CBTalkVoiceState();
  if IsDefined(v) {
    let none: EntityID;
    v.who = none;
    v.until = 0.0;
    v.theirs = false;
    v.fallback = "";
    v.heard = "";
    v.done = true;
  }
}

// On talk's tick: an answer waiting for their words gets them, or Cyberbane's own once it has waited long enough. Returns the
// words to put up and how long for, "" when there is nothing to put up now.
public func CBTalkVoiceTick(game: GameInstance) -> String {
  let v = CBTalkVoiceState();
  if !IsDefined(v) || v.done || !v.theirs {
    return "";
  }
  if StrLen(v.heard) > 0 {
    v.done = true;
    return v.heard;
  }
  if CBSoundNow(game) >= v.dueAt {
    v.done = true;
    return v.fallback;
  }
  return "";
}

// The subtitles' side (the wraps below): is this line one of the answer's, from the person V is talking to, while it is
// up?
public func CBTalkVoiceTakes(line: scnDialogLineData) -> Bool {
  let v = CBTalkVoiceState();
  // V's lines come through AudioXL, which puts up no subtitle of its own: nothing of V's is the game's to keep off.
  if !IsDefined(v) || !IsDefined(line.speaker) || line.speaker.IsPlayer() {
    return false;
  }
  if !EntityID.IsDefined(v.who) || NotEquals(line.speaker.GetEntityID(), v.who) {
    return false;
  }
  let game = line.speaker.GetGame();
  if CBSoundNow(game) > v.until {
    return false;
  }
  if v.theirs && !v.done && StrLen(v.heard) == 0 {
    let shown = scnDialogLineData.GetDisplayText(line);
    let words = StrLen(shown.translation) > 0 ? shown.preTranslatedText + shown.translation + shown.postTranslatedText : shown.text;
    // Markup the game draws itself (a Kiroshi gloss, a word in their own tongue) is no good written out: Cyberbane's words then.
    v.heard = StrLen(words) > 0 && !StrContains(words, "<") ? words : v.fallback;
  }
  return true;
}

// ---- V --------------------------------------------------------------------------------------------------------
//
// V says the option V picked when V has a recording of those words: V's own takes, from the story and from V's voiceset
// (vset_delamain), shipped as OGGs under red4ext/plugins/AudioXL/sounds/Cyberbane and played through AudioXL when it's
// installed. The game itself has no way to play one of V's voiceset takes on demand: V's voice answers only the game's
// own moments (player_vo_contexts), so PlayVoiceOver on V with any of these names says nothing. Options are matched by
// their words against the key they were built from, so translations match too. Anything else stays silent.

public class CBTalkVoiceV {
  public let file: String;   // one of V's recordings shipped for AudioXL, its name without the voice ("_f", "_m")
  public let secs: Float;    // how long it runs, in the longer of V's two voices
}

func CBTalkVoiceVFile(file: String, secs: Float) -> ref<CBTalkVoiceV> {
  let v = new CBTalkVoiceV();
  v.file = "cyberbane_v_" + file;
  v.secs = secs;
  return v;
}

// Does this option say the words of this key? The tag in brackets is not said, nor the slot in front of the words that
// takes a tag ("{0}" for [Body] or [Intimidate]).
func CBTalkVoiceIs(words: String, key: CName) -> Bool {
  let said = CBT(key);
  if StrBeginsWith(said, "{0}") {
    said = StrMid(said, 3);
  }
  return Equals(words, CBTalkWords(said));
}

// What V says for this option, null when V says nothing. Lengths are the recordings' own, the longer of the two voices.
public func CBTalkVoiceForV(line: ref<CBTalkLine>) -> ref<CBTalkVoiceV> {
  if !IsDefined(line) {
    return null;
  }
  let w = CBTalkWords(line.text);
  // V's voiceset takes.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetHeyThere") { return CBTalkVoiceVFile("greet_whatsup", 1.4); }               // Hey, what's up?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetHeyChoom") { return CBTalkVoiceVFile("greet_hello", 1.1); }                 // Hello.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-DismissCatchYouLater") { return CBTalkVoiceVFile("dismiss_nicetalk", 1.7); }     // Nice talkin' to ya.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-DismissGetLost") { return CBTalkVoiceVFile("dismiss_getlost", 1.6); }            // Get lost.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-DismissOutOfMyWay") { return CBTalkVoiceVFile("dismiss_outtaway", 1.5); }        // Outta the way.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-DismissNotNow") { return CBTalkVoiceVFile("dismiss_elsewhere", 1.8); }           // Got somewhere else to be.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-LeaveTakeItEasy") { return CBTalkVoiceVFile("leave_takecare", 1.3); }            // Take care.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AntagonizeWhatAreYouLookingAt") { return CBTalkVoiceVFile("insult_fuckyou", 1.7); }   // Eh, fuck you.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AntagonizeGotAProblem") { return CBTalkVoiceVFile("insult_gonked", 1.7); }       // Fuckin' gonked?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AntagonizeYourCrewSAJoke") { return CBTalkVoiceVFile("insult_kissass", 1.9); }   // Kiss my ass.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AntagonizeYourBossKnowYouRe") { return CBTalkVoiceVFile("insult_fuckoff", 2.0); }   // Fuck off.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-WalkAwayNow") { return CBTalkVoiceVFile("threat_rough", 2.6); }                  // Wanna play rough? Gonna get rough.
  if CBTalkVoiceIs(w, n"Cyberbane-RivalLife-SpareWalkAwayNextTimeI") { return CBTalkVoiceVFile("spare_workedout", 3.3); }     // Worked out this time...
  if CBTalkVoiceIs(w, n"Cyberbane-RivalMoments-StareThemDownLookAtMe") { return CBTalkVoiceVFile("threat_regret", 1.9); }     // Gonna regret this.
  if CBTalkVoiceIs(w, n"Cyberbane-RivalMoments-DrawLetSGo") || CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-WantToEndUpLikeThe") {
    return CBTalkVoiceVFile("threat_lastwords", 2.2);                                                                          // Any last words?
  }
  if CBTalkVoiceIs(w, n"Cyberbane-RivalMoments-WalkAwayNotToday") { return CBTalkVoiceVFile("leave_gottago", 1.5); }          // Gotta get goin'.
  if CBTalkVoiceIs(w, n"Cyberbane-Allies-DrawTalkSOver") { return CBTalkVoiceVFile("threat_destroy", 2.7); }                  // I'ma fucking destroy you.
  if CBTalkVoiceIs(w, n"Cyberbane-Allies-QuitTheGangIMOut") { return CBTalkVoiceVFile("quit_imout", 1.6); }                   // Right, I'm out.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-AskHowAreYouHoldingUp") { return CBTalkVoiceVFile("crew_hanging", 1.7); }          // Hangin' in there?
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-AskWhatNext") { return CBTalkVoiceVFile("crew_whatnow", 2.5); }                    // So what now?
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-DismissBackToIt") { return CBTalkVoiceVFile("crew_later", 1.7); }                  // We'll talk later.
  // V's lines from the story.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetGoodToSeeYouHow") { return CBTalkVoiceVFile("greet_how", 1.4); }             // How's it goin'?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetEasyIMJustSaying") { return CBTalkVoiceVFile("greet_calm", 2.6); }           // Hey, hey... Calm down...
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-CoolEasyNobodyNeedsToBleed") { return CBTalkVoiceVFile("cool_talk", 2.8); }       // Calm down. Let's just talk.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-ParleyEasyIMNotHere") { return CBTalkVoiceVFile("parley_talk", 3.5); }            // Calm the fuck down! I just wanna talk!
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetRelaxNotHereForTrouble") { return CBTalkVoiceVFile("greet_notrouble", 2.1); }   // Look, I don't want any trouble.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AskGotAMinute") { return CBTalkVoiceVFile("ask_talk", 1.6); }                     // Can we talk?
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-AskWhatSTheWordOn") { return CBTalkVoiceVFile("ask_streets", 2.3); }              // How're things in the streets?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AskNeedAnythingDone") { return CBTalkVoiceVFile("ask_hand", 1.3); }               // Need a hand?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-DealLetSTalkBusiness") { return CBTalkVoiceVFile("deal_offer", 2.8); }            // All right, what're you offerin'?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-LeaveNotWorthIt") { return CBTalkVoiceVFile("leave_whatever", 2.1); }             // Whatever. I'm out.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-LeaveForgetIt") { return CBTalkVoiceVFile("leave_nevermind", 3.0); }              // You know what? Never mind...
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-BackSomethingElse") { return CBTalkVoiceVFile("back_else", 2.3); }                // Let's talk about something else.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-ForgetItNeverMind") { return CBTalkVoiceVFile("forget_nevermind", 1.4); }         // Never mind.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-HaggleThatSTooMuch") { return CBTalkVoiceVFile("haggle", 3.0); }                  // No. Askin' too much.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetPay-PayEbKeepAnEyeOut") { return CBTalkVoiceVFile("pay_lookout", 2.2); }               // Just keep a lookout.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-OrYouCouldJustTellMe") { return CBTalkVoiceVFile("lean_talk", 1.7); }             // Start talkin'.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-PayEb") { return CBTalkVoiceVFile("pay_here", 1.3); }                             // Here you go.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-PayWhatDoesItCostTo") { return CBTalkVoiceVFile("toll_howmuch", 1.5); }           // How much?
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-StreetKidCameUpOnThese") { return CBTalkVoiceVFile("life_streetkid", 3.7); }      // Grew up in Heywood...
  if CBTalkVoiceIs(w, n"Cyberbane-War-SideWithThemYourWarIs") { return CBTalkVoiceVFile("side_in", 1.8); }                     // All right, I'm in.
  if CBTalkVoiceIs(w, n"Cyberbane-Allies-JoinTellThemYesIM") { return CBTalkVoiceVFile("join_in", 1.7); }                      // Hell yeah, I'm in!
  if CBTalkVoiceIs(w, n"Cyberbane-StreetEvents-SideIMWithYou") { return CBTalkVoiceVFile("stand_with", 2.2); }                 // All right, I'm with you.
  if CBTalkVoiceIs(w, n"Cyberbane-Allies-ThreatenWalkAwayWhileYouStill") || CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-ThisDoesnTHaveToGet") {
    return CBTalkVoiceVFile("walk_away", 4.2);                                                                                 // Walk away. Do it while you still can.
  }
  if CBTalkVoiceIs(w, n"Cyberbane-Crew-RecruitYouOweMeWorkFor") { return CBTalkVoiceVFile("owe_me", 2.0); }                    // Think you still owe me one.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-AskHeardAnything") { return CBTalkVoiceVFile("crew_news", 1.9); }                   // What's new in the neighborhood?
  if CBTalkVoiceIs(w, n"Cyberbane-RivalLife-ExileLeaveNightCityTonightDon") || CBTalkVoiceIs(w, n"Cyberbane-RivalMoments-ExileGetOutOfNightCity") {
    return CBTalkVoiceVFile("exile_go", 3.0);                                                                                  // Go on, get outta here.
  }
  if CBTalkVoiceIs(w, n"Cyberbane-RivalLife-NotYetStayDownIHaven") { return CBTalkVoiceVFile("stay_put", 2.2); }               // Just stay put an' quiet.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetEvents-RespectsIMSorryForYour") { return CBTalkVoiceVFile("sorry", 1.8); }             // I'm so sorry.
  if CBTalkVoiceIs(w, n"Cyberbane-War-DealWhatWouldItTakeTo") { return CBTalkVoiceVFile("war_settle", 3.6); }                 // Look, we can settle this...
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-NomadOutInTheBadlandsWe") { return CBTalkVoiceVFile("life_nomad", 3.0); }         // I'm V. Rode with the Bakkers.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-CorpoIKnowHowYourBosses") { return CBTalkVoiceVFile("life_corpo", 4.2); }         // I used to work for Arasaka counterintel...
  // With V's own crew (Reactions/CrewHeart.reds).
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SaySit") { return CBTalkVoiceVFile("heart_talk", 2.5); }                  // Just... wanna talk for a little.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SayDrink") { return CBTalkVoiceVFile("heart_drink", 1.5); }               // I'll have a drink.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SayThanks") { return CBTalkVoiceVFile("heart_thanks", 1.6); }             // Thanks for everything.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SayPush") { return CBTalkVoiceVFile("mean_pull", 2.4); }                  // Shut up and pull yourself together.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SayBelittle") { return CBTalkVoiceVFile("mean_talk", 1.7); }              // You talk too much.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHeart-SayWarn") { return CBTalkVoiceVFile("mean_repeat", 2.4); }                // Don't make me repeat myself.
  // Netrunning, a Rival's debts, the crew's asks and somebody standing over V (3.0.4).
  if CBTalkVoiceIs(w, n"Cyberbane-Netrunning-SayBreach") { return CBTalkVoiceVFile("netrun_breach", 1.6); }          // Let's see what you got.
  if CBTalkVoiceIs(w, n"Cyberbane-RivalLife-CollectYouOweMeYourLife") { return CBTalkVoiceVFile("collect_owe", 3.4); }  // You owe me. Big time.
  if CBTalkVoiceIs(w, n"Cyberbane-RivalMoments-CallItEvenILetYou") { return CBTalkVoiceVFile("even_this", 2.5); }    // But with this, we're even.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-AskYes") { return CBTalkVoiceVFile("crew_gotit", 1.3); }                 // You got it.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewHome-AskNo") { return CBTalkVoiceVFile("crew_notnow", 2.2); }                 // Not now...
  if CBTalkVoiceIs(w, n"Cyberbane-Mercy-PayLine") { return CBTalkVoiceVFile("mercy_pay", 2.1); }                    // Fine. Here you go.
  if CBTalkVoiceIs(w, n"Cyberbane-Mercy-CarLine") { return CBTalkVoiceVFile("mercy_car", 2.6); }                    // Fine, be my guest.
  if CBTalkVoiceIs(w, n"Cyberbane-Mercy-LeaveLine") { return CBTalkVoiceVFile("mercy_leave", 2.0); }                // Stay outta your hair, then.
  if CBTalkVoiceIs(w, n"Cyberbane-Mercy-RefuseLine") { return CBTalkVoiceVFile("mercy_refuse", 1.5); }              // No way.
  // Paying, dealing and asking around (3.0.6).
  if CBTalkVoiceIs(w, n"Cyberbane-StreetPay-PayEbYouDidnTSee")
     || CBTalkVoiceIs(w, n"Cyberbane-Hunted-PayEbTellThemYouDidn")
     || CBTalkVoiceIs(w, n"Cyberbane-Allies-PayEbAndYouTellThem")
     || CBTalkVoiceIs(w, n"Cyberbane-StreetStories-PayEbYouNeverSawMe")
     || CBTalkVoiceIs(w, n"Cyberbane-Crew-StreetRecruit") {
    return CBTalkVoiceVFile("pay_worth", 2.1);   // I'll make it worth your while.
  }
  if CBTalkVoiceIs(w, n"Cyberbane-War-PayEbProtection")
     || CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-PayEbForSafePassage")
     || CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-PayEbMakeTheCall") {
    return CBTalkVoiceVFile("pay_here", 1.3);   // Here you go.
  }
  if CBTalkVoiceIs(w, n"Cyberbane-StreetPay-NobodyHearsAboutThisUnderstand") { return CBTalkVoiceVFile("hush_word", 2.8); }   // Eh-eh-eh! Not a word.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-PayCallOffTheCrewYou") { return CBTalkVoiceVFile("price_whats", 1.6); }   // What's your price?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AmbushTipWhereSLyingLow") { return CBTalkVoiceVFile("tip_info", 2.9); }   // I need this info. Name your price.
  if CBTalkVoiceIs(w, n"Cyberbane-CrewJobs-SellBack")
     || CBTalkVoiceIs(w, n"Cyberbane-CrewJobs-SellTo") {
    return CBTalkVoiceVFile("sell_interest", 3.1);   // Got somethin'... might interest you.
  }
  if CBTalkVoiceIs(w, n"Cyberbane-War-LieArePlanningAHitOn") { return CBTalkVoiceVFile("lie_concrete", 2.4); }   // Got something concrete you'll wanna hear.
  if CBTalkVoiceIs(w, n"Cyberbane-RivalLife-SetOnIsTheOneYou") { return CBTalkVoiceVFile("seton_find", 3.0); }   // Think I might know where to find what you're looking for.
  if CBTalkVoiceIs(w, n"Cyberbane-Allies-WatchMyBackSomeOfYours") { return CBTalkVoiceVFile("need_help", 1.4); }   // Need your help.
  if CBTalkVoiceIs(w, n"Cyberbane-TalkTopics-AskAnyoneLookingForMe") { return CBTalkVoiceVFile("ask_worried", 3.9); }   // OK. Should I be worried?
  if CBTalkVoiceIs(w, n"Cyberbane-TalkMore-AskWhatAmIWorth") { return CBTalkVoiceVFile("ask_howbad", 2.7); }   // So how bad we talkin'?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetStories-AskYouSawWhere") { return CBTalkVoiceVFile("ask_where", 1.4); }   // Where'd it happen?
  if CBTalkVoiceIs(w, n"Cyberbane-Stronghold-AskHowIsThePlace") { return CBTalkVoiceVFile("home_how", 1.7); }   // How's it goin' over here?
  // With a cop.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-GreetEveningOfficer") { return CBTalkVoiceVFile("greet_officer", 1.2); }   // Hey there.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AskQuickQuestionOfficer") { return CBTalkVoiceVFile("ask_officer", 4.3); }   // Wanted to ask you something. It'll only take a sec.
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-AntagonizeShouldnTYouBeEating") { return CBTalkVoiceVFile("insult_pic", 4.3); }   // Takin' my pic, Officer? I get a print if it's cute?
  if CBTalkVoiceIs(w, n"Cyberbane-StreetTalk-IntimidateBackOffBadge") { return CBTalkVoiceVFile("back_off", 2.5); }   // Back off me, OK?
  // Not a word, under Cyberbane's words: V's laugh at a Rival on the ground.
  if line.act == CBTalkActHumiliate() { return CBTalkVoiceVFile("laugh_heh", 1.2); }
  return null;
}

// Which of V's two voices this V speaks in: the voice picked at character creation, which need not be the body's. The
// body's when the game will not say.
func CBVSpeaksMale(game: GameInstance, player: ref<PlayerPuppet>) -> Bool {
  let cc = GameInstance.GetCharacterCustomizationSystem(game);
  let state = IsDefined(cc) ? cc.GetState() : null;
  if IsDefined(state) {
    return state.IsBrainGenderMale();
  }
  return Equals(player.GetResolvedGenderName(), n"Male");
}

// V says it, as the line goes up (Reactions/StreetTalk.reds, Say). Only V in V's own world: not Johnny, not a
// braindance.
public func CBTalkVoiceSayV(sys: ref<CyberbaneSystem>, game: GameInstance, line: ref<CBTalkLine>) -> Float {
  let said = CBTalkVoiceForV(line);
  let player = GetPlayer(game);
  if !IsDefined(said) || StrLen(said.file) == 0 || !CBVoicesOn() || !IsDefined(player) || !CBPlayerIsVHere(player)
     || CBPlayerInScene(game) || CBStoryHoldNow(game) {
    return 0.0;
  }
  let name = StringToName(said.file + (CBVSpeaksMale(game, player) ? "_m" : "_f"));
  let audio = GameInstance.GetAudioSystem(game);
  // The recordings are English: a V who speaks another language says these options in silence (Compat/NativeLanguage.reds).
  if !IsDefined(audio) || !CBVSpeaksEnglish(game) || !CBAudioXLHas(name) {
    return 0.0;
  }
  CBTrace("voice: one of V's own recordings, through AudioXL, for the option V chose");
  audio.Play(name, player.GetEntityID());
  return said.secs;
}

// ---- AudioXL --------------------------------------------------------------------------------------------------
//
// Looked for once a launch through Codeware reflection, so nothing here names anything of AudioXL's and Cyberbane
// compiles and runs the same without it.

public class CBAudioXLProbe {
  public let state: Int32;   // 0 not looked yet, 1 AudioXL answers, 2 not installed, or not an AudioXL this knows
  public let has: ref<ReflectionStaticFunc>;

  public func Resolve() -> Bool {
    if this.state != 0 {
      return this.state == 1;
    }
    this.state = 2;
    let cls = Reflection.GetClass(n"AudioXL.AudioXLNative");
    if !IsDefined(cls) {
      cls = Reflection.GetClass(n"AudioXLNative");   // the same class, should a build register it without its module
    }
    let fn = IsDefined(cls) ? cls.GetStaticFunction(n"Has") : null;
    if IsDefined(fn) && CBReflectReturns(fn, n"Bool") {
      let params = fn.GetParameters();
      if ArraySize(params) == 1 && IsDefined(params[0]) {
        let type = params[0].GetType();
        if IsDefined(type) && Equals(type.GetName(), n"CName") {
          this.has = fn;
          this.state = 1;
        }
      }
    }
    if this.state != 1 {
      CBLog.Info(n"Talk", IsDefined(cls)
        ? "AudioXL is installed but does not answer as the AudioXL Cyberbane knows: V's options stay silent."
        : "AudioXL is not installed: V says every option in silence (the people V talks to still answer in their own voices).");
      return false;
    }
    let loaded = this.Ask(n"cyberbane_v_ask_talk_f") && this.Ask(n"cyberbane_v_ask_talk_m");
    CBLog.Info(n"Talk", loaded
      ? "AudioXL found, with Cyberbane's sounds loaded: V says the options V has a recording for in V's own voice."
      : "AudioXL found, but Cyberbane's sounds are not loaded (red4ext/plugins/AudioXL/sounds/Cyberbane missing?): those options stay silent.");
    return true;
  }

  public func Ask(name: CName) -> Bool {
    if !IsDefined(this.has) {
      return false;
    }
    let args: array<Variant>;
    ArrayPush(args, ToVariant(name));
    return FromVariant<Bool>(this.has.Call(args));
  }
}

// Is this sound of Cyberbane's loaded by AudioXL, so playing it plays something?
public func CBAudioXLHas(name: CName) -> Bool {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) {
    return false;
  }
  let probe = rt.GetAudioXLProbe();
  return probe.Resolve() && probe.Ask(name);
}

@wrapMethod(ChattersGameController)
protected func ShouldDisplayLine(const lineData: script_ref<scnDialogLineData>) -> Bool {
  if CBTalkVoiceTakes(Deref(lineData)) {
    return false;
  }
  return wrappedMethod(lineData);
}

@wrapMethod(SubtitlesGameController)
protected func ShouldDisplayLine(const lineData: script_ref<scnDialogLineData>) -> Bool {
  if CBTalkVoiceTakes(Deref(lineData)) {
    return false;
  }
  return wrappedMethod(lineData);
}
