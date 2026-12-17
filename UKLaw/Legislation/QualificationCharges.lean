import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.Commencement

namespace UKLaw.Legislation.QualificationCharges

open Std.Time Interpretation Interpretation.AppointedCommencement

inductive Instrument where
  | original | englandWalesNI | scotland
deriving DecidableEq, Repr

def originalStart : PlainDate := ⟨2024, 10, 4, by decide +kernel⟩
def changeDay : PlainDate := ⟨2025, 3, 28, by decide +kernel⟩
def assent : PlainDate := ⟨2025, 12, 2, by decide +kernel⟩
def cutoff : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

def Instrument.start : Instrument → PlainDate
  | .original => originalStart
  | .englandWalesNI | .scotland => changeDay

/-- Extent as written in regulation 1. This does not determine the territorial
    connection of an application or adjudicate historic legislative competence. -/
def Instrument.extent : Instrument → List Territory
  | .original => [.england, .wales, .scotland, .northernIreland]
  | .englandWalesNI => [.england, .wales, .northernIreland]
  | .scotland => [.scotland]

def Instrument.revocationExtent : Instrument → List Territory
  | .original => []
  | .englandWalesNI => [.england, .wales, .northernIreland]
  | .scotland => [.scotland]

def Instrument.revokesOriginal (instrument : Instrument) (where_ : Territory) (day : PlainDate) : Bool :=
  instrument.revocationExtent.contains where_ && compare day instrument.start != .lt

def revoked (where_ : Territory) (day : PlainDate) : Bool :=
  Instrument.englandWalesNI.revokesOriginal where_ day || Instrument.scotland.revokesOriginal where_ day

theorem complementaryRevocations (t : Territory) :
    Instrument.original.extent.contains t = true ∧
    Instrument.englandWalesNI.revocationExtent.contains t =
      !(Instrument.scotland.revocationExtent.contains t) ∧
    revoked t changeDay = true ∧ revoked t (changeDay.addDays (-1)) = false := by
  cases t <;> decide +kernel

theorem unionAppliesFromChangeDay (t : Territory) (day : PlainDate) :
    revoked t day = (compare day changeDay != .lt) := by
  cases t <;> simp [revoked, Instrument.revokesOriginal, Instrument.revocationExtent, Instrument.start]

def applicableText (day : PlainDate) (territory : Option Territory) : Assessment Instrument :=
  if compare day cutoff == .gt then .needsEvidence .subsequentMatter
  else if compare day originalStart == .lt then .outsideRule
  else match territory with
    | none => .needsEvidence .territorialApplication
    | some t =>
      if !revoked t day then .established .original
      else if Instrument.scotland.extent.contains t then .established .scotland
      else .established .englandWalesNI

inductive Bundle where
  | standard | refugee | reference
deriving DecidableEq, Repr

/-- Inputs are the services actually selected, with their statutory descriptions
    established separately. A conference entry is one delegate. Package sizes
    are the contracted limits, independently of actual usage. -/
inductive Service where
  | comparability | priority | superPriority | reference
  | bundle (kind : Bundle) (statements : Nat)
  | fiveOneDatabase | fiveFiveDatabases | tenFiveDatabases | thirtyFiveDatabases | unlimitedFiveDatabases
  | electronicSignature | translationDispensation | halfDayTraining | fullDayTraining
  | originalConference | twoDayConference | oneDayConference | fiveDaySupport | twoDaySupport
deriving DecidableEq, Repr

/-- Pence per application or listed unit. In Schedule 4 an unavailable
    non-subscriber price is distinct from a zero price. -/
inductive Rate where
  | flat (pence : Nat)
  | ancillary (ordinary : Option Nat) (subscriber : Nat)
deriving DecidableEq, Repr

def originalRates : List (Service × Rate) := [
  (.comparability, .flat 4950), (.priority, .flat 17350), (.superPriority, .flat 22350), (.reference, .flat 4950),
  (.bundle .standard 5, .flat 40000), (.bundle .standard 10, .flat 75000),
  (.bundle .standard 20, .flat 140000), (.bundle .standard 30, .flat 195000),
  (.bundle .standard 40, .flat 240000), (.bundle .standard 50, .flat 300000),
  (.bundle .refugee 5, .flat 12500), (.bundle .refugee 10, .flat 25000),
  (.bundle .refugee 15, .flat 37500), (.bundle .refugee 20, .flat 50000),
  (.bundle .refugee 25, .flat 62500), (.bundle .refugee 30, .flat 75000),
  (.bundle .refugee 40, .flat 100000), (.bundle .refugee 50, .flat 125000), (.bundle .refugee 60, .flat 150000),
  (.bundle .reference 5, .flat 40000), (.bundle .reference 10, .flat 75000),
  (.bundle .reference 20, .flat 140000), (.bundle .reference 30, .flat 195000),
  (.bundle .reference 40, .flat 240000), (.bundle .reference 50, .flat 300000),
  (.fiveOneDatabase, .flat 92500), (.fiveFiveDatabases, .flat 130000), (.tenFiveDatabases, .flat 215000),
  (.thirtyFiveDatabases, .flat 320000), (.unlimitedFiveDatabases, .flat 480000),
  (.electronicSignature, .ancillary (some 750) 750), (.translationDispensation, .ancillary (some 4000) 4000),
  (.halfDayTraining, .ancillary (some 25500) 21000), (.fullDayTraining, .ancillary (some 35500) 31000),
  (.originalConference, .ancillary (some 54500) 49500)]

def replacementRates : List (Service × Rate) := [
  (.comparability, .flat 5800), (.priority, .flat 18600), (.superPriority, .flat 23700), (.reference, .flat 5800),
  (.bundle .standard 5, .flat 41200), (.bundle .standard 10, .flat 77300),
  (.bundle .standard 20, .flat 144200), (.bundle .standard 30, .flat 200900),
  (.bundle .standard 40, .flat 247200), (.bundle .standard 50, .flat 309100),
  (.bundle .refugee 5, .flat 12800), (.bundle .refugee 10, .flat 25600),
  (.bundle .refugee 15, .flat 38400), (.bundle .refugee 20, .flat 51300),
  (.bundle .refugee 25, .flat 64100), (.bundle .refugee 30, .flat 76900),
  (.bundle .refugee 40, .flat 102500), (.bundle .refugee 50, .flat 128100), (.bundle .refugee 60, .flat 153800),
  (.bundle .reference 5, .flat 41000), (.bundle .reference 10, .flat 76900),
  (.bundle .reference 20, .flat 143500), (.bundle .reference 30, .flat 199900),
  (.bundle .reference 40, .flat 246000), (.bundle .reference 50, .flat 307500),
  (.fiveOneDatabase, .flat 95300), (.fiveFiveDatabases, .flat 133900), (.tenFiveDatabases, .flat 221500),
  (.thirtyFiveDatabases, .flat 329600), (.unlimitedFiveDatabases, .flat 494400),
  (.translationDispensation, .ancillary (some 4100) 4100), (.halfDayTraining, .ancillary (some 26300) 21600),
  (.fullDayTraining, .ancillary (some 36600) 31900), (.twoDayConference, .ancillary (some 55800) 50700),
  (.oneDayConference, .ancillary (some 35500) 31000), (.fiveDaySupport, .ancillary none 90000),
  (.twoDaySupport, .ancillary none 200000)]

def rates : Instrument → List (Service × Rate)
  | .original => originalRates
  | .englandWalesNI | .scotland => replacementRates

def amount (subscriber : Finding) : Rate → Assessment Nat
  | .flat pence => .established pence
  | .ancillary ordinary reduced =>
    match subscriber, ordinary with
    | .established, _ => .established reduced
    | .ruledOut, some pence => .established pence
    | .ruledOut, none => .outsideRule
    | .unverified, _ =>
      if ordinary == some reduced then .established reduced else .needsEvidence .subjectMatter

/-- A confirmed tariff classification is a separate input. In particular
    the earlier standard and refugee bundle definitions overlap. -/
def charge (submitted : PlainDate) (territory : Option Territory) (service : Service)
    (classification subscriber : Finding) : Assessment Nat :=
  (applicableText submitted territory).andThen fun regime =>
    match classification with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter
    | .established =>
      match (rates regime).lookup service with
      | none => .outsideRule
      | some rate => amount subscriber rate

theorem replacementsHaveEqualRates (service : Service) :
    (rates .englandWalesNI).lookup service = (rates .scotland).lookup service := rfl

/-- Each constructor denotes the role in the transaction, including any
    required arrangements. In Scotland the Secretary acts for the Ministers. -/
inductive Role where
  | providerOnBehalfOfSecretary
  | secretary | providerUnderSecretaryArrangements
  | scottishMinisters | providerUnderScottishArrangements | secretaryUnderScottishArrangements
  | other | unverified
deriving DecidableEq, Repr

def paymentRecipient : Instrument → Role → Finding
  | _, .unverified => .unverified
  | .original, .providerOnBehalfOfSecretary => .established
  | .englandWalesNI, .secretary | .englandWalesNI, .providerUnderSecretaryArrangements => .established
  | .scotland, .scottishMinisters | .scotland, .providerUnderScottishArrangements
  | .scotland, .secretaryUnderScottishArrangements => .established
  | _, _ => .ruledOut

/-- Regulation 7. Compare a payment to the time of submission. This says
    nothing about the consequences of paying late. -/
def atRequiredTimeAndToRecipient (regime : Instrument) (role : Role)
    (submitted paid : CivilInstant) : Finding :=
  if paid == submitted then paymentRecipient regime role else .ruledOut

/-- Regulation 8 confers a discretion. The amount available is the payment
    still unrefunded under the given instrument. The pre-change limb appears
    only in S.I. 2025/256 and requires actual payment before the change. -/
def withinRefundPower (decision paid : PlainDate) (territory : Option Territory)
    (paidUnder : Instrument) (role : Role) (remaining requested : Nat) : Finding :=
  if compare paid decision == .gt || requested == 0 || requested > remaining then .ruledOut
  else match applicableText decision territory with
    | .established .original | .outsideRule => .ruledOut
    | .established regime =>
      if paidUnder == .original then
        if regime == .englandWalesNI && compare paid originalStart != .lt && compare paid changeDay == .lt then
          paymentRecipient regime role
        else .ruledOut
      else if paidUnder == regime && compare paid regime.start != .lt then paymentRecipient regime role
      else .ruledOut
    | _ => .unverified

/-- Border Security, Asylum and Immigration Act 2025 s.60. Each field
    represents evidence for the entire named condition or limb. -/
structure ValidationFacts where
  secretaryOrPersonChargingByArrangement : Finding
  immigrationOrNationalityAssessment : Finding
  nonUKQualificationAssessment : Finding
  employedOrSeekingWorkWithEarlyYearsProvider : Finding
  relevantToWelfareRequirements : Finding
  serviceUnderQualifyingInternationalObligation : Finding
  associatedServiceBySuchProvider : Finding
deriving DecidableEq, Repr

/-- A negative result means s.60 supplies no validation. The lawfulness
    of the charge on any other ground and the discretion to refund it
    are separate questions. The date tested is when the fee was charged. -/
def validation (asOf charged : PlainDate) (facts : ValidationFacts) : Finding :=
  if compare asOf assent == .lt || compare charged assent != .lt then .ruledOut
  else if compare asOf cutoff == .gt then .unverified
  else
    let earlyYears := facts.nonUKQualificationAssessment.and
      (facts.employedOrSeekingWorkWithEarlyYearsProvider.and facts.relevantToWelfareRequirements)
    let international := facts.serviceUnderQualifyingInternationalObligation.or facts.associatedServiceBySuchProvider
    facts.secretaryOrPersonChargingByArrangement.and
      (facts.immigrationOrNationalityAssessment.or (earlyYears.or international))

end UKLaw.Legislation.QualificationCharges
