import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

/-!
Financial Services and Markets Act 2023. Historical commencement for the
reviewed addresses and selected duties in Schedule 11 on central counterparty
resolution. Bank and Treasury findings and exercises of discretion are inputs.
Passing a collection of gates below never grants a power.
-/
namespace UKLaw.Legislation.FinancialMarkets2023

open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.PrimaryCommencement

def assent : PlainDate := ⟨2023,6,29,by decide +kernel⟩
def july : PlainDate := ⟨2023,7,11,by decide +kernel⟩
def august : PlainDate := ⟨2023,8,29,by decide +kernel⟩
def december : PlainDate := ⟨2023,12,14,by decide +kernel⟩
def yearEnd : PlainDate := ⟨2023,12,31,by decide +kernel⟩
def january : PlainDate := ⟨2024,1,1,by decide +kernel⟩
def promotion : PlainDate := ⟨2024,2,7,by decide +kernel⟩
def panels : PlainDate := ⟨2024,8,1,by decide +kernel⟩
def trading : PlainDate := ⟨2024,10,29,by decide +kernel⟩
def sandbox : PlainDate := ⟨2024,12,17,by decide +kernel⟩
def tradingRest : PlainDate := ⟨2024,12,31,by decide +kernel⟩
def targets : PlainDate := ⟨2025,1,1,by decide +kernel⟩
def recommendation : PlainDate := ⟨2025,2,1,by decide +kernel⟩
def november : PlainDate := ⟨2025,11,26,by decide +kernel⟩
def laterTrading : PlainDate := ⟨2026,7,6,by decide +kernel⟩
def laterSandbox : PlainDate := ⟨2026,11,19,by decide +kernel⟩

theorem twoMonths :
    readTiming .parliamentAct assent .commencement (.monthsFromAssent 2) =
      .dated .commencement august := by decide +kernel

/-- Only reviewed addresses in the open ledger. Zero means the parent.
    Section 50(7)(g) has mixed effect. Later additions to 17(3) are separate. -/
inductive Address
  | sectionOf (n sub : Nat) (mixed7g : Bool)
  | scheduleOf (n para sub : Nat)
  | insertion17 (later : Bool)
deriving Repr, DecidableEq

inductive Clock
  | exact (day : PlainDate)
  | upper (day : PlainDate)
  | reserved
deriving Repr, DecidableEq

/-- SI 2023/779 reg.4(ddd), then SI 2023/1382 reg.8(b). -/
def central (p sub : Nat) : Clock :=
  if p == 0 then .upper yearEnd
  else if [16,20,75,76,78,85,87,154,165].contains p then .exact august
  else if [3,13,22,25,32].contains p then
    if sub == 0 then .upper yearEnd
    else if (p == 3 && 9 ≤ sub && sub ≤ 11) || (p == 13 && 5 ≤ sub && sub ≤ 7) ||
        (p == 22 && 10 ≤ sub && sub ≤ 12) || (p == 25 && [2,3,5,8].contains sub) ||
        (p == 32 && 3 ≤ sub && sub ≤ 5) then .exact august
    else .exact yearEnd
  else if p ≤ 165 then .exact yearEnd else .reserved

def transitional (p : Nat) : Clock :=
  if [5,6,9,13,14,15,16].contains p || (28 ≤ p && p ≤ 43) || (52 ≤ p && p ≤ 72) then .exact august
  else if p == 51 then .exact assent
  else if p == 4 then .exact december
  else if p == 26 then .exact trading
  else if p == 17 then .upper tradingRest
  else if p == 3 then .exact november
  else if [47,48].contains p then .exact laterTrading
  else .reserved

def timing : Address → Clock
  | .sectionOf n sub mixed7g =>
    if (n == 1 && [2,4,5,6].contains sub) || (n == 2 && [2,3].contains sub) ||
        [3,7].contains n then .exact july
    else if [4,5,6,8,11,13,14,15,16,17,18,19,23,25,26,28,29,30,31,32,34,35,36,37,38,
             39,40,44,45,47,53,59,63,65,66,67,68,69,73,75,76,79].contains n then .exact august
    else if n == 9 then if sub == 6 then .exact august else .upper january
    else if n == 20 then if sub == 5 then .exact promotion else .upper promotion
    else if n == 27 then .upper targets
    else if n == 43 then if sub == 1 then .exact august else .upper panels
    else if n == 48 then .upper recommendation
    else if n == 50 then if sub == 0 || mixed7g then .upper panels else .exact january
    else if n == 57 then .upper yearEnd
    else .reserved
  | .scheduleOf n p sub =>
    if n == 11 then central p sub
    else if n == 2 then transitional p
    else if [3,4,6,8,9,12,13,14].contains n then .exact august
    else if n == 5 then if p == 5 then .exact promotion else .upper promotion
    else if n == 7 then
      if [0,1,3].contains p then .upper targets
      else if p == 7 then .upper panels
      else if [4,5,6,9,10,11,12,13].contains p then .exact august
      else .reserved
    else .reserved
  | .insertion17 later => .exact (if later then laterSandbox else sandbox)

/-- Section 85. The ledger contains no new NI findings on Schedule 14. -/
def result (day : PlainDate) (ni : Bool) (a : Address) : StartReading :=
  if ni && (match a with | .sectionOf n _ _ => [73,74].contains n | _ => false) then .outsidePublishedExtent
  else match timing a with
    | .exact d => readStart day .insidePublishedExtent [d] []
    | .upper d => readStart day .insidePublishedExtent [] [d]
    | .reserved => .noWholeAuthorityLocated

namespace Resolution

/-- SI 2023/1382 reg.14. A prior Chapter 3 instrument commencing this resolution
    triggers a disapplication of para.162 and preserves the specified route for
    further steps already permitted under the Banking Act 2009. -/
def priorResolution (chapter3Start : Option PlainDate) : Bool :=
  chapter3Start.any (fun d => compare d yearEnd == .lt)

def paragraph162Disapplied (start : Option PlainDate) (sameResolutionOrRelatedClearingAction : Bool) :=
  priorResolution start && sameResolutionOrRelatedClearingAction

def oldRoutePreserved (start : Option PlainDate) (connected permittedByPart1 : Bool) :=
  priorResolution start && connected && permittedByPart1

theorem savingDoesNotCreatePower (start : Option PlainDate) (connected : Bool) :
    oldRoutePreserved start connected false = false := by simp [oldRoutePreserved]

inductive Guarantee
  | bankLiquidityFacilities | newlyIssuedLiabilities | otherOrNone
deriving DecidableEq, Repr

/-- Paragraph 17. All assessments are the Bank's. Assets and liabilities
    use the same monetary unit. Counterfactuals in sub-paras (7) and (8) are
    distinct, and the latter requires *both* conditions but for assistance. -/
structure Assessment where
  assets : Nat
  liabilities : Nat
  recognitionFailureOrLikely : Bool := false
  cannotPayAsDue : Bool := false
  nearFutureABC : Bool := false
  extraordinarySupportRequired : Bool := false
  remedySeriousDisturbance : Bool := false
  preserveStability : Bool := false
  guarantee : Guarantee := .otherOrNone
  butForCriticalWithdrawalOrRisk : Bool := false
  choosesToTreatAsFailing : Bool := false
  bothButForTreasuryAid : Bool := false
  bothButForBankAidExcludingUsualMarketTerms : Bool := false
  recoveryNotReasonablyLikely : Bool := false
  recoveryMightHarmStability : Bool := false
  necessaryInPublicInterestForObjective : Bool := false
  windingUpWorseForAnObjective : Bool := false
deriving Repr

def exceptedGuarantee (f : Assessment) :=
  f.remedySeriousDisturbance && f.preserveStability && f.guarantee != .otherOrNone

def assisted (f : Assessment) := f.bothButForTreasuryAid || f.bothButForBankAidExcludingUsualMarketTerms

def condition1 (f : Assessment) :=
  assisted f || f.recognitionFailureOrLikely || decide (f.assets < f.liabilities) ||
  f.cannotPayAsDue || f.nearFutureABC || (f.extraordinarySupportRequired && !exceptedGuarantee f) ||
  (f.butForCriticalWithdrawalOrRisk && f.choosesToTreatAsFailing)

def condition2a (f : Assessment) := assisted f || f.recoveryNotReasonablyLikely
def condition2 (f : Assessment) := condition2a f || f.recoveryMightHarmStability

def general (f : Assessment) :=
  condition1 f && condition2 f && f.necessaryInPublicInterestForObjective &&
    f.windingUpWorseForAnObjective

theorem mandatoryDeeming (f : Assessment) (aid : assisted f = true) :
    condition1 f = true ∧ condition2a f = true ∧
    general f = (f.necessaryInPublicInterestForObjective && f.windingUpWorseForAnObjective) := by
  simp [general,condition1,condition2,condition2a,aid]

theorem balanceSheetIndependent (f : Assessment) (loss : f.assets < f.liabilities) :
    condition1 f = true := by simp [condition1,loss]

theorem withdrawalIsDiscretionary (f : Assessment) (no : f.choosesToTreatAsFailing = false) :
    condition1 {f with butForCriticalWithdrawalOrRisk := true} = condition1 f := by
  simp [condition1,assisted,exceptedGuarantee,no]

/-- Findings for paras.15–18, including consultation before determining
    conditions 2 to 4. Objectives are balanced without statutory priority. -/
structure Process where
  weighedAllObjectives : Bool
  consideredCode : Bool
  fcaBefore : Bool
  treasuryBefore : Bool
  praAuthorised : Bool
  praBefore : Bool
  groupMember : Bool
  consideredMinimisingGroupImpact : Bool
  consideredOverseasStability : Bool
deriving Repr

def consultations (p : Process) :=
  p.fcaBefore && p.treasuryBefore && (!p.praAuthorised || p.praBefore)

def procedure (p : Process) :=
  p.weighedAllObjectives && p.consideredCode && consultations p &&
  (!p.groupMember || (p.consideredMinimisingGroupImpact && p.consideredOverseasStability))

theorem authorisedRequiresPRA (p : Process) (h : procedure p = true)
    (auth : p.praAuthorised = true) : p.praBefore = true := by
  simp [procedure,consultations,auth] at h
  grind

/-- Paragraph 19 has its own narrower trigger. Receipt of qualifying Treasury
    notification is independent of the para.17(8) assistance counterfactual. -/
inductive Power
  | sale27 | bridge29 | ownership30 | otherStabilisation
deriving Repr, DecidableEq

structure Notification where
  treasuryNotifiedAidAgainstSeriousUKThreat : Bool
  treasuryRecommendationNecessaryForPublicInterest : Bool
  bankConsidersAppropriate : Bool
deriving Repr

def additional (option : Power) (a : Notification) :=
  option == .otherStabilisation || !a.treasuryNotifiedAidAgainstSeriousUKThreat ||
  (a.treasuryRecommendationNecessaryForPublicInterest && a.bankConsidersAppropriate)

theorem noRecommendation (option : Power) (h : option ≠ .otherStabilisation) (appropriate : Bool) :
    additional option ⟨true,false,appropriate⟩ = false := by
  cases option <;> simp_all [additional]

inductive Recipient
  | bank | whollyOwnedBankOrTreasuryCompany | treasuryNominee | other
deriving Repr, DecidableEq

/-- Paragraph 21, only for subsequent exercise of a relevant paras.27–38
    power. The two restrictions accumulate if both triggers are present. -/
def repeatUse (previousSale residualCCP : Bool) (priorTransfer : Option Recipient) :=
  (!previousSale || residualCCP) && priorTransfer != some .other

/-- Paragraphs 22–24. The statutory attachments include an as-at balance
    sheet, financial report, asset analysis and estimate, priority-classified
    liabilities and class-level liquidation recoveries. -/
structure Valuation where
  valuedBefore : Bool
  provisionalByBank : Bool
  urgencyJudgedAppropriate : Bool
  independentAppointee : Bool
  prudent : Bool
  disregardsNonordinaryFutureAid : Bool
  potentialInterestAndFeesConsidered : Bool
  followsRelevantMethodology : Bool
  makesAdditionalLossProvision : Bool
  allAttachments : Bool
  reasonableAttachments : Bool
deriving Repr

def valuation (v : Valuation) :=
  v.valuedBefore && v.prudent && v.disregardsNonordinaryFutureAid &&
  v.potentialInterestAndFeesConsidered && v.followsRelevantMethodology &&
  (if v.provisionalByBank then
    v.urgencyJudgedAppropriate && v.makesAdditionalLossProvision &&
      (v.allAttachments || v.reasonableAttachments)
   else v.independentAppointee && v.allAttachments)

def mustArrangeFullPromptly (provisionalBeforeExercise powerExercised : Bool) :=
  provisionalBeforeExercise && powerExercised

def fullFollowUp (v : Valuation) : Bool :=
  v.independentAppointee && v.prudent && v.disregardsNonordinaryFutureAid &&
  v.potentialInterestAndFeesConsidered && v.followsRelevantMethodology && v.allAttachments

def checkedGates (f : Assessment) (p : Process) (option : Power) (a : Notification) (v : Valuation) :=
  general f && procedure p && additional option a && valuation v

theorem separateCondition (f : Assessment) (p : Process) (option : Power)
    (a : Notification) (v : Valuation) (h : checkedGates f p option a v = true) :
    general f = true ∧ additional option a = true ∧ valuation v = true := by
  simp only [checkedGates,Bool.and_eq_true] at h
  exact ⟨h.1.1.1,h.1.2,h.2⟩

theorem urgencyDoesNotWaiveValuation (v : Valuation) (h : valuation v = true) :
    v.valuedBefore = true := by
  simp only [valuation,Bool.and_eq_true] at h
  exact h.1.1.1.1.1

theorem provisionalRequiresFollowUp (v : Valuation) (h : valuation v = true)
    (provisional : v.provisionalByBank = true) :
    v.urgencyJudgedAppropriate = true ∧ v.makesAdditionalLossProvision = true ∧
      mustArrangeFullPromptly (v.provisionalByBank && v.valuedBefore) true = true := by
  have before := urgencyDoesNotWaiveValuation v h
  simp [valuation,provisional] at h
  simp [mustArrangeFullPromptly,provisional,before]
  grind

end Resolution
end UKLaw.Legislation.FinancialMarkets2023
