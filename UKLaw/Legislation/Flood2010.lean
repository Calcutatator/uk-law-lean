import UKLaw.Core

/-! Flood and Water Management Act 2010 ss.1–2 and the incorporated
Water Industry Act 1991 s.219 definition. The factual findings concern
one occurrence. The dates describe initial commencement and do not
establish continuing force in a particular case. -/
namespace UKLaw.Legislation.Flood2010

open Std.Time

def negate : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- SI 2010/2169 arts.3(2)(a)–(b), 4 and Schedule.
Whether an early use was required for s.4(2)(f) is a separate premise. -/
def commenced (day : PlainDate) (englandOrWales forPower : Finding) : Finding :=
  if compare day ⟨2010, 9, 1, by decide⟩ = .lt then .ruledOut
  else if compare day ⟨2010, 10, 1, by decide⟩ = .lt then englandOrWales.and forPower
  else englandOrWales

/-- The non-exhaustive accessories list and the additional restriction
on electronic communications apparatus in s.219(1). The 'otherwise
qualifies' premise includes any allowable basis beyond the listed examples. -/
def accessory (otherwiseQualifies communications close exclusive : Finding) :=
  otherwiseQualifies.and ((negate communications).or (close.and exclusive))

theorem communications_need_both (ordinary near only : Finding)
    (h : accessory ordinary .established near only = .established) :
    near = .established ∧ only = .established := by
  cases near <;> cases only <;> cases ordinary <;> first | rfl | decide | contradiction

/-- The undertaker or licensee and vesting findings concern the relevant
pipe. The tunnel or conduit must serve or be intended to serve as that
pipe. An accessory is evaluated in relation to that same pipe. -/
structure MainFacts where
  ordinaryContext : Finding
  pipe : Finding
  tunnelOrConduit : Finding
  accessoryOfPipe : Finding
  vestedElsewhere : Finding
  undertakerOrLicenseeUse : Finding
  generalSupplyPurpose : Finding
deriving Repr, DecidableEq

def waterMain (m : MainFacts) : Finding :=
  match m.ordinaryContext with
  | .established =>
    (((m.pipe.or m.tunnelOrConduit).or m.accessoryOfPipe).and (negate m.vestedElsewhere)).and
      (m.undertakerOrLicenseeUse.and m.generalSupplyPurpose)
  | _ => .unverified

theorem private_vesting (m : MainFacts) (ctx : m.ordinaryContext = .established)
    (alien : m.vestedElsewhere = .established) : waterMain m = .ruledOut := by
  simp [waterMain, ctx, alien, negate]
  cases (m.pipe.or m.tunnelOrConduit).or m.accessoryOfPipe <;> rfl

/-- In s.1(2) the last *two* causes are printed with label (e).
Classification by position avoids losing either entry. -/
inductive Cause
  | heavyRain | river | dam | tide | groundwater | otherOrCombined
deriving DecidableEq, Repr

def printedLabel : Cause → String
  | .heavyRain => "a" | .river => "b" | .dam => "c" | .tide => "d"
  | .groundwater | .otherOrCombined => "e"

structure Event where
  landNormallyDry : Finding
  becomesCovered : Finding
  cause : Cause
  sewerSource : Finding
  increasedPrecipitationContributed : Finding
  causalBurst : Finding
  main : MainFacts
deriving Repr, DecidableEq

def exclusion (sewer precipitation burstMain : Finding) : Finding :=
  (sewer.and (negate precipitation)).or burstMain

/-- 'Includes' is sufficient, not exhaustive. Failure of the land test
alone leaves classification open. A confirmed s.1(3) exclusion controls. -/
def classify (land excluded : Finding) : Finding :=
  match excluded, land with
  | .established, _ => .ruledOut
  | .ruledOut, .established => .established
  | _, _ => .unverified

def flood (e : Event) : Finding :=
  classify (e.landNormallyDry.and e.becomesCovered)
    (exclusion e.sewerSource e.increasedPrecipitationContributed
               (e.causalBurst.and (waterMain e.main)))

theorem cause_label_irrelevant (e : Event) (a b : Cause) :
    flood {e with cause := a} = flood {e with cause := b} := rfl

theorem burst_excludes (e : Event) (b : e.causalBurst = .established)
    (m : waterMain e.main = .established) : flood e = .ruledOut := by
  unfold flood exclusion
  rw [b, m]
  cases e.sewerSource <;> cases e.increasedPrecipitationContributed <;> rfl

theorem increased_volume_exception (sewer : Finding) (land : Finding) :
    classify land (exclusion sewer .established .ruledOut) = classify land .ruledOut := by
  cases sewer <;> rfl

theorem unknown_sewer_cause (e : Event) (s : e.sewerSource = .established)
    (p : e.increasedPrecipitationContributed = .unverified) (b : e.causalBurst = .ruledOut) :
    flood e = .unverified := by
  unfold flood
  rw [s, p, b]
  rfl

theorem inclusive_only : classify .ruledOut .ruledOut = .unverified := rfl

def coastalErosion (erosion ofEnglishOrWelshCoast : Finding) :=
  erosion.and ofEnglishOrWelshCoast

/-- Minimum considerations for an assessment under s.2(4). Additional
consequences can be required. No numerical product is prescribed here. -/
structure Assessment where
  probabilityCombinedWithConsequences : Finding
  health : Finding
  socialAndEconomicWelfare : Finding
  infrastructure : Finding
  environmentIncludingHeritage : Finding
deriving Repr, DecidableEq

def risk (occurrence : Finding) (a : Assessment) :=
  occurrence.and a.probabilityCombinedWithConsequences

def namedConsiderations (a : Assessment) :=
  (a.health.and a.socialAndEconomicWelfare).and (a.infrastructure.and a.environmentIncludingHeritage)

theorem heritage_matters (a : Assessment) (h : a.environmentIncludingHeritage = .ruledOut) :
    namedConsiderations a = .ruledOut := by
  unfold namedConsiderations
  rw [h]
  cases a.infrastructure <;> cases a.health <;> cases a.socialAndEconomicWelfare <;> rfl

end UKLaw.Legislation.Flood2010
