import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.DigitalMarkets2024

open Std.Time UKLaw.Interpretation AppointedCommencement

def assent : PlainDate := ⟨2024, 5, 24, by decide⟩
def competition : PlainDate := ⟨2025, 1, 1, by decide⟩
def consumer : PlainDate := ⟨2025, 4, 6, by decide⟩
def savings : PlainDate := ⟨2026, 1, 1, by decide⟩
def adr : PlainDate := ⟨2026, 4, 6, by decide⟩
def energyMergers := (Periods.lastDayBeginningWith assent 2).addDays 1
def tobaccoAssent : PlainDate := ⟨2026, 4, 29, by decide⟩
def districtCouncils := (Periods.lastDayBeginningWith tobaccoAssent 6).addDays 1

inductive Extent where
  | uk | gb | ew | ewNI | scotland | ni | unreviewed
deriving DecidableEq, BEq, Repr

def Extent.includes (e : Extent) (t : Territory) : Bool :=
  match e with
  | .uk => true
  | .gb => t != .northernIreland
  | .ew => t == .england || t == .wales
  | .ewNI => t != .scotland
  | .scotland => t == .scotland
  | .ni => t == .northernIreland
  | .unreviewed => false

inductive Start where
  | whole (day : PlainDate)
  | byDay (day : PlainDate)
  | outside
  | openQuestion
deriving DecidableEq, Repr

/-- Precedence of extent over commencement. A mixed or unreviewed target
cannot generate a negative inference. -/
def assess (extent : Extent) (territory : Territory) (start : Start) : Start :=
  if extent == .unreviewed then .openQuestion
  else if extent.includes territory then start else .outside

theorem noExtentInference (territory : Territory) (s : Start) :
    assess .unreviewed territory s = .openQuestion := rfl

/-- Section 339(2)(c) can start enabling provisions earlier. A later remainder
is used only as an upper bound. The input is an original numbered section,
except for the separately identified insertion in s.151(1)(ha). -/
def sectionStart (n sub : Nat) (inserted : Bool) : Start :=
  if inserted then
    if n == 151 && sub == 1 then .byDay districtCouncils else .openQuestion
  else if n == 0 || n > 340 then .openQuestion
  else if n == 130 || (330 ≤ n && n != 335) then .whole assent
  else if n == 129 then .byDay energyMergers
  else if n == 116 || n == 317 then .whole competition
  else if n ≤ 146 then .byDay competition
  else if [232,234,235].contains n then .openQuestion
  else if [225,237,252].contains n then .whole consumer
  else if n ≤ 252 then .byDay consumer
  else if n ≤ 281 then .openQuestion
  else if n ≤ 290 then .byDay savings
  else if n ≤ 310 then .byDay adr
  else if n == 335 || (n == 327 && sub ≤ 2 && sub != 1) then .byDay consumer
  else .byDay competition

/-- The two regulations split 15 paragraph pairs. Each half carries its own
date, and the containing paragraph cannot be treated as wholly started in January. -/
def consequential (p : Nat) (letter : String) : Start :=
  if p == 0 || p > 45 then .openQuestion
  else if [5,7,9,16,20,24,25,26,27,28,29,33,35,43,45].contains p then
    let early := if [16,27,33].contains p then "a" else "b"
    if letter == early then .byDay competition else .byDay consumer
  else .byDay competition

def scheduleStart (n p : Nat) (letter : String) : Start :=
  if n == 6 then .byDay energyMergers
  else if n == 7 then .whole assent
  else if n == 20 then .whole consumer
  else if (1 ≤ n && n ≤ 14) || n == 28 then .byDay competition
  else if 15 ≤ n && n ≤ 21 then .byDay consumer
  else if n == 24 then .byDay savings
  else if 25 ≤ n && n ≤ 27 then .byDay adr
  else if n == 30 then consequential p letter
  else .openQuestion

theorem distinctRoutes :
    energyMergers = (⟨2024, 7, 24, by decide⟩ : PlainDate) ∧
    districtCouncils = (⟨2026, 10, 29, by decide⟩ : PlainDate) ∧
    sectionStart 151 1 true ≠ sectionStart 151 1 false ∧
    sectionStart 327 1 false = .byDay competition ∧
    sectionStart 327 2 false = .byDay consumer ∧
    consequential 16 "a" = .byDay competition ∧
    consequential 16 "" = .byDay consumer ∧
    consequential 20 "a" = .byDay consumer ∧
    sectionStart 234 0 false = .openQuestion ∧
    scheduleStart 23 1 "" = .openQuestion := by decide +kernel

/-- The two insertions carry the singular title. This comparison checks the
literal difference only. It makes no inference about the validity of the citation. -/
def printedCitation := "Digital Markets, Competition and Consumer Act 2024"
def shortTitle := "Digital Markets, Competition and Consumers Act 2024"

theorem distinctCitations : printedCitation ≠ shortTitle ∧
    sectionStart 116 6 false = .whole competition ∧
    sectionStart 317 0 false = .whole competition := by decide +kernel

theorem subscriptionNotAppointed (n sub : Nat) (lo : 253 ≤ n) (hi : n ≤ 281) :
    sectionStart n sub false = .openQuestion := by
  simp [sectionStart, beq_iff_eq]
  intro _ _
  repeat first | rfl | omega | split

/-! ## Consumer reviews

Section 225(3) and Schedule 20 paragraph 13. Commercial purpose, relevance,
proportionality and misleading presentation are legal or factual inputs.
A publication can concern a review or review information. A service offer
covers doing or facilitating the (1) or (2) activity, excluding (3) alone.
-/

structure Review where
  consumerReview : Bool := true
  purportsGenuine : Bool := false
  genuinelyExperienced : Bool := false
  commissioned : Bool := false
  commissioningApparent : Bool := false
  suppliedForPublication : Bool := false
  commissionsSubmissionOrWriting : Bool := false
  publishesReviewsOrInformation : Bool := false
  misleadingPresentation : Bool := false
  selectiveSuppression : Bool := false
  unequalProminence : Bool := false
  omitsRelevantContext : Bool := false
  necessaryPreventionStepsTaken : Bool := true
  necessaryRemovalStepsTaken : Bool := true
  offersCoveredServiceToTraders : Bool := false
deriving Repr

def fake (r : Review) : Bool :=
  r.consumerReview && r.purportsGenuine && !r.genuinelyExperienced

def concealedIncentive (r : Review) : Bool :=
  r.consumerReview && (r.commissioned || r.commissionsSubmissionOrWriting) && !r.commissioningApparent

def paragraph13 (r : Review) : Bool :=
  ((r.suppliedForPublication || r.commissionsSubmissionOrWriting) &&
    (fake r || concealedIncentive r)) ||
  (r.publishesReviewsOrInformation &&
    (r.misleadingPresentation || r.selectiveSuppression || r.unequalProminence ||
      r.omitsRelevantContext || !r.necessaryPreventionStepsTaken || !r.necessaryRemovalStepsTaken)) ||
  r.offersCoveredServiceToTraders

/-- Individual assessment under ss.225(1), (3)–(4) and 252. The input for
s.225(4)(a) asks whether one or more listed failures are likely to cause the
average consumer to take a transactional decision they would otherwise
not take. An actual change of decision is unnecessary. The commercial
link includes promotion or supply of either trader's product to a consumer
or of a consumer's product to the trader or another person.
The invitation route is separately supplied.
No conclusion on remedies, legacy Part 4A savings or code promotion. -/
structure Practice where
  trader : Bool
  relatesToConsumerPromotionOrSupply : Bool
  likelyToChangeAverageConsumerDecisionDueToListedFailure : Bool := false
  materialInvitationOmission : Bool := false
  otherScheduledPractice : Bool := false
  review : Review := {}
deriving Repr

def prohibited (day : PlainDate) (p : Practice) : Bool :=
  (compare day consumer != .lt) && p.trader && p.relatesToConsumerPromotionOrSupply &&
  (p.likelyToChangeAverageConsumerDecisionDueToListedFailure || p.materialInvitationOmission ||
    p.otherScheduledPractice || paragraph13 p.review)

theorem likelihoodSuffices (day : PlainDate) (p : Practice)
    (afterStart : compare day consumer ≠ .lt) (trader : p.trader = true)
    (link : p.relatesToConsumerPromotionOrSupply = true)
    (likely : p.likelyToChangeAverageConsumerDecisionDueToListedFailure = true) :
    prohibited day p = true := by
  simp [prohibited, afterStart, trader, link, likely]

/-- Description eligibility for the single s.237(7) route only. -/
def listedOffenceDescription (n : Nat) : Bool :=
  decide (1 ≤ n ∧ n ≤ 32) && ![12,13,30].contains n

theorem reviewRouteIndependentOfDecision (day : PlainDate) (p : Practice)
    (afterStart : compare day consumer ≠ .lt) (trader : p.trader = true)
    (link : p.relatesToConsumerPromotionOrSupply = true)
    (listed : paragraph13 p.review = true) :
    prohibited day p = true ∧ listedOffenceDescription 13 = false := by
  constructor
  · simp [prohibited, afterStart, trader, link, listed]
  · decide

theorem removalIndependentlyRequired (r : Review)
    (publishing : r.publishesReviewsOrInformation = true)
    (missing : r.necessaryRemovalStepsTaken = false) : paragraph13 r = true := by
  simp [paragraph13, publishing, missing]

theorem beforeStart (day : PlainDate) (p : Practice) (earlier : compare day consumer = .lt) :
    prohibited day p = false := by
  simp [prohibited, earlier]

def commissionedExample : Practice :=
  { trader := true, relatesToConsumerPromotionOrSupply := true,
    review := { suppliedForPublication := true, commissioned := true,
                purportsGenuine := true, genuinelyExperienced := true } }

/-- Commissioning a submission or the writing itself establishes the
commission even if the reviewer's experience was genuine. -/
theorem hiddenCommission (r : Review) (review : r.consumerReview = true)
    (commissions : r.commissionsSubmissionOrWriting = true)
    (hidden : r.commissioningApparent = false) : paragraph13 r = true := by
  simp [paragraph13, concealedIncentive, review, commissions, hidden]

theorem authenticButUndisclosed :
    paragraph13 { commissionsSubmissionOrWriting := true, genuinelyExperienced := true } = true ∧
    paragraph13 { commissionsSubmissionOrWriting := true, genuinelyExperienced := true,
                  commissioningApparent := true } = false ∧
    fake commissionedExample.review = false ∧
    prohibited consumer commissionedExample = true ∧
    prohibited consumer { commissionedExample with
      review := { commissionedExample.review with commissioningApparent := true } } = false ∧
    prohibited consumer { commissionedExample with trader := false } = false ∧
    listedOffenceDescription 12 = false ∧ listedOffenceDescription 30 = false ∧
    listedOffenceDescription 14 = true := by decide +kernel

/-! ## SI 2026/284 regs.3–4 as amended by SI 2026/1040

The operative day for changes to the transitional rules is different from
the start of the chapter. The relevant referral day for special arrangements
is the earlier of the two prescribed referrals. An application must cover
the relevant provider or arrangements, as appropriate. -/

def changeDay : PlainDate := ⟨2026,9,17,by decide⟩
def formerLimit : PlainDate := ⟨2026,10,5,by decide⟩
def revisedLimit : PlainDate := ⟨2027,1,7,by decide⟩

def referral (provider arrangements : PlainDate) : PlainDate :=
  if compare provider arrangements != .gt then provider else arrangements

structure Application where
  filed : PlainDate
  disposal : Option PlainDate
  ordered : ∀ day, disposal = some day → compare filed day ≠ .gt

/-- Historical text at the selected edition. No disposal means a timely
application is pending. The caller supplies the relevant referral in a case
eligible for regulation 3 or 4. -/
def relevantReferral (edition referred : PlainDate) (app : Option Application) : Bool :=
  let limit := if compare edition changeDay == .lt then formerLimit else revisedLimit
  (compare adr referred != .gt && compare referred edition != .gt) &&
    match app with
    | none => compare referred limit != .gt
    | some a =>
      if compare a.filed limit == .lt && compare a.filed edition != .gt then
        a.disposal.all fun day => compare referred day != .gt
      else compare referred limit != .gt

theorem extendedWindow :
    relevantReferral ⟨2026,12,11,by decide⟩ ⟨2026,11,4,by decide⟩ none = true ∧
    relevantReferral ⟨2027,1,8,by decide⟩ ⟨2027,1,8,by decide⟩
      (some ⟨revisedLimit, none, by simp⟩) = false ∧
    relevantReferral ⟨2027,1,8,by decide⟩ ⟨2027,1,8,by decide⟩
      (some ⟨⟨2027,1,6,by decide⟩, none, by simp⟩) = true ∧
    referral ⟨2026,11,4,by decide⟩ ⟨2026,4,7,by decide⟩ = ⟨2026,4,7,by decide⟩ := by
  decide +kernel

end UKLaw.Legislation.DigitalMarkets2024
