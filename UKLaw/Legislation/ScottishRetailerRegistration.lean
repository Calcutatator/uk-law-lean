import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.ScottishRetailerRegistration

open Std.Time UKLaw.Interpretation.AppointedCommencement

def registrationStart : PlainDate := ⟨2026, 10, 29, by decide +kernel⟩
def delayedStart : PlainDate := ⟨2027, 4, 29, by decide +kernel⟩

def delayedProvisions : List String :=
  ["schedule/9/paragraph/15/a", "schedule/9/paragraph/15/b", "schedule/9/paragraph/15/d"]

def octoberScope : Provisions := ⟨["section/69", "schedule/9"], delayedProvisions⟩
def aprilScope : Provisions := ⟨delayedProvisions, []⟩

inductive AppointmentReading where
  | onAppointedDay (day : PlainDate)
  | immediatelyAfterAlignmentOn (day : PlainDate)
  | startsInStages
  | outsideAppointment
deriving DecidableEq, Repr

/-- Regulation 2 appoints a later day for three subparagraphs. For the October
    stage the coming into force of section 68 and schedule 8 occurs first. -/
def appointment (path : String) : AppointmentReading :=
  if aprilScope.coverage path == .entire then .onAppointedDay delayedStart
  else match octoberScope.coverage path with
  | .entire => .immediatelyAfterAlignmentOn registrationStart
  | .part => .startsInStages
  | .outside => .outsideAppointment

def commencedOn (asOf : PlainDate) (path : String) (alignmentHadTakenEffect : Finding) : Finding :=
  match appointment path with
  | .onAppointedDay day => if compare asOf day == .lt then .ruledOut else .established
  | .immediatelyAfterAlignmentOn day => if compare asOf day == .lt then .ruledOut else alignmentHadTakenEffect
  | .startsInStages | .outsideAppointment => .unverified

/-- Regulation 3(1) treats a still-pending application under the old section
    15 as an application under the amended section. -/
def pendingApplicationCarriedOver (asOf : PlainDate) (applicationMade : Option PlainDate)
    (underFormerSection15 pendingAtCutoff : Finding) : Finding :=
  if compare asOf registrationStart == .lt then .ruledOut
  else match applicationMade with
  | none => .unverified
  | some day =>
    if compare day registrationStart == .lt then underFormerSection15.and pendingAtCutoff else .ruledOut

def referencesIncludingLegacyOrders : List String :=
  ["section/11/3/b", "section/14/2", "section/16/1/b", "section/16/4", "section/16/5",
   "section/17/1", "section/17/3", "section/20/4"]

inductive LegacyOrderRule where
  | inclusiveBanningOrderReference (address : String)
  | formerAncillaryOrderRule
  | formerNoticeRule
  | formerDefinitionForSavings
deriving DecidableEq, Repr

/-- Regulation 3(2)–(6)(b). The inputs identify an order made under the old
    section 15 before the cutoff which has effect in the case. -/
def legacyOrderSaving (asOf : PlainDate) (oldOrderInEffect : Finding) (rule : LegacyOrderRule) : Finding :=
  if compare asOf registrationStart == .lt then .ruledOut
  else match rule with
  | .inclusiveBanningOrderReference provision =>
    if referencesIncludingLegacyOrders.contains provision then oldOrderInEffect else .ruledOut
  | .formerAncillaryOrderRule | .formerNoticeRule | .formerDefinitionForSavings => oldOrderInEffect

/-- Regulation 3(6)(a) and (7) keep the former business definition for section
    20(1) through the day before the deferred amendment starts. -/
def formerBusinessDefinitionForSection20 (asOf : PlainDate) : Bool :=
  compare asOf registrationStart != .lt && compare asOf delayedStart == .lt

/-- Section 20(1) of the 2010 Act under the reviewed Scottish transition.
    The business findings use the definitions applicable to their respective rules. -/
def unregisteredBusinessUnderSection20 (asOf : PlainDate)
    (registered tobaccoOrVapingBusiness registrableBusiness : Finding) : Finding :=
  if compare asOf registrationStart == .lt then .unverified
  else registered.not.and
    (if formerBusinessDefinitionForSection20 asOf then tobaccoOrVapingBusiness else registrableBusiness)

theorem stagingFollowsTheActualSubparagraphs :
    appointment "schedule/9/paragraph/15" = .startsInStages ∧
    appointment "schedule/9/paragraph/15/a" = .onAppointedDay delayedStart ∧
    appointment "schedule/9/paragraph/15/b" = .onAppointedDay delayedStart ∧
    appointment "schedule/9/paragraph/15/c" = .immediatelyAfterAlignmentOn registrationStart ∧
    appointment "schedule/9/paragraph/15/d" = .onAppointedDay delayedStart ∧
    commencedOn registrationStart "schedule/9/paragraph/15/c" .unverified = .unverified ∧
    commencedOn registrationStart "schedule/9/paragraph/15/c" .established = .established := by
  decide +kernel

theorem theSection20SavingHasItsOwnEnd :
    formerBusinessDefinitionForSection20 (delayedStart.addDays (-1)) = true ∧
    formerBusinessDefinitionForSection20 delayedStart = false ∧
    legacyOrderSaving delayedStart .established .formerDefinitionForSavings = .established ∧
    legacyOrderSaving delayedStart .established (.inclusiveBanningOrderReference "section/20/4") = .established ∧
    legacyOrderSaving delayedStart .established (.inclusiveBanningOrderReference "section/20/1") = .ruledOut := by
  decide +kernel

theorem theScopeOfTheOffenceChangesOnTheDeferredDay :
    unregisteredBusinessUnderSection20 (delayedStart.addDays (-1)) .ruledOut .ruledOut .established = .ruledOut ∧
    unregisteredBusinessUnderSection20 delayedStart .ruledOut .ruledOut .established = .established ∧
    unregisteredBusinessUnderSection20 delayedStart .established .ruledOut .established = .ruledOut := by
  decide +kernel

theorem applicationCutoff :
    pendingApplicationCarriedOver registrationStart (some (registrationStart.addDays (-1))) .established .established =
      .established ∧
    pendingApplicationCarriedOver registrationStart (some registrationStart) .established .established = .ruledOut := by
  decide +kernel

end UKLaw.Legislation.ScottishRetailerRegistration
