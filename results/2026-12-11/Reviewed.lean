namespace UKAudit

def leapYear (year : Nat) : Bool :=
  year % 400 == 0 || (year % 4 == 0 && year % 100 != 0)

def maxDays (month : Nat) : Nat :=
  if month == 2 then 29
  else if month == 4 || month == 6 || month == 9 || month == 11 then 30
  else if 1 ≤ month && month ≤ 12 then 31 else 0

def validCalendarDay (day month : Nat) (year : Option Nat) : Bool :=
  let bound := match year with
    | none => maxDays month
    | some y => if month == 2 && !leapYear y then 28 else maxDays month
  (match year with | none => true | some y => y > 0) && 1 ≤ day && day ≤ bound

def repeatedAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: _ => first == second
  | _ => false

def repeatedPairAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: third :: fourth :: _ => first == third && second == fourth
  | _ => false

def designationCount (labels : List String) (label : String) : Nat :=
  (labels.filter (· == label)).length

structure Day where
  year : Nat
  month : Nat
  day : Nat

def Day.valid (d : Day) : Bool := validCalendarDay d.day d.month (some d.year)

def Day.ordinal (d : Day) : Nat := d.year * 10000 + d.month * 100 + d.day

inductive TextCheck where
  | calendar (day month : Nat) (year : Option Nat)
  | repeatedWord (words : List String)
  | repeatedPair (words : List String)
  | beforeRecordedDate (deadline recorded : Day)

def TextCheck.isLead : TextCheck → Bool
  | .calendar day month year => !validCalendarDay day month year
  | .repeatedWord words => repeatedAtStart words
  | .repeatedPair words => repeatedPairAtStart words
  | .beforeRecordedDate deadline recorded => deadline.valid && recorded.valid && deadline.ordinal < recorded.ordinal

def removedBefore (eventDate reviewDate : Nat) : Bool :=
  eventDate ≤ reviewDate

end UKAudit

open UKAudit

namespace KeadbyMarineLicence
def published : String := "31 November"
theorem checked : published = "31 November" ∧ validCalendarDay 31 11 none = false := by decide +kernel
end KeadbyMarineLicence

namespace HistoricEnvironmentSuccessor
def published : String := "the the successor"
def words : List String := ["the", "the"]
theorem checked : published = "the the successor" ∧ repeatedAtStart words = true := by decide +kernel
end HistoricEnvironmentSuccessor

namespace NorthernIrelandHealthTrust
def published : String := "the the Health"
def words : List String := ["the", "the"]
theorem checked : published = "the the Health" ∧ repeatedAtStart words = true := by decide +kernel
end NorthernIrelandHealthTrust

namespace UttlesfordElectoralBoundary
def published : String := "and and becomes"
def words : List String := ["and", "and"]
theorem checked : published = "and and becomes" ∧ repeatedAtStart words = true := by decide +kernel
end UttlesfordElectoralBoundary

namespace HyNetCostRecovery
def published : String := "from from SP Manweb"
def words : List String := ["from", "from"]
theorem checked : published = "from from SP Manweb" ∧ repeatedAtStart words = true := by decide +kernel
end HyNetCostRecovery

namespace GatwickNoiseMitigation
def published : String := "in in the Chartered"
def words : List String := ["in", "in"]
theorem checked : published = "in in the Chartered" ∧ repeatedAtStart words = true := by decide +kernel
end GatwickNoiseMitigation

namespace FinanceApplicationPeriod
def published : String := "relation to relation to"
def words : List String := ["relation", "to", "relation", "to"]
def original : String := "relation to relation to"
theorem checked : published = "relation to relation to" ∧ repeatedPairAtStart words = true ∧ original = published := by decide +kernel
end FinanceApplicationPeriod

namespace Finance214ToOmitted220
def published : String := "see section 220(2)"
def inventory : List String := ["ukpga/2023/30/section/220/2"]
theorem checked : published = "see section 220(2)" ∧ inventory.contains "ukpga/2023/30/section/220/2" = true := by decide +kernel
end Finance214ToOmitted220

namespace Finance220ToOmitted220
def published : String := "subject to subsection (2)"
def inventory : List String := ["ukpga/2023/30/section/220/2"]
theorem checked : published = "subject to subsection (2)" ∧ inventory.contains "ukpga/2023/30/section/220/2" = true := by decide +kernel
end Finance220ToOmitted220

namespace Finance225ToOmitted201
def published : String := "subsection (4) of that section applies"
def inventory : List String := ["ukpga/2023/30/section/201/4"]
theorem checked : published = "subsection (4) of that section applies" ∧ inventory.contains "ukpga/2023/30/section/201/4" = true := by decide +kernel
end Finance225ToOmitted201

namespace WelshPrescribingDefinitions
def published : String := "section 8B(1)(a)"
def inventory : List String := ["ukpga/1989/44/section/8B"]
theorem checked : published = "section 8B(1)(a)" ∧ inventory.contains "ukpga/1989/44/section/8B" = true := by decide +kernel
end WelshPrescribingDefinitions

namespace WelshSupplementaryPrescriber
def published : String := "section 7 or 8B(1)(a)"
def inventory : List String := ["ukpga/1989/44/section/8B"]
theorem checked : published = "section 7 or 8B(1)(a)" ∧ inventory.contains "ukpga/1989/44/section/8B" = true := by decide +kernel
end WelshSupplementaryPrescriber

namespace StampDutyDroppedSection50
def published : String := "section 51 of the Finance Act 2025"
def prescribed : String := "section 50 or 51 of the Finance Act 2025"
theorem checked : published = "section 51 of the Finance Act 2025" ∧ published ≠ prescribed := by decide +kernel
end StampDutyDroppedSection50

namespace EmploymentGeneralDefinitions
def published : String := "Section 41T defines what it means"
def prescribed : String := "Section 41U defines what it means"
theorem checked : published = "Section 41T defines what it means" ∧ published ≠ prescribed := by decide +kernel
end EmploymentGeneralDefinitions

namespace EmploymentThirdPartyDefinitions
def published : String := "Section 41U defines what it means"
def prescribed : String := "Section 41V defines what it means"
theorem checked : published = "Section 41U defines what it means" ∧ published ≠ prescribed := by decide +kernel
end EmploymentThirdPartyDefinitions

namespace EmploymentSecuritiesDefinitions
def published : String := "Section 41V defines what it means"
def prescribed : String := "Section 41W defines what it means"
theorem checked : published = "Section 41V defines what it means" ∧ published ≠ prescribed := by decide +kernel
end EmploymentSecuritiesDefinitions

namespace EmploymentCrownEarnings
def published : String := "(see section 41W)."
def prescribed : String := "(see section 41X)."
theorem checked : published = "(see section 41W)." ∧ published ≠ prescribed := by decide +kernel
end EmploymentCrownEarnings

namespace EmploymentMeaningGeneral
def published : String := "purposes of section 41T(3)(b)"
def prescribed : String := "purposes of section 41U(3)(b)"
theorem checked : published = "purposes of section 41T(3)(b)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentMeaningGeneral

namespace EmploymentMeaningSecurities
def published : String := "purposes of section 41V(7)"
def prescribed : String := "purposes of section 41W(7)"
theorem checked : published = "purposes of section 41V(7)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentMeaningSecurities

namespace EmploymentRestrictiveUndertakings
def published : String := "within the meaning of section 41T (qualifying foreign general earnings)"
def prescribed : String := "within the meaning of section 41U (qualifying foreign general earnings)"
theorem checked : published = "within the meaning of section 41T (qualifying foreign general earnings)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentRestrictiveUndertakings

namespace EmploymentExpensesAbroad
def published : String := "within the meaning of section 41T (qualifying foreign general earnings)"
def prescribed : String := "within the meaning of section 41U (qualifying foreign general earnings)"
theorem checked : published = "within the meaning of section 41T (qualifying foreign general earnings)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentExpensesAbroad

namespace EmploymentTerminationForeignService
def published : String := "within the meaning of section 41T (qualifying foreign general earnings)"
def prescribed : String := "within the meaning of section 41U (qualifying foreign general earnings)"
theorem checked : published = "within the meaning of section 41T (qualifying foreign general earnings)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentTerminationForeignService

namespace EmploymentTerminationPayments
def published : String := "within the meaning of section 41T (qualifying foreign general earnings)"
def prescribed : String := "within the meaning of section 41U (qualifying foreign general earnings)"
theorem checked : published = "within the meaning of section 41T (qualifying foreign general earnings)" ∧ published ≠ prescribed := by decide +kernel
end EmploymentTerminationPayments

namespace EnergyCommunalNetworkDefinition
def published : String := "section 217(2)"
def prescribed : String := "section 216(2)"
theorem checked : published = "section 217(2)" ∧ published ≠ prescribed := by decide +kernel
end EnergyCommunalNetworkDefinition

namespace UtilitiesLicenceLetters
def published : String := "under sections 169, 245 to 247 of"
def printedDesignations : List String := ["za", "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "k", "m"]
theorem checked : published = "under sections 169, 245 to 247 of" ∧ designationCount printedDesignations "k" = 2 ∧ designationCount printedDesignations "l" = 0 := by decide +kernel
end UtilitiesLicenceLetters

namespace CompulsoryPurchaseRelevantDate
def published : String := "section 188 of the Levelling-up and Regeneration Bill"
def prescribed : String := "section 188 of the Levelling-up and Regeneration Act 2023"
theorem checked : published = "section 188 of the Levelling-up and Regeneration Bill" ∧ published ≠ prescribed := by decide +kernel
end CompulsoryPurchaseRelevantDate

namespace PensionApplicationConsolidation
def published : String := "the the application"
def words : List String := ["the", "the"]
theorem checked : published = "the the application" ∧ repeatedAtStart words = true := by decide +kernel
end PensionApplicationConsolidation

namespace PackagingTaxConsolidation
def published : String := "the the body"
def words : List String := ["the", "the"]
theorem checked : published = "the the body" ∧ repeatedAtStart words = true := by decide +kernel
end PackagingTaxConsolidation

namespace StampDutyWrongLink
def published : String := "51"
def taggedTarget : String := "ukpga/2020/15/section/51"
def printedTarget : String := "ukpga/2025/8/section/51"
theorem checked : published = "51" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end StampDutyWrongLink

namespace StampDutyFurtherPeriodWrongLink50
def published : String := "50"
def taggedTarget : String := "ukpga/2020/15/section/50"
def printedTarget : String := "ukpga/2025/8/section/50"
theorem checked : published = "50" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end StampDutyFurtherPeriodWrongLink50

namespace StampDutyFurtherPeriodWrongLink51
def published : String := "51"
def taggedTarget : String := "ukpga/2020/15/section/51"
def printedTarget : String := "ukpga/2025/8/section/51"
theorem checked : published = "51" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end StampDutyFurtherPeriodWrongLink51

namespace InsuranceWrongLink
def published : String := "section 332"
def taggedTarget : String := "ukpga/2022/9/section/332"
def printedTarget : String := "ukpga/2023/30/section/332"
theorem checked : published = "section 332" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end InsuranceWrongLink

namespace BuildingSafetyScheduledOmissionControl
def published : String := "A statutory instrument containing regulations under subsection (7)"
def citedTarget : String := "ukpga/1985/70/section/30D/7"
def scheduledTarget : String := "ukpga/2022/30/section/112/7"
def commencementDates : List Nat := [20270401, 20271101, 20281101]
theorem checked : published = "A statutory instrument containing regulations under subsection (7)" ∧ citedTarget ≠ scheduledTarget ∧ (commencementDates.all fun day => !removedBefore day 20261211) = true := by decide +kernel
end BuildingSafetyScheduledOmissionControl

namespace WelshTribunalDeputyChair
def published : String := "of the of the Agricultural Land Tribunal for Wales"
def words : List String := ["of", "the", "of", "the"]
def original : String := "of the of the Agricultural Land Tribunal for Wales"
theorem checked : published = "of the of the Agricultural Land Tribunal for Wales" ∧ repeatedPairAtStart words = true ∧ original = published := by decide +kernel
end WelshTribunalDeputyChair

namespace ScotlandRatesBaseLiability
def published : String := "of the of the 2023 Regulations"
def words : List String := ["of", "the", "of", "the"]
theorem checked : published = "of the of the 2023 Regulations" ∧ repeatedPairAtStart words = true := by decide +kernel
end ScotlandRatesBaseLiability

namespace JerseyRemovalExpenses
def published : String := "shall be shall be defrayed"
def words : List String := ["shall", "be", "shall", "be"]
def original : String := "shall be shall be defrayed"
theorem checked : published = "shall be shall be defrayed" ∧ repeatedPairAtStart words = true ∧ original = published := by decide +kernel
end JerseyRemovalExpenses

namespace WelshAccessReports
def published : String := "31 April 2021"
theorem checked : published = "31 April 2021" ∧ validCalendarDay 31 4 (some 2021) = false := by decide +kernel
end WelshAccessReports

namespace ElectricityPurchasingPeriods
def published : String := "31 November 2018"
theorem checked : published = "31 November 2018" ∧ validCalendarDay 31 11 (some 2018) = false := by decide +kernel
end ElectricityPurchasingPeriods

namespace EcoSurplusActionsDeadline
def published : String := "31st June 2023"
theorem checked : published = "31st June 2023" ∧ validCalendarDay 31 6 (some 2023) = false := by decide +kernel
end EcoSurplusActionsDeadline

namespace BridlingtonCommissioners2005
def published : String := "31st September 2005"
theorem checked : published = "31st September 2005" ∧ validCalendarDay 31 9 (some 2005) = false := by decide +kernel
end BridlingtonCommissioners2005

namespace BridlingtonCommissioners2006
def published : String := "31st September 2006"
theorem checked : published = "31st September 2006" ∧ validCalendarDay 31 9 (some 2006) = false := by decide +kernel
end BridlingtonCommissioners2006

namespace BridlingtonCommissioners2007
def published : String := "31st September 2007"
theorem checked : published = "31st September 2007" ∧ validCalendarDay 31 9 (some 2007) = false := by decide +kernel
end BridlingtonCommissioners2007

namespace ElectricityCounterpartyDate
def published : String := "31st September 2015"
theorem checked : published = "31st September 2015" ∧ validCalendarDay 31 9 (some 2015) = false := by decide +kernel
end ElectricityCounterpartyDate

namespace FoodFeedRevocationSchedule
def published : String := "of of Lactococcus"
def words : List String := ["of", "of"]
theorem checked : published = "of of Lactococcus" ∧ repeatedAtStart words = true := by decide +kernel
end FoodFeedRevocationSchedule

namespace FreeportFinanceLink
def published : String := "section 332(4)(b) of the Finance (No.2) Act 2023"
def taggedTarget : String := "ukpga/2022/9/section/332/4/b"
def printedTarget : String := "ukpga/2023/30/section/332/4/b"
theorem checked : published = "section 332(4)(b) of the Finance (No.2) Act 2023" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end FreeportFinanceLink

namespace LowerThamesCrossingRectoryRoad
def published : String := "and the and the southbound carriageway"
def words : List String := ["and", "the", "and", "the"]
def original : String := "and the and the southbound carriageway"
theorem checked : published = "and the and the southbound carriageway" ∧ repeatedPairAtStart words = true ∧ original = published := by decide +kernel
end LowerThamesCrossingRectoryRoad

namespace LowerThamesCrossingMardykeAccess
def published : String := "of the of the rights of way and access plans"
def words : List String := ["of", "the", "of", "the"]
def original : String := "of the of the rights of way and access plans"
theorem checked : published = "of the of the rights of way and access plans" ∧ repeatedPairAtStart words = true ∧ original = published := by decide +kernel
end LowerThamesCrossingMardykeAccess

namespace WiltshireHeywoodElectoralBoundary
def published : String := "of the of the parish of Heywood"
def words : List String := ["of", "the", "of", "the"]
def recordedEffects : Nat := 0
theorem checked : published = "of the of the parish of Heywood" ∧ repeatedPairAtStart words = true ∧ recordedEffects = 0 := by decide +kernel
end WiltshireHeywoodElectoralBoundary

namespace LowerThamesCrossingControlDocuments
def published : String := "in in Part 3"
def words : List String := ["in", "in"]
theorem checked : published = "in in Part 3" ∧ repeatedAtStart words = true := by decide +kernel
end LowerThamesCrossingControlDocuments

namespace ExciseSpentAmendingReference
def published : String := "FA 1994 is amended in accordance with paragraphs 9 to 14."
def inventory : List String := ["ukpga/2023/30/schedule/13/paragraph/9"]
theorem checked : published = "FA 1994 is amended in accordance with paragraphs 9 to 14." ∧ inventory.contains "ukpga/2023/30/schedule/13/paragraph/9" = true := by decide +kernel
end ExciseSpentAmendingReference
