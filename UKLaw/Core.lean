import Std.Time.Date.PlainDate

namespace UKLaw

open Std.Time

/-- Local civil time for the territory in the question. A date without a time does not establish
    an instant unless the applicable commencement rule supplies one. -/
structure CivilInstant where
  day : PlainDate
  secondOfDay : Fin 86400
deriving DecidableEq, Repr

def CivilInstant.beginningOfDay (day : PlainDate) : CivilInstant := ⟨day, 0⟩

instance : Ord CivilInstant where
  compare := compareLex (compareOn CivilInstant.day) (compareOn (·.secondOfDay.val))

inductive LegislativeKind where
  | parliamentAct
  | ukSubordinateLegislation
  | scottishParliamentAct
  | scottishInstrument
  | welshAct
  | welshInstrument
  | welshPrimaryUnder1978
  | northernIrelandAct
  | northernIrelandInstrument
deriving DecidableEq, Repr

/-- Reviewed findings may establish a fact, establish the opposite, or leave it unresolved. -/
inductive Finding where
  | established
  | ruledOut
  | unverified
deriving DecidableEq, Repr

def Finding.or (left right : Finding) : Finding :=
  match left, right with
  | .established, _ | _, .established => .established
  | .ruledOut, .ruledOut => .ruledOut
  | _, _ => .unverified

def Finding.and (left right : Finding) : Finding :=
  match left, right with
  | .ruledOut, _ | _, .ruledOut => .ruledOut
  | .established, .established => .established
  | _, _ => .unverified

inductive EvidenceNeeded where
  | enactmentDate
  | legislativeIdentity
  | instrumentAuthority
  | instrumentForm
  | instrumentMakingTime
  | legislativeMaker
  | fisheriesSubject
  | commencementText
  | appointment
  | earlierCommencement
  | preparatoryNecessity
  | implementingRegulations
  | draftLaying
  | hospitalIdentity
  | applicableRegime
  | territorialExtent
  | territorialApplication
  | conflictingRules
  | contraryIntention
  | endingDate
  | repeal
  | replacement
  | predecessorAuthority
  | successorAuthority
  | accruedMatter
  | referenceContext
  | subjectMatter
  | consistencyWithSubstitution
  | subsequentMatter
  | previouslyInForce
  | previousCrownApplication
  | penaltyMitigation
  | documentDate
  | anniversaryDate
  | earlierDissolution
  | noticeUnderSection78
  | scheduledMonument
  | noticeStartDay
  | listingConclusion
  | requestForNotice
  | proceedingsCommencement
  | connectionToArbitration
  | transitionalRegulations
  | appealProvision
deriving DecidableEq, Repr

/-- An assessment concerns only the cited rule. Displacement and missing facts have no
    implication about whether a different rule produces the same legal outcome. -/
inductive Assessment (α : Type) where
  | established (result : α)
  | outsideRule
  | displaced
  | needsEvidence (fact : EvidenceNeeded)
deriving DecidableEq, Repr

def Assessment.map (f : α → β) : Assessment α → Assessment β
  | .established result => .established (f result)
  | .outsideRule => .outsideRule
  | .displaced => .displaced
  | .needsEvidence fact => .needsEvidence fact

def Assessment.andThen (assessment : Assessment α) (next : α → Assessment β) : Assessment β :=
  match assessment with
  | .established result => next result
  | .outsideRule => .outsideRule
  | .displaced => .displaced
  | .needsEvidence fact => .needsEvidence fact

end UKLaw
