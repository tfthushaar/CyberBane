// Cyberbane - Whispers (spec §9.10)
//
// Overheard lines, shown when a recognized NPC is near and V is notable enough to be worth
// talking about.

// Who is talking. The game's subtitles put this name in front of the line, so it says what the speaker is to anybody
// looking: one of a gang by that gang's own word for its people, a cop, or somebody off the street.
public func CBWhisperSpeaker(faction: CName) -> String {
  if Equals(faction, n"") || !CBFactionOn(faction) {
    return CBPick3(CBT(n"Cyberbane-Whispers-PasserBy"), CBT(n"Cyberbane-Whispers-Local"), CBT(n"Cyberbane-Whispers-SomeoneNearby"));
  }
  let member = CBFactionMemberWord(faction);
  return StrLen(member) > 0 ? member : CBPick3(CBT(n"Cyberbane-Whispers-Ganger"), CBT(n"Cyberbane-Whispers-Lookout"), CBT(n"Cyberbane-Whispers-CrewMember"));
}

// One of theirs, the way the street would say it.
public func CBFactionMemberWord(faction: CName) -> String {
  if Equals(faction, n"NCPD") { return CBPick2(CBT(n"Cyberbane-Whispers-NCPDOfficer"), CBT(n"Cyberbane-Whispers-PatrolCop")); }
  if Equals(faction, n"MaxTac") { return CBT(n"Cyberbane-TitleNaming-MaxTac"); }
  if Equals(faction, n"Maelstrom") { return CBT(n"Cyberbane-Whispers-Maelstromer"); }
  if Equals(faction, n"TygerClaws") { return CBT(n"Cyberbane-Whispers-TygerClaw"); }
  if Equals(faction, n"Valentinos") { return CBT(n"Cyberbane-Whispers-Valentino"); }
  if Equals(faction, n"SixthStreet") { return CBT(n"Cyberbane-TitleNaming-6thStreet"); }
  if Equals(faction, n"Animals") { return CBT(n"Cyberbane-Whispers-Animal"); }
  if Equals(faction, n"VoodooBoys") { return CBT(n"Cyberbane-Whispers-VoodooBoy"); }
  if Equals(faction, n"Scavengers") { return CBT(n"Cyberbane-Whispers-Scav"); }
  if Equals(faction, n"Mox") { return CBT(n"Cyberbane-TitleNaming-Mox"); }
  if Equals(faction, n"Barghest") { return CBT(n"Cyberbane-TitleNaming-Barghest"); }
  if Equals(faction, n"Scrappers") { return CBT(n"Cyberbane-Whispers-Scrapper"); }
  if Equals(faction, n"Aldecaldos") { return CBT(n"Cyberbane-Whispers-Aldecaldo"); }
  if Equals(faction, n"Wraiths") { return CBT(n"Cyberbane-Whispers-Wraith"); }
  if Equals(faction, n"Arasaka") { return CBT(n"Cyberbane-Whispers-ArasakaSecurity"); }
  if Equals(faction, n"Militech") { return CBT(n"Cyberbane-TitleNaming-Militech"); }
  if Equals(faction, n"KangTao") { return CBT(n"Cyberbane-TitleNaming-KangTao"); }
  return "";
}

// Who is talking, for lines only some people would say: somebody off the street, one of a gang, the law (who do not
// tell each other to call the law), corporate security (who keep no corners).
public func CBSpeakStreet() -> Int32 = 0
public func CBSpeakGang() -> Int32 = 1
public func CBSpeakLaw() -> Int32 = 2
public func CBSpeakCorp() -> Int32 = 3

public func CBSpeakerKind(faction: CName) -> Int32 {
  if Equals(faction, n"") || !CBFactionOn(faction) {
    return CBSpeakStreet();
  }
  if Equals(faction, n"NCPD") || Equals(faction, n"MaxTac") {
    return CBSpeakLaw();
  }
  return CBIsCorpFaction(faction) ? CBSpeakCorp() : CBSpeakGang();
}

// The strongest story that has actually travelled to where V is standing.
public func CBWhisperRumor(sys: ref<CyberbaneSystem>, game: GameInstance) -> ref<CBRumor> {
  if !IsDefined(sys) {
    return null;
  }
  let here = CBDistrictIndex(CBEventDistrict(sys, game));
  if here < 0 {
    return null;
  }
  // Bound to a local first: GetRumors returns the array by value, and indexing the temporary
  // hands back a handle into a copy.
  let all = sys.GetRumors();
  let best: ref<CBRumor>;
  let bestMag = 0.0;
  let i = 0;
  while i < ArraySize(all) {
    let r = all[i];
    if IsDefined(r) && CBMaskHas(r.reachedMask, here) && r.magnitude > bestMag {
      best = r;
      bestMag = r.magnitude;
    }
    i += 1;
  }
  return best;
}

// What the street is saying about that story.
func CBRumorPhrase(sys: ref<CyberbaneSystem>, r: ref<CBRumor>) -> String {
  let where = CBDistrictLabel(r.origin);
  if StrLen(where) == 0 {
    where = CBT(n"Cyberbane-Grapevine-AcrossTown");
  } else {
    where = CBTf(n"Cyberbane-Whispers-In", [where]);
  }
  let gang = CBFactionLabel(r.faction);
  if Equals(r.kind, n"Massacre") {
    return CBLineOf([
      CBTf(n"Cyberbane-Whispers-HeardTheyFoundARoomFull", [where]),
      CBTf(n"Cyberbane-Whispers-WholeCrewWentQuietNobodyS", [where]),
      CBTf(n"Cyberbane-Whispers-WordIsSomebodyClearedABuilding", [where]),
      CBTf(n"Cyberbane-Whispers-TraumaTeamWouldnTEvenGo", [where]),
      CBTf(n"Cyberbane-Whispers-ScrollersAreSayingLookedLikeA", [where])]);
  }
  if Equals(r.kind, n"BossKill") {
    if StrLen(gang) > 0 {
      return CBPick3(
        CBTf(n"Cyberbane-Whispers-TheyPutABossOfIn", [gang, where]),
        CBTf(n"Cyberbane-Whispers-LostSomeoneWhoMattered", [CBCapFirst(gang), where]),
        CBTf(n"Cyberbane-Whispers-HeardAreShortABoss", [gang, where]));
    }
    return CBTf(n"Cyberbane-Whispers-SomebodyTookABossOffThe", [where]);
  }
  if Equals(r.kind, n"Deed") {
    return CBLineOf([
      CBTf(n"Cyberbane-Whispers-SomethingWentDownStreetSStill", [where]),
      CBTf(n"Cyberbane-Whispers-YouHearAboutThatJob", [where]),
      CBTf(n"Cyberbane-Whispers-EveryoneSTalkingAboutWhatHappened", [where]),
      CBTf(n"Cyberbane-Whispers-FixersAreCallingItTheJob", [where])]);
  }
  if StrLen(gang) > 0 {
    return CBLineOf([
      CBTf(n"Cyberbane-Whispers-AreCountingBodies", [CBCapFirst(gang), where]),
      CBTf(n"Cyberbane-Whispers-AnotherOneOfDown", [gang, where]),
      CBTf(n"Cyberbane-Whispers-NotAGoodWeekToBe", [gang]),
      CBTf(n"Cyberbane-Whispers-ArePullingTheirPeopleOffThe", [CBCapFirst(gang), where])]);
  }
  return CBTf(n"Cyberbane-Whispers-WordIsSomebodySBeenBusy", [where]);
}

// ---- What gets said -------------------------------------------------------------------------
//
// It said one of three moods, a title and now and then a rumour, and that was all it knew.

// Is this gang breaking: below the line where the street calls them broken (Model/Territory.reds)? Their people stop
// acting on a vendetta and start being afraid of the one who broke them.
public func CBGangBroken(sys: ref<CyberbaneSystem>, faction: CName) -> Bool {
  if !IsDefined(sys) || Equals(faction, n"") || !CBTurfWarsOn() || !CBFactionFieldsSquads(faction) {
    return false;
  }
  return CBGangStrength(sys, faction) < CBConfig.GangBrokenStrength();
}

// The line itself.
public func CBWhisperLine(sys: ref<CyberbaneSystem>, game: GameInstance,
                          faction: CName, mood: CName, topic: CName) -> String {
  let st = CBReadStreet(sys, game, faction);
  let gang = StrLen(st.factionLabel) > 0 ? st.factionLabel : CBT(n"Cyberbane-Whispers-ThatCrew");

  // The warning is said alone (spec §9.10 topic weighting); a lost boss and MaxTac weigh heaviest in the draw below, so
  // they are what a gang or the law says most, not all it ever says again.
  if Equals(topic, n"warning") {
    // In their own voice, most of the time (Narrative/GangVoice.reds). Their own words for a stranger
    // (Narrative/GangVoice.reds): a gang V has bled does not call V "civilian".
    let own = CBGangWarnLine(st.faction);
    if StrLen(own) > 0 && st.kills < CBConfig.WarnKnowsYouKills() && RandF() < CBConfig.GangVoiceShare() {
      return own;
    }
    if st.kills >= CBConfig.WarnKnowsYouKills() {
      return CBPick3(
        CBT(n"Cyberbane-Whispers-YouVePutEnoughOfUs"),
        CBTf(n"Cyberbane-Whispers-RememberEveryOneTurnAround", [CBCapFirst(gang)]),
        CBT(n"Cyberbane-Whispers-LastWarningAfterThisItS"));
    }
    return CBPick4(
      CBT(n"Cyberbane-Whispers-YouVeGotALotOf"),
      CBT(n"Cyberbane-Whispers-WrongStreetChoomTurnAround"),
      CBTf(n"Cyberbane-Whispers-WantYouGoneThisIsThe", [CBCapFirst(gang)]),
      CBT(n"Cyberbane-Whispers-YouReStandingOnOurBlock"));
  }

  let bag = new CBLineBag();
  if Equals(topic, n"bossloss") {
    if StrLen(st.leader) > 0 {
      bag.Add(n"bossloss", 4.0, CBPick4(
        CBTf(n"Cyberbane-Whispers-YouPutDownOneOfOur", [st.leader]),
        CBTf(n"Cyberbane-Whispers-WeKnowWhatYouDidTo", [st.leader]),
        CBTf(n"Cyberbane-Whispers-ThatWasABossOfYou", [gang]),
        CBT(n"Cyberbane-Whispers-EveryOneOfUsKnowsYour")));
    } else {
      bag.Add(n"bossloss", 4.0, CBPick4(
        CBT(n"Cyberbane-Whispers-YouPutDownOneOfOur-2"),
        CBT(n"Cyberbane-Whispers-WeKnowWhatYouDidTo-2"),
        CBTf(n"Cyberbane-Whispers-ThatWasABossOfYou", [gang]),
        CBT(n"Cyberbane-Whispers-EveryOneOfUsKnowsYour")));
    }
  }
  if Equals(topic, n"maxtac") {
    bag.Add(n"maxtac", 4.0, CBPick4(
      CBT(n"Cyberbane-Whispers-ThatSTheMercWhoWent"),
      CBT(n"Cyberbane-Whispers-MaxTacCameForThatOneMaxTac"),
      CBT(n"Cyberbane-Whispers-IVeSeenTheFootageThey"),
      CBT(n"Cyberbane-Whispers-YouDonTSurviveMaxTacThat")));
  }
  // A gang V has broken is afraid, whatever its vendetta says.
  if Equals(mood, n"broken") {
    CBWhisperBroken(bag, st, gang);
    mood = n"fear";
  }
  // V's own streets (Economy/War.reds, [37]).
  if CBOwnDistrict(game, st.district) && !st.masked {
    bag.Add(n"own", 3.0, CBLineOf([CBT(n"Cyberbane-Whispers-TheseAreTheirStreetsNowNobody"), CBT(n"Cyberbane-Whispers-GangsPayToWalkThroughHere"),
                                    CBT(n"Cyberbane-Whispers-ThatSWhoRunsThisPlace")]));
  }
  // Streets V's crew holds, and a crew big enough to be talked about anywhere (Model/CrewTurf.reds). A mask hides V,
  // not whose corners these are.
  if CBIsCrewTurf(st.turfHolder) {
    let crewName = CBCapFirst(CBCrewTurfLabel());
    bag.Add(n"crewturf", 3.0, CBLineOf([CBTf(n"Cyberbane-Whispers-CrewRunsTheseCorners", [crewName]),
                                        CBT(n"Cyberbane-Whispers-PayTheirPeopleOnTime"), CBT(n"Cyberbane-Whispers-WhoseStreetsNowTheirs")]));
  } else {
    if !st.masked && CBCrewWeight(game) >= 50.0 {
      bag.Add(n"crew", 1.5, CBLineOf([CBT(n"Cyberbane-Whispers-NeverAloneThatOne"), CBT(n"Cyberbane-Whispers-TouchThemAndTheirCrew"),
                                      CBT(n"Cyberbane-Whispers-HeardTheyRunACrew")]));
    }
  }
  // A street that thinks well of V says so (Model/Esteem.reds): the people who live on it, not the gangs V cleared off it.
  if !st.masked && st.voice == CBSpeakStreet() && CBEsteemHere(sys, game) >= CBConfig.EsteemGreet() {
    bag.Add(n"esteem", 3.0, CBLineOf([CBT(n"Cyberbane-Esteem-Whisper1"), CBT(n"Cyberbane-Esteem-Whisper2"), CBT(n"Cyberbane-Esteem-Whisper3"),
                                      CBT(n"Cyberbane-Esteem-Whisper4"), CBT(n"Cyberbane-Esteem-Whisper5"), CBT(n"Cyberbane-Esteem-Whisper6")]));
  }
  // V's crew walking with V, by name: passers-by and gangers notice who V brought.
  let crewWith = CBCrewWalkingWith(sys, game);
  if !st.masked && StrLen(crewWith) > 0 {
    bag.Add(n"crewnames", 2.5, CBLineOf([CBTf(n"Cyberbane-Whispers-CrewWith1", [crewWith]), CBTf(n"Cyberbane-Whispers-CrewWith2", [crewWith]),
                                         CBTf(n"Cyberbane-Whispers-CrewWith3", [crewWith])]));
  }
  // V's title, more often than the generic lines that used to carry it.
  let titleWord = CBWhisperTitle(sys);
  if !st.masked && StrLen(titleWord) > 0 {
    bag.Add(n"titled", 1.5, CBLineOf([CBTf(n"Cyberbane-Whispers-Titled1", [titleWord]), CBTf(n"Cyberbane-Whispers-Titled2", [titleWord])]));
  }
  // What V's title means on the street, in the street's own words (CBTitleLore).
  let lore = CBTitleLore(sys);
  if !st.masked && StrLen(lore) > 0 {
    bag.Add(n"titlelore", 2.5, lore);
  }
  // Something coming near here (Spawn/StreetEvents.reds, [32]).
  let coming = CBEventWhisper(game);
  if StrLen(coming) > 0 {
    bag.Add(n"coming", 2.5, coming);
  }
  // A story that actually reached here.
  let r = CBWhisperRumor(sys, game);
  if IsDefined(r) {
    bag.Add(n"rumor", 3.0 * CBConfig.WhisperRumorChance() / 0.6, CBRumorPhrase(sys, r));
  }
  if st.masked && st.givenAway == 0 {
    // Behind a mask V is nobody: there is no V to talk about, only somebody nobody can place.
    mood = n"fear";
    CBWhisperMasked(bag, st);
    CBWhisperMoment(bag, st, mood);
  } else {
    CBWhisperGivenAway(bag, st);
    CBWhisperComing(bag, st);
    CBWhisperNow(bag, st, mood);
    CBWhisperMoment(bag, st, mood);
    CBWhisperRemembered(bag, st, mood, gang);
    CBWhisperIdentity(bag, st, mood);
    CBWhisperConduct(bag, st, mood);
    CBWhisperChrome(bag, st, mood);
    CBWhisperPlace(bag, st, mood);
    CBWhisperGang(bag, st, mood, gang);
  }
  CBWhisperGeneric(bag, st, mood);

  let rt = CyberbaneRuntime.Get();
  let last = IsDefined(rt) ? rt.GetLastWhisperTopic() : n"";
  let pick = bag.Pick(last);
  if pick < 0 {
    return "";
  }
  if IsDefined(rt) {
    rt.SetLastWhisperTopic(bag.topics[pick]);
  }
  return bag.lines[pick];
}

// What V is doing right now beats what V is known for.
func CBWhisperNow(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if st.recentKills >= 3 || st.aura >= 25.0 {
    if Equals(mood, n"respect") {
      bag.Add(n"now", 3.0, CBPick3(
        st.night ? CBT(n"Cyberbane-Whispers-BusyNightForThatOneBetter") : CBT(n"Cyberbane-Whispers-BusyDayForThatOne"),
        CBT(n"Cyberbane-Whispers-StillGotTheFightOnThem"),
        CBT(n"Cyberbane-Whispers-WhateverJustHappenedIMGlad")));
    } else {
      bag.Add(n"now", 3.0, CBPick4(
        CBT(n"Cyberbane-Whispers-BloodSStillFreshOnThat"),
        CBT(n"Cyberbane-Whispers-TheyJustDidSomethingYouCan"),
        CBT(n"Cyberbane-Whispers-WalkDonTRunJustWalk"),
        CBT(n"Cyberbane-Whispers-SomebodySNotGoingHomeTonight")));
    }
  }
  // The street's talk about the police, not the police's own.
  if st.heat >= 2 && st.voice != CBSpeakLaw() {
    bag.Add(n"heat", 1.5, CBPick3(
      CBT(n"Cyberbane-Whispers-NCPDSAllOverTheNet"),
      CBT(n"Cyberbane-Whispers-CopsWantThatFaceIM"),
      CBT(n"Cyberbane-Whispers-EveryPatrolInTheDistrictS")));
  }
  if st.layingLow && st.renown >= 30.0 {
    bag.Add(n"quiet", 1.5, CBPick3(
      CBT(n"Cyberbane-Whispers-HavenTHeardThatOneS"),
      CBT(n"Cyberbane-Whispers-ThoughtTheyDSkippedTownGuess"),
      CBT(n"Cyberbane-Whispers-QuietLatelyThatSWhenYou")));
  }
}

// Who V is: the name the street gave them, the way they work, how famous they are.
func CBWhisperIdentity(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if StrLen(st.title) > 0 {
    if Equals(mood, n"respect") {
      bag.Add(n"title", 2.0, CBPick3(
        CBTf(n"Cyberbane-Whispers-ThatSForReal", [st.title]),
        CBTf(n"Cyberbane-Whispers-TheyCallThatOneEarnedIt", [st.title]),
        CBTf(n"Cyberbane-Whispers-RightThereDonTMakeA", [st.title])));
    } else {
      if Equals(mood, n"hate") {
        bag.Add(n"title", 2.0, CBPick2(
          CBTf(n"Cyberbane-Whispers-BigNameBleedsLikeAnybody", [st.title]),
          CBTf(n"Cyberbane-Whispers-TheyCallThatOneWeCall", [st.title])));
      } else {
        bag.Add(n"title", 2.0, CBPick3(
          CBTf(n"Cyberbane-Whispers-ThatSEyesDown", [st.title]),
          CBTf(n"Cyberbane-Whispers-DonTThatS", [st.title]),
          CBTf(n"Cyberbane-Whispers-YouKnowWhoThatIsKeep", [st.title])));
      }
    }
  }
  let a = st.archetype;
  if a == EnumInt(ECBArchetype.Butcher) {
    bag.Add(n"style", 2.0, CBPick3(
      CBT(n"Cyberbane-Whispers-HeardWhatThatOneLeavesBehind"),
      CBT(n"Cyberbane-Whispers-ThatSTheOneWhoDoesn"),
      CBT(n"Cyberbane-Whispers-DonTEndUpInA")));
  } else {
    if a == EnumInt(ECBArchetype.Ghost) {
      bag.Add(n"style", 2.0, CBPick3(
        CBT(n"Cyberbane-Whispers-BodiesTurnUpAndNobodySaw"),
        CBT(n"Cyberbane-Whispers-YouDonTSeeThatOne"),
        CBT(n"Cyberbane-Whispers-HalfTheJobsOnTheNet")));
    } else {
      if a == EnumInt(ECBArchetype.Professional) {
        bag.Add(n"style", 2.0, CBPick3(
          CBT(n"Cyberbane-Whispers-ThatOneDoesCleanWorkIn"),
          CBT(n"Cyberbane-Whispers-FixersLoveThatOneJobDone"),
          CBT(n"Cyberbane-Whispers-ARealProRareTheseDays")));
      } else {
        if a == EnumInt(ECBArchetype.Chromed) {
          bag.Add(n"style", 2.0, CBPick3(
            CBT(n"Cyberbane-Whispers-MoreChromeThanMeatOnThat"),
            CBT(n"Cyberbane-Whispers-HowMuchOfThemIsEven"),
            CBT(n"Cyberbane-Whispers-RipperdocsMustLoveThatOne")));
        } else {
          if a == EnumInt(ECBArchetype.Netrunner) {
            bag.Add(n"style", 2.0, CBPick3(
              CBT(n"Cyberbane-Whispers-NetrunnerFriesYouFromAcrossThe"),
              CBT(n"Cyberbane-Whispers-ThatOneCooksBrainsForA"),
              CBT(n"Cyberbane-Whispers-DonTJackInNearThat")));
          } else {
            if a == EnumInt(ECBArchetype.Brawler) {
              bag.Add(n"style", 2.0, CBPick3(
                CBT(n"Cyberbane-Whispers-SawThatOnePutAGuy"),
                CBT(n"Cyberbane-Whispers-DoesnTEvenNeedAGun"),
                CBT(n"Cyberbane-Whispers-FistsLikeThatWhoNeedsA")));
            }
          }
        }
      }
    }
  }
  if st.tier >= EnumInt(ECBRenownTier.Infamous) {
    bag.Add(n"fame", 1.5, CBPick3(
      CBT(n"Cyberbane-Whispers-WaitIsThatReallyThemOn"),
      CBT(n"Cyberbane-Whispers-EverybodyInTheCityKnowsThat"),
      CBT(n"Cyberbane-Whispers-IMTellingEveryoneISaw")));
  } else {
    if st.renown < 15.0 && st.dread >= 40.0 {
      bag.Add(n"fame", 1.5, CBPick2(
        CBT(n"Cyberbane-Whispers-NobodyKnowsWhoThatIsThat"),
        CBT(n"Cyberbane-Whispers-NoNameNoFaceOnThe")));
    }
  }
}

// How V treats people: the mercy, or the lack of it.
func CBWhisperConduct(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if st.code <= -40.0 {
    let psycho = [CBT(n"Cyberbane-Whispers-ThatOneSABadDay"), CBT(n"Cyberbane-Whispers-HeardTheyShootWhoeverSIn"),
                  CBT(n"Cyberbane-Whispers-LookAtTheEyesNobodyS")];
    if st.voice != CBSpeakLaw() {
      ArrayPush(psycho, CBT(n"Cyberbane-Whispers-SomebodyShouldCallMaxTacBeforeIt"));
    }
    bag.Add(n"conduct", 2.5, CBLineOf(psycho));
    return;
  }
  if st.code >= 40.0 || (st.mercies >= 10 && st.code > 0.0) {
    if Equals(mood, n"hate") {
      bag.Add(n"conduct", 2.0, CBPick2(
        CBT(n"Cyberbane-Whispers-LeavesPeopleBreathingThinksThatMakes"),
        CBT(n"Cyberbane-Whispers-SoftPutsPeopleToSleepInstead")));
    } else {
      bag.Add(n"conduct", 2.5, CBPick4(
        CBT(n"Cyberbane-Whispers-ThatOneLeavesPeopleBreathingWeird"),
        CBT(n"Cyberbane-Whispers-GotACodeThatOneDoesn"),
        CBT(n"Cyberbane-Whispers-PutMyCousinDownOnceAnd"),
        CBT(n"Cyberbane-Whispers-HardButFairNotManyLike")));
    }
  }
}

// What people can see of V's chrome.
func CBWhisperChrome(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if st.chromeVisible >= 55.0 {
    bag.Add(n"chrome", 2.0, CBPick4(
      CBT(n"Cyberbane-Whispers-LookAtThoseArmsMilitaryGrade"),
      CBT(n"Cyberbane-Whispers-AllThatChromeOutInThe"),
      CBT(n"Cyberbane-Whispers-DonTStareAtTheChrome"),
      CBT(n"Cyberbane-Whispers-ThatSNotABodyThat")));
    return;
  }
  if st.chromeInstalled >= 60.0 && st.armsCovered {
    bag.Add(n"chrome", 1.0, CBPick2(
      CBT(n"Cyberbane-Whispers-SomethingHeavyUnderThatJacketMoves"),
      CBT(n"Cyberbane-Whispers-DressesPlainDoesnTFoolAnyone")));
  }
}

// Where V is standing: home turf for V's name, or somewhere it has not reached.
func CBWhisperPlace(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if StrLen(st.districtLabel) == 0 {
    return;
  }
  if st.districtRenown >= 60.0 {
    bag.Add(n"place", 1.5, CBPick3(
      CBTf(n"Cyberbane-Whispers-EverybodyInKnowsThatFace", [st.districtLabel]),
      CBTf(n"Cyberbane-Whispers-ThatOnePracticallyRunsNow", [st.districtLabel]),
      CBTf(n"Cyberbane-Whispers-AskAnyoneInTheyLlTell", [st.districtLabel])));
  } else {
    if st.districtRenown < 10.0 && st.renown >= 40.0 {
      bag.Add(n"place", 1.5, CBPick2(
        CBTf(n"Cyberbane-Whispers-NotFromHeardTheNameThough", [st.districtLabel]),
        CBTf(n"Cyberbane-Whispers-WhatSThatOneDoingIn", [st.districtLabel])));
    }
  }
  // A district whose gang V has bled dry, from somebody who lives there.
  if Equals(st.faction, n"") && NotEquals(st.turfHolder, n"") {
    let sys = CyberbaneSystem.Get(GetGameInstance());
    if CBGangBroken(sys, st.turfHolder) {
      let holder = CBFactionLabel(st.turfHolder);
      if StrLen(holder) > 0 {
        bag.Add(n"turf", 2.0, CBPick2(
          CBTf(n"Cyberbane-Whispers-HalfTheCornersRanAreEmpty", [CBCapFirst(holder)]),
          CBTf(n"Cyberbane-Whispers-DonTScareAnybodyRoundHere", [CBCapFirst(holder)])));
      }
    }
  }
}

// From somebody with a gang: everything between V and that gang.
func CBWhisperGang(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName, gang: String) -> Void {
  if Equals(st.faction, n"") {
    return;
  }
  if StrLen(st.hunter) > 0 && !st.broken && !Equals(st.posture, ECBPosture.Allied) && !Equals(st.posture, ECBPosture.Friendly) {
    bag.Add(n"hunter", 3.0, CBPick3(
      CBTf(n"Cyberbane-Whispers-SComingForYouEverybodyOn", [st.hunter]),
      CBTf(n"Cyberbane-Whispers-EnjoyTheWalkHasPlansFor", [st.hunter]),
      CBTf(n"Cyberbane-Whispers-WhenFindsYouIWantA", [st.hunter])));
  }
  if Equals(st.posture, ECBPosture.Allied) {
    bag.Add(n"gang", 2.5, CBPick3(
      CBTf(n"Cyberbane-Whispers-ThatSAFriendOfYou", [gang]),
      CBT(n"Cyberbane-Whispers-TreatThatOneLikeFamilyBoss"),
      CBT(n"Cyberbane-Whispers-OneOfOursNearEnoughAnybody")));
  } else {
    if Equals(st.posture, ECBPosture.Friendly) {
      bag.Add(n"gang", 2.0, CBPick3(
        CBTf(n"Cyberbane-Whispers-ThatOneSAllRightBy", [gang]),
        CBT(n"Cyberbane-Whispers-GoodWithTheCrewThatOne"),
        CBT(n"Cyberbane-Whispers-HeardTheyVeBeenDoingUs")));
    } else {
      // A broken gang's people have no threats left in them; CBWhisperBroken speaks for them.
      if !st.broken && (Equals(st.posture, ECBPosture.Hostile) || Equals(st.posture, ECBPosture.Vendetta)) {
        if st.kills >= 20 {
          bag.Add(n"blood", 2.5, CBPick3(
            CBTf(n"Cyberbane-Whispers-ThatOneSPutMoreOf", [gang]),
            CBT(n"Cyberbane-Whispers-EveryFuneralThisMonthThatOne"),
            CBT(n"Cyberbane-Whispers-YouKnowHowManyOfOurs")));
        } else {
          // Streets are a gang's to claim; the law and the corporations only know V's face.
          bag.Add(n"blood", 2.0, st.voice == CBSpeakGang()
            ? CBPick2(CBT(n"Cyberbane-Whispers-WeKnowYourFaceAllOf"), CBTf(n"Cyberbane-Whispers-KeepWalkingYouReOnStreets", [CBPossessive(gang)]))
            : CBT(n"Cyberbane-Whispers-WeKnowYourFaceAllOf"));
        }
        if StrLen(st.leader) > 0 {
          bag.Add(n"leader", 1.5, CBPick2(
            CBTf(n"Cyberbane-Whispers-RunsThisCrewNowWantsA", [st.leader]),
            CBTf(n"Cyberbane-Whispers-WhenHearsYouCameByIt", [st.leader])));
        }
      } else {
        if st.fear >= 60.0 {
          let afraid = [CBT(n"Cyberbane-Whispers-DonTLookAtThemJust"), CBT(n"Cyberbane-Whispers-NobodyStartsAnythingNotWithThat")];
          if st.voice == CBSpeakGang() {
            ArrayPush(afraid, CBT(n"Cyberbane-Whispers-IfTheyWantTheCornerThey"));
          }
          bag.Add(n"fear", 2.0, CBLineOf(afraid));
        }
      }
    }
  }
  if st.spared >= 3 && !Equals(st.posture, ECBPosture.Vendetta) {
    bag.Add(n"mercy", 2.0, CBPick2(
      CBT(n"Cyberbane-Whispers-ThatOneLetSomeOfOurs"),
      CBT(n"Cyberbane-Whispers-CouldVeFinishedMyBrotherDidn")));
  }
  if st.tributes > 0 {
    bag.Add(n"tribute", 1.5, CBPick2(
      CBT(n"Cyberbane-Whispers-BossPaysThatOneToStay"),
      CBT(n"Cyberbane-Whispers-WeSendThemEddiesSoThey")));
  }
}

// A gang V has broken, afraid out loud.
func CBWhisperBroken(bag: ref<CBLineBag>, st: ref<CBStreetRead>, gang: String) -> Void {
  bag.Add(n"broken", 4.0, CBPick4(
    CBT(n"Cyberbane-Whispers-DonTWeReDoneAlright"),
    CBT(n"Cyberbane-Whispers-ThereSHardlyAnyOfUs"),
    CBT(n"Cyberbane-Whispers-WhateverTheBossesSaidIM"),
    CBTf(n"Cyberbane-Whispers-ThatSTheOneWhoBroke", [gang])));
}

// Somebody nobody can put a name to.
func CBWhisperMasked(bag: ref<CBLineBag>, st: ref<CBStreetRead>) -> Void {
  bag.Add(n"mask", 3.0, CBPick4(
    CBT(n"Cyberbane-Whispers-WhoSUnderTheMaskNever"),
    CBT(n"Cyberbane-Whispers-CanTSeeAFaceDon"),
    st.night ? CBT(n"Cyberbane-Whispers-MaskedUpAfterDarkThatS") : CBT(n"Cyberbane-Whispers-MaskedUpInTheMiddleOf"),
    CBT(n"Cyberbane-Whispers-SomebodyWhoDoesnTWantTo")));
}

// What everybody can see right now (Model/Moment.reds): the blood, a fight just over, the hour, the rain.
func CBWhisperMoment(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  if st.wounded {
    if Equals(mood, n"hate") {
      bag.Add(n"moment", 3.0, CBLineOf([
        CBT(n"Cyberbane-Whispers-BleedingAlreadySomebodyDidUsA"),
        CBT(n"Cyberbane-Whispers-LookWhoSLeakingShameIf"),
        CBT(n"Cyberbane-Whispers-HurtAndOnOurStreetBad"),
        CBT(n"Cyberbane-Whispers-SomebodySoftenedYouUpLuckyUs")]));
    } else {
      if Equals(mood, n"respect") {
        bag.Add(n"moment", 3.0, CBLineOf([
          CBT(n"Cyberbane-Whispers-SomebodyGetThatMercToA"),
          CBT(n"Cyberbane-Whispers-TheyReHurtGiveThemRoom"),
          CBT(n"Cyberbane-Whispers-StillStandingWithAllThatBlood"),
          CBT(n"Cyberbane-Whispers-WhoeverDidThatToThemIs")]));
      } else {
        let hurt = [CBT(n"Cyberbane-Whispers-TheyReBleedingSomebodySGoing"), CBT(n"Cyberbane-Whispers-HurtAndStillWalkingAroundBrave"),
                    CBT(n"Cyberbane-Whispers-DonTHelpDonTLook"), CBT(n"Cyberbane-Whispers-ThatSALotOfBlood")];
        // A big name only to somebody who can see whose blood it is.
        if !st.masked && st.tier >= EnumInt(ECBRenownTier.KnownMerc) {
          ArrayPush(hurt, CBT(n"Cyberbane-Whispers-LookAtThatEvenLegendsLeak"));
        }
        bag.Add(n"moment", 3.0, CBLineOf(hurt));
      }
    }
  }
  if st.fresh && st.recentKills < 3 {
    bag.Add(n"moment", 2.5, CBLineOf([
      CBT(n"Cyberbane-Whispers-SmellThatCorditeSomethingJustWent"),
      CBT(n"Cyberbane-Whispers-StillShakingOffAFightThat"),
      CBT(n"Cyberbane-Whispers-HeardTheShotsAMinuteAgo"),
      CBT(n"Cyberbane-Whispers-WhateverThatWasItJustHappened")]));
  }
  if st.night {
    bag.Add(n"moment", 1.0, CBLineOf([
      CBT(n"Cyberbane-Whispers-OutWalkingAtThisHourCourse"),
      CBT(n"Cyberbane-Whispers-NightBelongsToPeopleLikeThat"),
      CBT(n"Cyberbane-Whispers-NobodyGoodIsOutThisLate"),
      CBT(n"Cyberbane-Whispers-LockTheDoorWhenYouGet")]));
  }
  // The rain there is: a downpour only when it pours, a night line only at night.
  if st.rain > 0 {
    let wet = [CBT(n"Cyberbane-Whispers-WetNightAndTheyReStill"), CBT(n"Cyberbane-Whispers-CanTSeeAFaceIn")];
    if st.rain == 2 {
      ArrayPush(wet, CBT(n"Cyberbane-Whispers-PouringDownAndThatOneDoesn"));
    }
    if st.night {
      ArrayPush(wet, CBT(n"Cyberbane-Whispers-RainWashesTheBloodOffThe"));
    }
    bag.Add(n"moment", st.rain == 2 ? 1.5 : 0.8, CBLineOf(wet));
  }
}

// Where V is standing, if something big happened there (Model/StreetBook.reds).
func CBWhisperRemembered(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName, gang: String) -> Void {
  if Equals(st.placeKind, n"") {
    return;
  }
  // One of the gang that lost people here, standing where they lost them.
  if NotEquals(st.faction, n"") && Equals(st.faction, st.placeGang) && !Equals(mood, n"respect") {
    bag.Add(n"remembered", 3.5, CBLineOf([
      CBT(n"Cyberbane-Whispers-ThisIsWhereYouDidIt"),
      CBT(n"Cyberbane-Whispers-YouVeGotSomeNerveStanding"),
      CBT(n"Cyberbane-Whispers-WeStillHavenTWashedThis"),
      CBT(n"Cyberbane-Whispers-RightHereMyFriendsRightHere")]));
    return;
  }
  let theirs = CBFactionLabel(st.placeGang);
  if Equals(st.placeKind, n"Massacre") {
    bag.Add(n"remembered", 2.5, CBLineOf([
      CBT(n"Cyberbane-Whispers-ThisIsWhereTheyFoundThe"),
      CBT(n"Cyberbane-Whispers-StillCanTGetTheStains"),
      CBT(n"Cyberbane-Whispers-DonTStandThereThatS"),
      CBT(n"Cyberbane-Whispers-NCPDTookAWeekToBag")]));
    return;
  }
  if Equals(st.placeKind, n"BossKill") && StrLen(theirs) > 0 {
    bag.Add(n"remembered", 2.5, CBLineOf([
      CBTf(n"Cyberbane-Whispers-ThisIsWhereLostTheirBoss", [theirs]),
      CBTf(n"Cyberbane-Whispers-StillLeaveCandlesOnThisSpot", [CBCapFirst(theirs)]),
      CBT(n"Cyberbane-Whispers-TheirBossWentDownRightThere")]));
    return;
  }
  if Equals(st.placeKind, n"ApexDown") && StrLen(theirs) > 0 {
    bag.Add(n"remembered", 2.5, CBLineOf([
      CBTf(n"Cyberbane-Whispers-SentTheirBestHereTheirBest", [CBCapFirst(theirs)]),
      CBTf(n"Cyberbane-Whispers-ThisIsWhereHeavyHittersCame", [CBPossessive(theirs)])]));
    return;
  }
  if Equals(st.placeKind, n"MaxTacDown") {
    bag.Add(n"remembered", 2.5, CBLineOf([
      CBT(n"Cyberbane-Whispers-MaxTacLostOneOfTheirsRight"),
      CBT(n"Cyberbane-Whispers-YouKnowWhatHappenedOnThis")]));
  }
}

// A mask does not hide the car everybody knows, or the gun (Model/StreetBook.reds).
func CBWhisperGivenAway(bag: ref<CBLineBag>, st: ref<CBStreetRead>) -> Void {
  if st.givenAway == 1 {
    bag.Add(n"knownby", 4.0, CBLineOf([
      CBT(n"Cyberbane-Whispers-MaskOrNoMaskThatS"),
      CBT(n"Cyberbane-Whispers-NiceMaskShameAboutTheRide"),
      CBT(n"Cyberbane-Whispers-YouCanCoverYourFaceCan"),
      CBT(n"Cyberbane-Whispers-SameCarEveryTimeYouD")]));
    return;
  }
  if st.givenAway == 2 {
    bag.Add(n"knownby", 4.0, CBLineOf([
      CBT(n"Cyberbane-Whispers-HideYourFaceAllYouWant"),
      CBT(n"Cyberbane-Whispers-KnowThatPieceAnywhereOnlyOne"),
      CBT(n"Cyberbane-Whispers-TheMaskSNewTheGun"),
      CBT(n"Cyberbane-Whispers-EverybodyOnTheBlockHasSeen")]));
  }
}

// How this district talks (Data/Districts.reds, [6]): the people who live there, not the gangs or the law working it.
// Lines about "this" are for after trouble (a fight just over, fresh bodies, V bleeding); the rest are said any time.
// Every line holds for the whole district, since V can be anywhere in it.
func CBWhisperDistrict(bag: ref<CBLineBag>, st: ref<CBStreetRead>) -> Void {
  if !CBTempersOn() || st.voice != CBSpeakStreet() {
    return;
  }
  let calm: array<String>;
  let trouble: array<String>;
  switch CBDistrictIndex(st.district) {
    case 0:
      calm = [CBT(n"Cyberbane-Whispers-InWatsonYouReOldNews"), CBT(n"Cyberbane-Whispers-WatsonSeenWorse")];
      trouble = [CBT(n"Cyberbane-Whispers-KabukiSGoingToBeBuzzing"), CBT(n"Cyberbane-Whispers-SomebodyLlBeSellingTheStory")];
      break;
    case 1:
      calm = [CBT(n"Cyberbane-Whispers-WestbrookNicerClothes"), CBT(n"Cyberbane-Whispers-WestbrookWrongSide")];
      trouble = [CBT(n"Cyberbane-Whispers-KeepItDownThisIsJapantown"), CBT(n"Cyberbane-Whispers-FolksRoundHerePayGoodMoney"),
                 CBT(n"Cyberbane-Whispers-CharterHillDoesnTNeedThis")];
      break;
    case 2:
      calm = [CBT(n"Cyberbane-Whispers-CorpoPlazaCorpoRules"), CBT(n"Cyberbane-Whispers-CityCenterSuits")];
      trouble = [CBT(n"Cyberbane-Whispers-DonTLookCorpoRuleNumber"), CBT(n"Cyberbane-Whispers-SomebodyCallBuildingSecurityActuallyDon"),
                 CBT(n"Cyberbane-Whispers-NotInFrontOfTheArasaka")];
      break;
    case 3:
      calm = [CBT(n"Cyberbane-Whispers-MyAbuelaWarnedMeAboutPeople"), CBT(n"Cyberbane-Whispers-InHeywoodWeRememberFacesThat"),
              CBT(n"Cyberbane-Whispers-TheValentinosHearEverythingThatHappens"), CBT(n"Cyberbane-Whispers-HeywoodLooksAfterItsOwn")];
      break;
    case 4:
      calm = [CBT(n"Cyberbane-Whispers-KeepWalkingWeVeGotShifts"), CBT(n"Cyberbane-Whispers-SantoDomingoDoubleShifts")];
      trouble = [CBT(n"Cyberbane-Whispers-WorkingFolksDonTNeedThis"), CBT(n"Cyberbane-Whispers-ArroyoSSeenWorseNotMuch")];
      break;
    case 5:
      calm = [CBT(n"Cyberbane-Whispers-PacificaSSeenItAllStill"), CBT(n"Cyberbane-Whispers-NobodyCallsTheCopsInPacifica"),
              CBT(n"Cyberbane-Whispers-PacificaDisappear")];
      trouble = [CBT(n"Cyberbane-Whispers-VoodooBoysLlKnowAboutThis")];
      break;
    case 6:
      calm = [CBT(n"Cyberbane-Whispers-InDogtownYouDonTStare"), CBT(n"Cyberbane-Whispers-HansenSPeopleAreAlwaysWatching"),
              CBT(n"Cyberbane-Whispers-DogtownWhoOwnsYou")];
      trouble = [CBT(n"Cyberbane-Whispers-BarghestWillKnowAboutThisBefore"), CBT(n"Cyberbane-Whispers-ScrappersLlHaveThatStrippedAnd")];
      break;
    case 7:
      calm = [CBT(n"Cyberbane-Whispers-LongWayFromTheCityTo"), CBT(n"Cyberbane-Whispers-OutHereYouHearAName"),
              CBT(n"Cyberbane-Whispers-BadlandsSunCooks")];
      trouble = [CBT(n"Cyberbane-Whispers-ClansLlBeTalkingAboutThis")];
      break;
    default:
      return;
  }
  if st.fresh || st.recentKills > 0 || st.wounded {
    for line in trouble {
      ArrayPush(calm, line);
    }
  }
  bag.Add(n"district", 0.8, CBLineOf(calm));
}

// A Rival on V's trail (Rivals/Approach.reds). Their own people say it to V's face, the closer the Rival the surer; a gang
// at peace with V passes it on as a warning; near the end the street has seen somebody asking. Nobody names a Rival
// who is still only asking around (the Word stage): that is the broker's news to give.
func CBWhisperComing(bag: ref<CBLineBag>, st: ref<CBStreetRead>) -> Void {
  if StrLen(st.comingName) == 0 {
    return;
  }
  let close = st.comingStage >= CBApproachClose();
  let friendly = Equals(st.posture, ECBPosture.Allied) || Equals(st.posture, ECBPosture.Friendly);
  if st.voice == CBSpeakGang() && friendly {
    if close || st.comingTheirs {
      bag.Add(n"trail", 2.5, CBLineOf([CBTf(n"Cyberbane-Whispers-ComingFriendly1", [st.comingName]),
                                       CBTf(n"Cyberbane-Whispers-ComingFriendly2", [st.comingName])]));
    }
    return;
  }
  // A gang V has broken has no threats left in it, its Rival's included (CBWhisperBroken speaks for it).
  if st.comingTheirs && !st.broken {
    if close {
      bag.Add(n"trail", 3.5, CBLineOf([CBTf(n"Cyberbane-Whispers-ComingCloseTheirs1", [st.comingName]),
                                       CBTf(n"Cyberbane-Whispers-ComingCloseTheirs2", [st.comingName]),
                                       CBTf(n"Cyberbane-Whispers-ComingCloseTheirs3", [st.comingName])]));
    } else {
      bag.Add(n"trail", 2.5, CBLineOf([CBTf(n"Cyberbane-Whispers-ComingTrailTheirs1", [st.comingName]),
                                       CBTf(n"Cyberbane-Whispers-ComingTrailTheirs2", [st.comingName]),
                                       CBTf(n"Cyberbane-Whispers-ComingTrailTheirs3", [st.comingName])]));
    }
    return;
  }
  if close && st.voice == CBSpeakStreet() {
    bag.Add(n"trail", 2.0, CBLineOf([CBT(n"Cyberbane-Whispers-ComingStreet1"), CBT(n"Cyberbane-Whispers-ComingStreet2"),
                                     CBT(n"Cyberbane-Whispers-ComingStreet3")]));
  }
}

// What anybody might say, the floor under everything else.
func CBWhisperGeneric(bag: ref<CBLineBag>, st: ref<CBStreetRead>, mood: CName) -> Void {
  CBWhisperDistrict(bag, st);
  if Equals(mood, n"respect") {
    // Twice as many as before: these are what the street says most, and four wore thin within an evening.
    bag.Add(n"generic", 1.0, CBLineOf([
      CBT(n"Cyberbane-Whispers-NowThatSAMercWorth"),
      CBT(n"Cyberbane-Whispers-SolidNoMessNoNoise"),
      CBT(n"Cyberbane-Whispers-IDTakeThatOneOn"),
      CBT(n"Cyberbane-Whispers-IfYouNeedSomethingDoingThat"),
      CBT(n"Cyberbane-Whispers-FixersCallThatOneFirst"),
      CBT(n"Cyberbane-Whispers-NeverSeenThemRattled"),
      CBT(n"Cyberbane-Whispers-FinishWhatTheyStart"),
      CBT(n"Cyberbane-Whispers-WantItDoneRight")]));
    return;
  }
  if Equals(mood, n"hate") {
    bag.Add(n"generic", 1.0, CBLineOf([
      CBT(n"Cyberbane-Whispers-YouVeGotSomeNerveShowing"),
      CBT(n"Cyberbane-Whispers-LookWhoCrawledOntoOurStreet"),
      CBT(n"Cyberbane-Whispers-KeepWalkingYouReNotWelcome"),
      CBT(n"Cyberbane-Whispers-OneDayYouLlBeSomewhere"),
      CBT(n"Cyberbane-Whispers-SmileWhileYouCan"),
      CBT(n"Cyberbane-Whispers-SomebodyCollectsOnYou"),
      CBT(n"Cyberbane-Whispers-LongMemoriesShortTempers"),
      CBT(n"Cyberbane-Whispers-AllTheStreetsYouPickedOurs")]));
    return;
  }
  bag.Add(n"generic", 1.0, CBLineOf([
    CBT(n"Cyberbane-Whispers-DonTStareChoomJustKeep"),
    CBT(n"Cyberbane-Whispers-EyesDownKeepMoving"),
    CBT(n"Cyberbane-Whispers-IMNotGettingInvolvedNeither"),
    CBT(n"Cyberbane-Whispers-WhateverThatOneWantsLetThem"),
    CBT(n"Cyberbane-Whispers-DontMakeEyeContact"),
    CBT(n"Cyberbane-Whispers-CrossTheStreetDontRun"),
    CBT(n"Cyberbane-Whispers-TheOneFromTheFeeds"),
    CBT(n"Cyberbane-Whispers-NobodySawAnything")]));
}

// What people say about what V's title means: the stories behind it, never a number. "" for a title of an add-on's, which
// has no stories here.
func CBTitleLore(sys: ref<CyberbaneSystem>) -> String {
  let id = CBWhisperTitleId(sys);
  if !CBTitleHasLore(id) {
    return "";
  }
  let tag = StrMid(NameToString(id), 2);
  return CBT(StringToName("Cyberbane-TitleLore-" + tag + IntToString(RandRange(0, 3))));
}

func CBTitleHasLore(id: CName) -> Bool {
  if Equals(id, n"T_CYBERBANE") { return true; }
  if Equals(id, n"T_LIVING_LEGEND") { return true; }
  if Equals(id, n"T_PEOPLES_MERC") { return true; }
  if Equals(id, n"T_FACTION_NIGHTMARE") { return true; }
  if Equals(id, n"T_FACTION_FRIEND") { return true; }
  if Equals(id, n"T_BUTCHER_OF") { return true; }
  if Equals(id, n"T_GHOST_OF") { return true; }
  if Equals(id, n"T_RIVAL_BREAKER") { return true; }
  if Equals(id, n"T_DISTRICT_PROBLEM") { return true; }
  if Equals(id, n"T_CHROME_SAINT") { return true; }
  if Equals(id, n"T_GLITCH") { return true; }
  if Equals(id, n"T_FIST") { return true; }
  if Equals(id, n"T_PSYCHO_WHISPERER") { return true; }
  if Equals(id, n"T_PSYCHO_HUNTER") { return true; }
  if Equals(id, n"T_UNTOUCHABLE") { return true; }
  if Equals(id, n"T_RED_TIDE") { return true; }
  if Equals(id, n"T_MAXTAC_PROBLEM") { return true; }
  if Equals(id, n"T_MERCIFUL") { return true; }
  if Equals(id, n"T_KONPEKI_GHOST") { return true; }
  if Equals(id, n"T_LANDLORD") { return true; }
  if Equals(id, n"T_MERC_FROM") { return true; }
  if Equals(id, n"T_NUMBER_ONE") { return true; }
  if Equals(id, n"T_WARLORD") { return true; }
  if Equals(id, n"T_SEASON_SURVIVOR") { return true; }
  if Equals(id, n"T_PARTY_CRASHER") { return true; }
  if Equals(id, n"T_TROPHY_HUNTER") { return true; }
  if Equals(id, n"T_MADE") { return true; }
  if Equals(id, n"T_KINGPIN") { return true; }
  if Equals(id, n"T_CONQUEROR") { return true; }
  if Equals(id, n"T_FAMILY_HEAD") { return true; }
  if Equals(id, n"T_KINGMAKER") { return true; }
  if Equals(id, n"T_TURNCOAT") { return true; }
  if Equals(id, n"T_BLOOD_THICKER") { return true; }
  if Equals(id, n"T_IRON_HAND") { return true; }
  if Equals(id, n"T_ONE_ROOF") { return true; }
  return false;
}

// V's current title, if they have one worth naming.
func CBWhisperTitle(sys: ref<CyberbaneSystem>) -> String {
  let id = CBWhisperTitleId(sys);
  return Equals(id, n"") ? "" : CBTitleDisplayById(sys, sys.GetContent(), id);
}

// The title V goes by, or the last one earned when V goes by none by choice; n"" for none.
func CBWhisperTitleId(sys: ref<CyberbaneSystem>) -> CName {
  if !IsDefined(sys) {
    return n"";
  }
  let id = sys.GetActiveTitle();
  if Equals(id, n"") {
    let unlocked = sys.GetUnlockedTitles();
    if ArraySize(unlocked) == 0 {
      return n"";
    }
    id = unlocked[ArraySize(unlocked) - 1];
  }
  return id;
}

// The Whispers switch, for anything else that would put an overheard line on the screen.
public func CBWhispersOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().whispers;
}

// `speaker`, when given, is the one saying it: they say something of the same mind out loud, in their own voice, the
// way the game's own people do (their voiceset; the words are theirs, the meaning the line's).
public func CBShowWhisper(sys: ref<CyberbaneSystem>, game: GameInstance,
                          faction: CName, mood: CName, topic: CName, opt speaker: wref<ScriptedPuppet>) -> Void {
  CBOverheard(game, CBWhisperSpeaker(faction), CBWhisperLine(sys, game, faction, mood, topic));
  if IsDefined(speaker) {
    CBVoice(sys, game, speaker, CBWhisperVoice(mood, topic), n"Whisper", CBConfig.WhisperVoiceSeconds());
  }
}

// The voiceset entry that means what a whisper of this mood means, on every voice that has it: a gang's warning is
// their last one, a grudge tells V to leave, fear asks to be left alone, respect says hello. A voice without the entry
// stays quiet.
public func CBWhisperVoice(mood: CName, topic: CName) -> CName {
  if Equals(topic, n"warning") {
    return n"rep_final_warning";
  }
  if Equals(mood, n"hate") {
    return n"rep_ask_to_leave";
  }
  if Equals(mood, n"fear") || Equals(mood, n"broken") {
    return n"fear_foll";
  }
  return n"greeting";
}

// The first name of one of V's crew walking with V now, for the street to say; "" when none is.
public func CBCrewWalkingWith(sys: ref<CyberbaneSystem>, game: GameInstance) -> String {
  let book = CBCrewBook.Get(game);
  if !IsDefined(book) || book.OutCount() == 0 || book.leaving {
    return "";
  }
  let i = 0;
  while i < book.OutCount() {
    if book.outSeen[i] && !book.outDown[i] {
      let m = book.Find(book.outMember[i]);
      if IsDefined(m) {
        return CBCrewFirst(sys, m);
      }
    }
    i += 1;
  }
  return "";
}
