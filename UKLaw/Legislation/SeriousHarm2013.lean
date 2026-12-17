import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Judgments.Authority

namespace UKLaw.Legislation.SeriousHarm2013

open Std.Time Judgments
open Interpretation.AppointedCommencement (Territory)

/- Defamation Act 2013 s. 1. This is a necessary threshold only.
   Defamatory meaning, defences, procedure and damages remain separate. -/
def royalAssent : PlainDate := ⟨2013, 4, 25, by decide +kernel⟩
def commencement : PlainDate := ⟨2014, 1, 1, by decide +kernel⟩
def handedDown : PlainDate := ⟨2019, 6, 12, by decide +kernel⟩
def edition : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

/-- Only the impact principle in Lachaux [2019] UKSC 27, paras 12–14,
    20–21. A later court needs findings about relevance and displacement. -/
def impactHolding : Decision := ⟨.supremeCourt (.ordinaryAppeal .englandAndWales), handedDown, .ratio⟩

/-- Paragraph 26 disposes of the publishers' appeals on their facts. -/
def disposal : Decision := { impactHolding with proposition := .dispositionOnly }

def extendsTo : Territory → Bool
  | .england | .wales => true
  | .scotland | .northernIreland => false

/-- Bounds for the legal accrual date. A single day has equal endpoints.
    Section 16(4) concerns accrual, distinct from filing or later evidence
    of seriousness (Lachaux para 18). The caller establishes the bounds. -/
structure Accrual where
  earliest : PlainDate
  latest : PlainDate
deriving DecidableEq, Repr

inductive Scope where
  | inScope | outsideExtent | savedEarlierCause
  | needsTerritory | needsAccrual | beyondEdition
deriving DecidableEq, Repr

def scope (territory : Option Territory) (accrual : Option Accrual) : Scope :=
  match territory with
  | none => .needsTerritory
  | some area =>
    if !extendsTo area then .outsideExtent else
    match accrual with
    | none => .needsAccrual
    | some a =>
      if (compare a.latest a.earliest).isLT then .needsAccrual
      else if (compare a.latest commencement).isLT then .savedEarlierCause
      else if (compare a.earliest commencement).isLT then .needsAccrual
      else if (compare a.latest edition).isGT then .beyondEdition
      else .inScope

/-- These are kinds of material, never weights or a sufficiency formula.
    Paragraphs 21 and 25 allow contextual inference and readers who did not
    previously know the claimant. Paragraphs 23–24 distinguish repetition
    and harm from earlier publications of the same matter by others. -/
inductive Material where
  | gravityOfWords
  | scaleOfPublication
  | knownReaderReached
  | probableReachToOthers
  | evidenceFromReaders
  | otherImpactFacts
  | earlierSameMatterHarmByOthers
  | reportingAnotherAllegation
  | specialDamageAlone
deriving DecidableEq, Repr

/-- The gravity of the words can be important alongside evidence of
    impact. It does not by itself supply the missing factual context. -/
def Material.suppliesImpactContext : Material → Bool
  | .gravityOfWords | .earlierSameMatterHarmByOthers
  | .reportingAnotherAllegation | .specialDamageAlone => false
  | _ => true

/-- For a body trading for profit, assess each financial consequence
    together with its own causal link through the harm to reputation from
    this publication. Serious financial loss measures seriousness here
    (s. 1(2), Lachaux paras 15, 19). Unrelated losses cannot be aggregated. -/
structure Loss where
  seriousFinancialLoss : Finding
  attributableThroughReputation : Finding
deriving DecidableEq, Repr

def Loss.qualifies (loss : Loss) : Finding :=
  loss.seriousFinancialLoss.and loss.attributableThroughReputation

/-- The caller supplies findings of fact. The second branch in each pair
    concerns probable future consequences, beyond mere possibility. For
    an ordinary claimant the impact is serious reputational harm caused by
    the particular publication. For a trading body it is the linked loss. -/
inductive Claimant where
  | ordinary (historic probable : Finding)
  | bodyTradingForProfit (historic probable : Loss)
  | unclassified
deriving DecidableEq, Repr

def Claimant.impact : Claimant → Finding
  | .ordinary historic probable => historic.or probable
  | .bodyTradingForProfit historic probable => historic.qualifies.or probable.qualifies
  | .unclassified => .unverified

structure Record where
  communicatedToThirdParty : Finding
  material : List Material
  findings : Claimant
deriving DecidableEq, Repr

/-- A missing factual basis leaves the issue unresolved. Presence of
    contextual material still requires an assessment of the consequences.
    The burden of establishing serious harm lies with the claimant. -/
def threshold (r : Record) : Finding :=
  r.communicatedToThirdParty.and
    (if r.material.any Material.suppliesImpactContext then r.findings.impact else .unverified)

def assess (territory : Option Territory) (accrual : Option Accrual) (r : Record) : Scope × Option Finding :=
  let applicable := scope territory accrual
  (applicable, if applicable == .inScope then some (threshold r) else none)

theorem sameRuleAcrossEnglandAndWales (accrual : Option Accrual) (r : Record) :
    assess (some .england) accrual r = assess (some .wales) accrual r := rfl

theorem priorCauseIsSaved (a : Accrual) (r : Record)
    (ordered : compare a.latest a.earliest ≠ .lt) (earlier : compare a.latest commencement = .lt) :
    assess (some .england) (some a) r = (.savedEarlierCause, none) := by
  simp [assess, scope, extendsTo, Ordering.isLT, earlier]

theorem thresholdRequiresContextAndFinding (r : Record) :
    threshold r = .established ↔ r.communicatedToThirdParty = .established ∧
      r.material.any Material.suppliesImpactContext = true ∧ r.findings.impact = .established := by
  unfold threshold
  cases r.communicatedToThirdParty <;> cases r.material.any Material.suppliesImpactContext <;>
    cases r.findings.impact <;> decide

theorem gravityAloneCannotEstablishImpact (claimant : Claimant) :
    threshold ⟨.established, [.gravityOfWords], claimant⟩ = .unverified := rfl

theorem noCommunicationFailsThreshold (materials : List Material) (claimant : Claimant) :
    threshold ⟨.ruledOut, materials, claimant⟩ = .ruledOut := by
  unfold threshold
  split <;> rfl

theorem earlierDamageCannotChangeAssessment (r : Record) :
    threshold {r with material := .earlierSameMatterHarmByOthers :: r.material} = threshold r := by
  simp [threshold, Material.suppliesImpactContext]

theorem tradingBodyNeedsLinkedSeriousLoss (past future : Loss) :
    (Claimant.bodyTradingForProfit past future).impact = .established ↔
       (past.seriousFinancialLoss = .established ∧ past.attributableThroughReputation = .established) ∨
       (future.seriousFinancialLoss = .established ∧ future.attributableThroughReputation = .established) := by
  rcases past with ⟨p, cp⟩
  rcases future with ⟨f, cf⟩
  cases p <;> cases cp <;> cases f <;> cases cf <;> decide

theorem probableFutureHarmCanSuffice (material : List Material)
    (basis : material.any Material.suppliesImpactContext = true) :
    threshold ⟨.established, material, .ordinary .ruledOut .established⟩ = .established := by
  simp [threshold, basis, Claimant.impact, Finding.and, Finding.or]

/-- A record of this particular preliminary issue. The judicial finding
    is independent of the four considerations in para 21. They do not
    imply the same result for a different publication. -/
structure AppealRecord where
  accrual : Accrual
  material : List Material
  thirdParty : Finding
  judgeFoundHistoricSeriousHarm : Finding
  courtOfAppealUpheldFinding : Finding
  supremeCourtEndorsedCourtOfAppealAnalysis : Finding
  supremeCourtAcceptedInference : Finding
  challengesRejected : Finding
deriving DecidableEq, Repr

/- England represents the common England and Wales rule in this check.
   The preceding equality avoids assigning a particular reader's location. -/
def AppealRecord.issue (r : AppealRecord) : Scope × Option Finding :=
  assess (some .england) (some r.accrual)
    ⟨r.thirdParty, r.material, .ordinary r.judgeFoundHistoricSeriousHarm .unverified⟩

/-- Check the support for the recorded dismissal, given the adjudicated
    facts and the rejection of the challenges. A failed check gives no
    alternative appellate outcome. -/
def AppealRecord.supportsDismissal (r : AppealRecord) : Bool :=
  r.issue == (.inScope, some .established) &&
  r.supremeCourtAcceptedInference == .established && r.challengesRejected == .established

/-- The judgment reports months, so use the entire interval for the
    libel publications in para 2. Para 18 explains ordinary accrual on
    communication for libel. This is solely a s. 16(4) comparison. -/
def lachaux : AppealRecord := {
  accrual := ⟨⟨2014, 1, 1, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩⟩
  material := [.scaleOfPublication, .knownReaderReached, .probableReachToOthers, .gravityOfWords]
  thirdParty := .established
  judgeFoundHistoricSeriousHarm := .established
  courtOfAppealUpheldFinding := .established
  supremeCourtEndorsedCourtOfAppealAnalysis := .ruledOut
  supremeCourtAcceptedInference := .established
  challengesRejected := .established
}

theorem contextualInferenceInLachaux :
    lachaux.issue = (.inScope, some .established) ∧
    !lachaux.material.contains .evidenceFromReaders = true ∧
    lachaux.supportsDismissal = true := by decide +kernel

theorem resultSurvivesChangeOfReasoning :
    lachaux.courtOfAppealUpheldFinding = .established ∧
    lachaux.supremeCourtEndorsedCourtOfAppealAnalysis = .ruledOut ∧
    lachaux.supportsDismissal = true := by decide +kernel

theorem sameFactorsWithoutTheFindingAreInsufficient :
    ({ lachaux with judgeFoundHistoricSeriousHarm := .unverified } : AppealRecord).issue =
      (.inScope, some .unverified) := by decide +kernel

end UKLaw.Legislation.SeriousHarm2013
