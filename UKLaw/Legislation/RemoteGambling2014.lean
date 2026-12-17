import UKLaw.Evidence
import UKLaw.Interpretation.AppointmentAmendment

namespace UKLaw.Legislation.RemoteGambling2014

open Std.Time Interpretation.AppointedCommencement
open Interpretation.AppointmentAmendment (Amendment Revision Rule)

inductive Provision where
  | licensingAmendments           -- s. 1(1)–(3)
  | advanceApplications           -- s. 1(4)–(7)
  | levyRegulationPower           -- s. 2
  | repealForeignAdvertising      -- s. 3(1)
  | consequentialAdvertisingEdits -- s. 3(2)
  | greatBritainRemoteAdvertising -- s. 4
  | northernIrelandAdvertising   -- s. 5
  | finalProvisions                -- s. 6
deriving DecidableEq, Repr

def royalAssent : PlainDate := ⟨2014, 5, 14, by decide +kernel⟩
def firstPrintedAppointment : PlainDate := ⟨2014, 10, 1, by decide +kernel⟩
def appointmentAmended : PlainDate := ⟨2014, 9, 29, by decide +kernel⟩
def revisedAppointment : PlainDate := ⟨2014, 11, 1, by decide +kernel⟩
def levyAppointment : PlainDate := ⟨2017, 1, 31, by decide +kernel⟩

def extent (provision : Provision) (territory : Territory) : Bool :=
  match provision with
  | .repealForeignAdvertising | .finalProvisions => true
  | .northernIrelandAdvertising => territory == .northernIreland
  | _ => territory != .northernIreland

structure FinancialInstrumentEvidence where
  isOrRelatesToMiFIDInstrument : Finding
  relatesToFactorOfMiFIDInstrument : Finding
deriving DecidableEq, Repr

def FinancialInstrumentEvidence.excludedFromFirstOrder (e : FinancialInstrumentEvidence) : Finding :=
  e.isOrRelatesToMiFIDInstrument.or e.relatesToFactorOfMiFIDInstrument

/-- Reads the authorities for the identified territory and subject. The
    appointment in S.I. 2014/2444 leaves its MiFID cases open. -/
def appointedDay (provision : Provision) (territory : Territory)
    (finance : FinancialInstrumentEvidence) : Assessment PlainDate :=
  if !extent provision territory then .outsideRule else
  match provision with
  | .advanceApplications | .finalProvisions => .established royalAssent
  | .levyRegulationPower => .established levyAppointment
  | .licensingAmendments =>
    match finance.excludedFromFirstOrder with
    | .ruledOut => .established revisedAppointment
    | .established => .needsEvidence .appointment
    | .unverified => .needsEvidence .subjectMatter
  | _ => .established revisedAppointment

/-- Article 2 of S.I. 2014/2646 replaces the appointment date while leaving
    the terms of paragraph (a) and the other appointment subjects in place. -/
def reviseArticle2 (provisions : Provisions) (terms : List Condition) : Revision :=
  let original : Appointment := ⟨provisions, .namedDay firstPrintedAppointment, none, terms, .ordinary⟩
  let rule : Rule := ⟨⟨"uksi/2014/2444", "article/2"⟩, original, firstPrintedAppointment⟩
  let amendment : Amendment := ⟨rule.address, appointmentAmended,
    .replaceTiming (.namedDay firstPrintedAppointment) (.namedDay revisedAppointment)⟩
  Interpretation.AppointmentAmendment.atDay rule amendment revisedAppointment

theorem article2AmendmentPreservesSubjectsAndConditions (provisions : Provisions) (terms : List Condition) :
    reviseArticle2 provisions terms =
      .uses ⟨provisions, .namedDay revisedAppointment, none, terms, .ordinary⟩ := by
  rfl

/-- The territorial and knowledge gates in the amended Gambling Act 2005
    s. 36(3)–(3A). The substantive elements of s. 33 are a separate input. -/
def remoteFacilitiesTerritorialGate (equipmentUsedInGreatBritain facilitiesUsedThere
    knowsOrShouldKnowOfUseOrLikelyUse : Finding) : Finding :=
  equipmentUsedInGreatBritain.or
    (equipmentUsedInGreatBritain.not.and (facilitiesUsedThere.and knowsOrShouldKnowOfUseOrLikelyUse))

/-- The connecting factor in the amended s. 333(9)(b) is capability of
    use when none of the relevant equipment is or will be in Great Britain. -/
def remoteAdvertisingConnection (equipmentIsOrWillBeInGreatBritain
    facilitiesAreOrWillBeUsableThere : Finding) : Finding :=
  equipmentIsOrWillBeInGreatBritain.or
    (equipmentIsOrWillBeInGreatBritain.not.and facilitiesAreOrWillBeUsableThere)

structure RemoteAdvertisingInNorthernIreland where
  informationIntendedToReachSomeoneThere : Finding
  communicationIntendedToReachSomeoneThere : Finding
  dataMadeAvailableWithViewToAccessThere : Finding
  dataLikelyToBeAccessedThere : Finding
deriving DecidableEq, Repr

inductive AdvertisingChannel where
  | otherThanRemote (whollyOrPartlyInNorthernIreland : Finding)
  | remote (facts : RemoteAdvertisingInNorthernIreland)
deriving DecidableEq, Repr

def AdvertisingChannel.northernIrelandConnection : AdvertisingChannel → Finding
  | .otherThanRemote inNI => inNI
  | .remote f => f.informationIntendedToReachSomeoneThere.or
    (f.communicationIntendedToReachSomeoneThere.or
      (f.dataMadeAvailableWithViewToAccessThere.or f.dataLikelyToBeAccessedThere))

structure AdvertisingFacts where
  advertises : Finding
  remoteGambling : Finding
  facilitiesProvidedInRelianceOnPart5Licence : Finding
  lottery : Finding
  channel : AdvertisingChannel
deriving DecidableEq, Repr

/-- Elements of the 2014 Act's s. 5 offence, with the referenced Gambling Act
    facts provided by the caller. The test date is the alleged conduct day. -/
def northernIrelandOffence (day : PlainDate) (f : AdvertisingFacts) : Finding :=
  if compare day revisedAppointment == .lt then .ruledOut else
  f.advertises.and (f.remoteGambling.and (f.facilitiesProvidedInRelianceOnPart5Licence.not.and
    (f.lottery.not.and f.channel.northernIrelandConnection)))

structure SummaryPenaltyLimits where
  imprisonmentMonths : Nat
  standardScaleLevel : Nat
  bothPermitted : Bool
deriving DecidableEq, Repr

def section5SummaryPenalty : SummaryPenaltyLimits := ⟨6, 5, true⟩

theorem lotteryIsOutsideTheOffence (day : PlainDate) (f : AdvertisingFacts) :
    northernIrelandOffence day { f with lottery := .established } = .ruledOut := by
  unfold northernIrelandOffence
  split <;> simp [Finding.not, Finding.and]
  cases f.advertises <;> cases f.remoteGambling <;> cases f.facilitiesProvidedInRelianceOnPart5Licence <;> rfl

end UKLaw.Legislation.RemoteGambling2014
