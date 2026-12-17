import UKLaw.Legislation.EntryAndTribunalSources
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Evidence

namespace UKLaw.Legislation.FootballEntry

open Std.Time UKLaw.Interpretation.AppointedCommencement EntryAndTribunalSources

inductive League where
  | footballLeague
  | faPremierLeague
  | nationalLeague
  | womensSuperLeague
  | womensSuperLeague2
  | scottishProfessionalFootballLeague
  | cymruPremier
deriving DecidableEq, Repr

structure Team where
  /-- Includes full and associate membership at the time of the match. -/
  representsMemberClub : League → Finding
  representsClubWithHomeGroundOutsideEnglandAndWales : Finding
  representsCountryOrTerritory : Finding

private def qualifyingTeam (team : Team) : Finding :=
  let leagues := [League.footballLeague, .faPremierLeague, .nationalLeague, .womensSuperLeague,
    .womensSuperLeague2, .scottishProfessionalFootballLeague, .cymruPremier]
  let member := leagues.foldl (fun found league => found.or (team.representsMemberClub league)) Finding.ruledOut
  (member.or team.representsClubWithHomeGroundOutsideEnglandAndWales).or team.representsCountryOrTerritory

structure Match where
  associationFootball : Finding
  firstTeam : Team
  secondTeam : Team
  faCup : Finding
  preliminaryOrQualifyingRound : Finding

/-- Article 3 of the 2004 designation order, in the edition checked for section 1A. -/
def designation (game : Match) : Finding :=
  let cup := game.faCup.and game.preliminaryOrQualifyingRound.not
  game.associationFootball.and (((qualifyingTeam game.firstTeam).or (qualifyingTeam game.secondTeam)).or cup)

structure EntryFacts where
  game : Match
  entered : Finding
  attemptedEntry : Finding
  toAttendMatch : Finding
  /-- A physical or electronic thing authorising admission for this match which
      the person could use at the time of entry or attempted entry. -/
  hadEligibleMatchTicket : Finding
  lawfulAuthorityProved : Finding
  lawfulExcuseProved : Finding
  usedNormalSpectatorEntranceProved : Finding
  heldThingReasonablyBelievedToBeMatchTicketProved : Finding
  thingWasMatchTicket : Finding
  eligibleToUseThatThing : Finding

def prosecutionElements (facts : EntryFacts) : Finding :=
  (((facts.entered.or facts.attemptedEntry).and facts.toAttendMatch).and (designation facts.game)).and
    facts.hadEligibleMatchTicket.not

def statutoryDefence (facts : EntryFacts) : Finding :=
  let lawful := facts.lawfulAuthorityProved.or facts.lawfulExcuseProved
  let ticketCondition := facts.thingWasMatchTicket.not.or
    (facts.thingWasMatchTicket.and facts.eligibleToUseThatThing.not)
  let ticketDefence := (facts.usedNormalSpectatorEntranceProved.and
    facts.heldThingReasonablyBelievedToBeMatchTicketProved).and ticketCondition
  lawful.or ticketDefence

inductive EntryReading where
  | outsideExtent
  | beforeCommencement
  | beyondReviewedEdition
  | elementRuledOut
  | defenceEstablished
  | factsUnresolved
  | offenceUnderSection1A
deriving DecidableEq, Repr

/-- The facts are findings for a single entry or attempt. The conclusion
    applies section 1A and its statutory defences to those findings. -/
def assessEntry (territory : Territory) (day : PlainDate) (facts : EntryFacts) : EntryReading :=
  if territory != .england && territory != .wales then .outsideExtent
  else if compare day footballEntryStart == .lt then .beforeCommencement
  else if compare day reviewedDay == .gt then .beyondReviewedEdition
  else match prosecutionElements facts, statutoryDefence facts with
  | .ruledOut, _ => .elementRuledOut
  | _, .established => .defenceEstablished
  | .established, .ruledOut => .offenceUnderSection1A
  | _, _ => .factsUnresolved

inductive BanningOrderReading where
  | convictionOrDisposalRequired
  | mustMakeOrder
  | exceptionAndReasonsInOpenCourt
  | factsUnresolved
deriving DecidableEq, Repr

/-- Section 14A(1)–(4) of the 1989 Act and Schedule 1 paragraph 1(p).
    The exception is the court's assessment of the particular circumstances. -/
def banningOrderOnConviction (convictedUnderSection1A sentence conditionalDischarge unjust : Finding) :
    BanningOrderReading :=
  match convictedUnderSection1A.and (sentence.or conditionalDischarge), unjust with
  | .ruledOut, _ => .convictionOrDisposalRequired
  | .established, .established => .exceptionAndReasonsInOpenCourt
  | .established, .ruledOut => .mustMakeOrder
  | _, _ => .factsUnresolved

private def unlistedTeam : Team := ⟨fun _ => .ruledOut, .ruledOut, .ruledOut⟩

private def cupGame : Match :=
  ⟨.established, unlistedTeam, unlistedTeam, .established, .ruledOut⟩

private def attemptedEntry : EntryFacts :=
  ⟨cupGame, .ruledOut, .established, .established, .ruledOut, .ruledOut, .ruledOut,
    .established, .ruledOut, .ruledOut, .ruledOut⟩

theorem cupDesignationAndQualifyingRound :
    designation cupGame = .established ∧
    designation { cupGame with preliminaryOrQualifyingRound := .established } = .ruledOut ∧
    designation { cupGame with
      preliminaryOrQualifyingRound := .established
      secondTeam := { unlistedTeam with
        representsMemberClub := fun league => if league == .womensSuperLeague2 then .established else .ruledOut } } =
          .established := by
  decide +kernel

theorem startAndTerritory :
    assessEntry .england (footballEntryStart.addDays (-1)) attemptedEntry = .beforeCommencement ∧
    assessEntry .wales footballEntryStart attemptedEntry = .offenceUnderSection1A ∧
    assessEntry .scotland footballEntryStart attemptedEntry = .outsideExtent := by
  decide +kernel

theorem usualEntranceAndReasonableBelief :
    assessEntry .england footballEntryStart
      { attemptedEntry with heldThingReasonablyBelievedToBeMatchTicketProved := .established } =
        .defenceEstablished ∧
    assessEntry .england footballEntryStart
      { attemptedEntry with
        heldThingReasonablyBelievedToBeMatchTicketProved := .established
        thingWasMatchTicket := .established
        eligibleToUseThatThing := .ruledOut } = .defenceEstablished ∧
    assessEntry .england footballEntryStart
      { attemptedEntry with
        usedNormalSpectatorEntranceProved := .ruledOut
        heldThingReasonablyBelievedToBeMatchTicketProved := .established } = .offenceUnderSection1A ∧
    assessEntry .england footballEntryStart { attemptedEntry with lawfulExcuseProved := .unverified } =
      .factsUnresolved := by
  decide +kernel

theorem banningOrderNeedsConvictionAndAccountsForException :
    banningOrderOnConviction .ruledOut .established .ruledOut .ruledOut = .convictionOrDisposalRequired ∧
    banningOrderOnConviction .established .ruledOut .established .ruledOut = .mustMakeOrder ∧
    banningOrderOnConviction .established .established .ruledOut .established = .exceptionAndReasonsInOpenCourt := by
  decide +kernel

end UKLaw.Legislation.FootballEntry
