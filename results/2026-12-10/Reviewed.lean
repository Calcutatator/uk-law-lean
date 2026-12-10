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
  1 ≤ day && day ≤ bound

def repeatedAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: _ => first == second
  | _ => false

def removedBefore (eventDate reviewDate : Nat) : Bool :=
  eventDate ≤ reviewDate

end UKAudit

open UKAudit

namespace KeadbyMarineLicence
def published : String := "31 November"
theorem checked : published = "31 November" ∧ validCalendarDay 31 11 none = false := by decide +kernel
end KeadbyMarineLicence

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

namespace FinanceApplication
def published : String := "the the application"
def words : List String := ["the", "the"]
theorem checked : published = "the the application" ∧ repeatedAtStart words = true := by decide +kernel
end FinanceApplication

namespace FinanceGoverningBody
def published : String := "the the body"
def words : List String := ["the", "the"]
theorem checked : published = "the the body" ∧ repeatedAtStart words = true := by decide +kernel
end FinanceGoverningBody

namespace NorthernIrelandHealthTrust
def published : String := "the the Health"
def words : List String := ["the", "the"]
theorem checked : published = "the the Health" ∧ repeatedAtStart words = true := by decide +kernel
end NorthernIrelandHealthTrust

namespace HistoricEnvironmentSuccessor
def published : String := "the the successor"
def words : List String := ["the", "the"]
theorem checked : published = "the the successor" ∧ repeatedAtStart words = true := by decide +kernel
end HistoricEnvironmentSuccessor

namespace UttlesfordElectoralBoundary
def published : String := "and and becomes"
def words : List String := ["and", "and"]
theorem checked : published = "and and becomes" ∧ repeatedAtStart words = true := by decide +kernel
end UttlesfordElectoralBoundary

namespace FoodFeedRevocationSchedule
def published : String := "of of Lactococcus"
def words : List String := ["of", "of"]
theorem checked : published = "of of Lactococcus" ∧ repeatedAtStart words = true := by decide +kernel
end FoodFeedRevocationSchedule

namespace HyNetProtectiveProvision
def published : String := "from from SP Manweb"
def words : List String := ["from", "from"]
theorem checked : published = "from from SP Manweb" ∧ repeatedAtStart words = true := by decide +kernel
end HyNetProtectiveProvision

namespace AirportNoiseMitigation
def published : String := "in in the Chartered"
def words : List String := ["in", "in"]
theorem checked : published = "in in the Chartered" ∧ repeatedAtStart words = true := by decide +kernel
end AirportNoiseMitigation

namespace WelshVisitingOptometristRegister
def published : String := "visiting optometrists from relevant European States maintained under section 8B(1)(a) of that Act"
def inventory : List String := ["ukpga/1989/44/section/8B"]
theorem checked : published = "visiting optometrists from relevant European States maintained under section 8B(1)(a) of that Act" ∧ inventory.contains "ukpga/1989/44/section/8B" = true := by decide +kernel
end WelshVisitingOptometristRegister

namespace WelshSupplementaryOptometristRegister
def published : String := "section 7 or 8B(1)(a) of the Opticians Act 1989"
def inventory : List String := ["ukpga/1989/44/section/8B"]
theorem checked : published = "section 7 or 8B(1)(a) of the Opticians Act 1989" ∧ inventory.contains "ukpga/1989/44/section/8B" = true := by decide +kernel
end WelshSupplementaryOptometristRegister

namespace EastAngliaDateControl
def published : String := "4th March 2021"
theorem checked : published = "4th March 2021" ∧ validCalendarDay 4 3 (some 2021) = true := by decide +kernel
end EastAngliaDateControl

namespace ElectionsEditionControl
def published : String := "paragraphs 32, 33, 47 and 48 of Schedule 6"
def inventory : List String := ["ukpga/2022/37/schedule/6/paragraph/1", "ukpga/2022/37/schedule/6/paragraph/10", "ukpga/2022/37/schedule/6/paragraph/11", "ukpga/2022/37/schedule/6/paragraph/12", "ukpga/2022/37/schedule/6/paragraph/12/1", "ukpga/2022/37/schedule/6/paragraph/12/2", "ukpga/2022/37/schedule/6/paragraph/12/3", "ukpga/2022/37/schedule/6/paragraph/12/4", "ukpga/2022/37/schedule/6/paragraph/12/5", "ukpga/2022/37/schedule/6/paragraph/13", "ukpga/2022/37/schedule/6/paragraph/13/1", "ukpga/2022/37/schedule/6/paragraph/13/2", "ukpga/2022/37/schedule/6/paragraph/13/3", "ukpga/2022/37/schedule/6/paragraph/13/4", "ukpga/2022/37/schedule/6/paragraph/13/5", "ukpga/2022/37/schedule/6/paragraph/13/6", "ukpga/2022/37/schedule/6/paragraph/14", "ukpga/2022/37/schedule/6/paragraph/14/1", "ukpga/2022/37/schedule/6/paragraph/14/2", "ukpga/2022/37/schedule/6/paragraph/14/3", "ukpga/2022/37/schedule/6/paragraph/14/4", "ukpga/2022/37/schedule/6/paragraph/14/5", "ukpga/2022/37/schedule/6/paragraph/14/5/a", "ukpga/2022/37/schedule/6/paragraph/14/5/b", "ukpga/2022/37/schedule/6/paragraph/14/6", "ukpga/2022/37/schedule/6/paragraph/14/7", "ukpga/2022/37/schedule/6/paragraph/14/8", "ukpga/2022/37/schedule/6/paragraph/14/8/a", "ukpga/2022/37/schedule/6/paragraph/14/8/b", "ukpga/2022/37/schedule/6/paragraph/14/8/c", "ukpga/2022/37/schedule/6/paragraph/14/8/d", "ukpga/2022/37/schedule/6/paragraph/14/8/e", "ukpga/2022/37/schedule/6/paragraph/14/9", "ukpga/2022/37/schedule/6/paragraph/15", "ukpga/2022/37/schedule/6/paragraph/16", "ukpga/2022/37/schedule/6/paragraph/16/1", "ukpga/2022/37/schedule/6/paragraph/16/2", "ukpga/2022/37/schedule/6/paragraph/16/3", "ukpga/2022/37/schedule/6/paragraph/16/4", "ukpga/2022/37/schedule/6/paragraph/17", "ukpga/2022/37/schedule/6/paragraph/17/a", "ukpga/2022/37/schedule/6/paragraph/17/b", "ukpga/2022/37/schedule/6/paragraph/18", "ukpga/2022/37/schedule/6/paragraph/19", "ukpga/2022/37/schedule/6/paragraph/2", "ukpga/2022/37/schedule/6/paragraph/2/a", "ukpga/2022/37/schedule/6/paragraph/2/b", "ukpga/2022/37/schedule/6/paragraph/20", "ukpga/2022/37/schedule/6/paragraph/20/1", "ukpga/2022/37/schedule/6/paragraph/20/2", "ukpga/2022/37/schedule/6/paragraph/20/3", "ukpga/2022/37/schedule/6/paragraph/20/4", "ukpga/2022/37/schedule/6/paragraph/21", "ukpga/2022/37/schedule/6/paragraph/22", "ukpga/2022/37/schedule/6/paragraph/22/a", "ukpga/2022/37/schedule/6/paragraph/22/b", "ukpga/2022/37/schedule/6/paragraph/23", "ukpga/2022/37/schedule/6/paragraph/24", "ukpga/2022/37/schedule/6/paragraph/25", "ukpga/2022/37/schedule/6/paragraph/26", "ukpga/2022/37/schedule/6/paragraph/26/1", "ukpga/2022/37/schedule/6/paragraph/26/2", "ukpga/2022/37/schedule/6/paragraph/26/3", "ukpga/2022/37/schedule/6/paragraph/26/4", "ukpga/2022/37/schedule/6/paragraph/26/5", "ukpga/2022/37/schedule/6/paragraph/27", "ukpga/2022/37/schedule/6/paragraph/27/1", "ukpga/2022/37/schedule/6/paragraph/27/2", "ukpga/2022/37/schedule/6/paragraph/27/2/a", "ukpga/2022/37/schedule/6/paragraph/27/2/b", "ukpga/2022/37/schedule/6/paragraph/27/3", "ukpga/2022/37/schedule/6/paragraph/27/4", "ukpga/2022/37/schedule/6/paragraph/28", "ukpga/2022/37/schedule/6/paragraph/28/1", "ukpga/2022/37/schedule/6/paragraph/28/2", "ukpga/2022/37/schedule/6/paragraph/28/3", "ukpga/2022/37/schedule/6/paragraph/28/3/a", "ukpga/2022/37/schedule/6/paragraph/28/3/b", "ukpga/2022/37/schedule/6/paragraph/28/4", "ukpga/2022/37/schedule/6/paragraph/29", "ukpga/2022/37/schedule/6/paragraph/3", "ukpga/2022/37/schedule/6/paragraph/30", "ukpga/2022/37/schedule/6/paragraph/30/1", "ukpga/2022/37/schedule/6/paragraph/30/2", "ukpga/2022/37/schedule/6/paragraph/30/3", "ukpga/2022/37/schedule/6/paragraph/30/4", "ukpga/2022/37/schedule/6/paragraph/31", "ukpga/2022/37/schedule/6/paragraph/31/1", "ukpga/2022/37/schedule/6/paragraph/31/2", "ukpga/2022/37/schedule/6/paragraph/31/3", "ukpga/2022/37/schedule/6/paragraph/32", "ukpga/2022/37/schedule/6/paragraph/32/1", "ukpga/2022/37/schedule/6/paragraph/32/1/a", "ukpga/2022/37/schedule/6/paragraph/32/1/b", "ukpga/2022/37/schedule/6/paragraph/32/2", "ukpga/2022/37/schedule/6/paragraph/32/3", "ukpga/2022/37/schedule/6/paragraph/32/3/a", "ukpga/2022/37/schedule/6/paragraph/32/3/b", "ukpga/2022/37/schedule/6/paragraph/32/4", "ukpga/2022/37/schedule/6/paragraph/32/5", "ukpga/2022/37/schedule/6/paragraph/32/6", "ukpga/2022/37/schedule/6/paragraph/34", "ukpga/2022/37/schedule/6/paragraph/34/a", "ukpga/2022/37/schedule/6/paragraph/34/b", "ukpga/2022/37/schedule/6/paragraph/34/c", "ukpga/2022/37/schedule/6/paragraph/34/d", "ukpga/2022/37/schedule/6/paragraph/35", "ukpga/2022/37/schedule/6/paragraph/36", "ukpga/2022/37/schedule/6/paragraph/37", "ukpga/2022/37/schedule/6/paragraph/38", "ukpga/2022/37/schedule/6/paragraph/39", "ukpga/2022/37/schedule/6/paragraph/4", "ukpga/2022/37/schedule/6/paragraph/4/a", "ukpga/2022/37/schedule/6/paragraph/4/b", "ukpga/2022/37/schedule/6/paragraph/40", "ukpga/2022/37/schedule/6/paragraph/41", "ukpga/2022/37/schedule/6/paragraph/42", "ukpga/2022/37/schedule/6/paragraph/43", "ukpga/2022/37/schedule/6/paragraph/44", "ukpga/2022/37/schedule/6/paragraph/45", "ukpga/2022/37/schedule/6/paragraph/45/a", "ukpga/2022/37/schedule/6/paragraph/45/b", "ukpga/2022/37/schedule/6/paragraph/46", "ukpga/2022/37/schedule/6/paragraph/46/a", "ukpga/2022/37/schedule/6/paragraph/46/b", "ukpga/2022/37/schedule/6/paragraph/47", "ukpga/2022/37/schedule/6/paragraph/47/1", "ukpga/2022/37/schedule/6/paragraph/47/1/a", "ukpga/2022/37/schedule/6/paragraph/47/1/b", "ukpga/2022/37/schedule/6/paragraph/47/2", "ukpga/2022/37/schedule/6/paragraph/47/3", "ukpga/2022/37/schedule/6/paragraph/47/3/a", "ukpga/2022/37/schedule/6/paragraph/47/3/b", "ukpga/2022/37/schedule/6/paragraph/47/4", "ukpga/2022/37/schedule/6/paragraph/47/5", "ukpga/2022/37/schedule/6/paragraph/47/6", "ukpga/2022/37/schedule/6/paragraph/48", "ukpga/2022/37/schedule/6/paragraph/48/1", "ukpga/2022/37/schedule/6/paragraph/48/2", "ukpga/2022/37/schedule/6/paragraph/48/3", "ukpga/2022/37/schedule/6/paragraph/48/4", "ukpga/2022/37/schedule/6/paragraph/48/5", "ukpga/2022/37/schedule/6/paragraph/5", "ukpga/2022/37/schedule/6/paragraph/6", "ukpga/2022/37/schedule/6/paragraph/7", "ukpga/2022/37/schedule/6/paragraph/8", "ukpga/2022/37/schedule/6/paragraph/8/a", "ukpga/2022/37/schedule/6/paragraph/8/b", "ukpga/2022/37/schedule/6/paragraph/9"]
def original : List String := ["ukpga/2022/37/schedule/6/paragraph/1", "ukpga/2022/37/schedule/6/paragraph/10", "ukpga/2022/37/schedule/6/paragraph/11", "ukpga/2022/37/schedule/6/paragraph/12", "ukpga/2022/37/schedule/6/paragraph/12/1", "ukpga/2022/37/schedule/6/paragraph/12/2", "ukpga/2022/37/schedule/6/paragraph/12/3", "ukpga/2022/37/schedule/6/paragraph/12/4", "ukpga/2022/37/schedule/6/paragraph/12/5", "ukpga/2022/37/schedule/6/paragraph/13", "ukpga/2022/37/schedule/6/paragraph/13/1", "ukpga/2022/37/schedule/6/paragraph/13/2", "ukpga/2022/37/schedule/6/paragraph/13/3", "ukpga/2022/37/schedule/6/paragraph/13/4", "ukpga/2022/37/schedule/6/paragraph/13/5", "ukpga/2022/37/schedule/6/paragraph/13/6", "ukpga/2022/37/schedule/6/paragraph/14", "ukpga/2022/37/schedule/6/paragraph/14/1", "ukpga/2022/37/schedule/6/paragraph/14/2", "ukpga/2022/37/schedule/6/paragraph/14/3", "ukpga/2022/37/schedule/6/paragraph/14/4", "ukpga/2022/37/schedule/6/paragraph/14/5", "ukpga/2022/37/schedule/6/paragraph/14/5/a", "ukpga/2022/37/schedule/6/paragraph/14/5/b", "ukpga/2022/37/schedule/6/paragraph/14/6", "ukpga/2022/37/schedule/6/paragraph/14/7", "ukpga/2022/37/schedule/6/paragraph/14/8", "ukpga/2022/37/schedule/6/paragraph/14/8/a", "ukpga/2022/37/schedule/6/paragraph/14/8/b", "ukpga/2022/37/schedule/6/paragraph/14/8/c", "ukpga/2022/37/schedule/6/paragraph/14/8/d", "ukpga/2022/37/schedule/6/paragraph/14/8/e", "ukpga/2022/37/schedule/6/paragraph/14/9", "ukpga/2022/37/schedule/6/paragraph/15", "ukpga/2022/37/schedule/6/paragraph/16", "ukpga/2022/37/schedule/6/paragraph/16/1", "ukpga/2022/37/schedule/6/paragraph/16/2", "ukpga/2022/37/schedule/6/paragraph/16/3", "ukpga/2022/37/schedule/6/paragraph/16/4", "ukpga/2022/37/schedule/6/paragraph/17", "ukpga/2022/37/schedule/6/paragraph/17/a", "ukpga/2022/37/schedule/6/paragraph/17/b", "ukpga/2022/37/schedule/6/paragraph/18", "ukpga/2022/37/schedule/6/paragraph/19", "ukpga/2022/37/schedule/6/paragraph/2", "ukpga/2022/37/schedule/6/paragraph/2/a", "ukpga/2022/37/schedule/6/paragraph/2/b", "ukpga/2022/37/schedule/6/paragraph/20", "ukpga/2022/37/schedule/6/paragraph/20/1", "ukpga/2022/37/schedule/6/paragraph/20/2", "ukpga/2022/37/schedule/6/paragraph/20/3", "ukpga/2022/37/schedule/6/paragraph/20/4", "ukpga/2022/37/schedule/6/paragraph/21", "ukpga/2022/37/schedule/6/paragraph/22", "ukpga/2022/37/schedule/6/paragraph/22/a", "ukpga/2022/37/schedule/6/paragraph/22/b", "ukpga/2022/37/schedule/6/paragraph/23", "ukpga/2022/37/schedule/6/paragraph/24", "ukpga/2022/37/schedule/6/paragraph/25", "ukpga/2022/37/schedule/6/paragraph/26", "ukpga/2022/37/schedule/6/paragraph/26/1", "ukpga/2022/37/schedule/6/paragraph/26/2", "ukpga/2022/37/schedule/6/paragraph/26/3", "ukpga/2022/37/schedule/6/paragraph/26/4", "ukpga/2022/37/schedule/6/paragraph/26/5", "ukpga/2022/37/schedule/6/paragraph/27", "ukpga/2022/37/schedule/6/paragraph/27/1", "ukpga/2022/37/schedule/6/paragraph/27/2", "ukpga/2022/37/schedule/6/paragraph/27/2/a", "ukpga/2022/37/schedule/6/paragraph/27/2/b", "ukpga/2022/37/schedule/6/paragraph/27/3", "ukpga/2022/37/schedule/6/paragraph/27/4", "ukpga/2022/37/schedule/6/paragraph/28", "ukpga/2022/37/schedule/6/paragraph/28/1", "ukpga/2022/37/schedule/6/paragraph/28/2", "ukpga/2022/37/schedule/6/paragraph/28/3", "ukpga/2022/37/schedule/6/paragraph/28/3/a", "ukpga/2022/37/schedule/6/paragraph/28/3/b", "ukpga/2022/37/schedule/6/paragraph/28/4", "ukpga/2022/37/schedule/6/paragraph/29", "ukpga/2022/37/schedule/6/paragraph/3", "ukpga/2022/37/schedule/6/paragraph/30", "ukpga/2022/37/schedule/6/paragraph/30/1", "ukpga/2022/37/schedule/6/paragraph/30/2", "ukpga/2022/37/schedule/6/paragraph/30/3", "ukpga/2022/37/schedule/6/paragraph/30/4", "ukpga/2022/37/schedule/6/paragraph/31", "ukpga/2022/37/schedule/6/paragraph/31/1", "ukpga/2022/37/schedule/6/paragraph/31/2", "ukpga/2022/37/schedule/6/paragraph/31/3", "ukpga/2022/37/schedule/6/paragraph/32", "ukpga/2022/37/schedule/6/paragraph/32/1", "ukpga/2022/37/schedule/6/paragraph/32/1/a", "ukpga/2022/37/schedule/6/paragraph/32/1/b", "ukpga/2022/37/schedule/6/paragraph/32/2", "ukpga/2022/37/schedule/6/paragraph/32/3", "ukpga/2022/37/schedule/6/paragraph/32/3/a", "ukpga/2022/37/schedule/6/paragraph/32/3/b", "ukpga/2022/37/schedule/6/paragraph/32/4", "ukpga/2022/37/schedule/6/paragraph/32/5", "ukpga/2022/37/schedule/6/paragraph/32/6", "ukpga/2022/37/schedule/6/paragraph/33", "ukpga/2022/37/schedule/6/paragraph/33/1", "ukpga/2022/37/schedule/6/paragraph/33/2", "ukpga/2022/37/schedule/6/paragraph/33/3", "ukpga/2022/37/schedule/6/paragraph/33/4", "ukpga/2022/37/schedule/6/paragraph/33/5", "ukpga/2022/37/schedule/6/paragraph/34", "ukpga/2022/37/schedule/6/paragraph/34/a", "ukpga/2022/37/schedule/6/paragraph/34/b", "ukpga/2022/37/schedule/6/paragraph/34/c", "ukpga/2022/37/schedule/6/paragraph/34/d", "ukpga/2022/37/schedule/6/paragraph/35", "ukpga/2022/37/schedule/6/paragraph/36", "ukpga/2022/37/schedule/6/paragraph/37", "ukpga/2022/37/schedule/6/paragraph/38", "ukpga/2022/37/schedule/6/paragraph/39", "ukpga/2022/37/schedule/6/paragraph/4", "ukpga/2022/37/schedule/6/paragraph/4/a", "ukpga/2022/37/schedule/6/paragraph/4/b", "ukpga/2022/37/schedule/6/paragraph/40", "ukpga/2022/37/schedule/6/paragraph/41", "ukpga/2022/37/schedule/6/paragraph/42", "ukpga/2022/37/schedule/6/paragraph/43", "ukpga/2022/37/schedule/6/paragraph/44", "ukpga/2022/37/schedule/6/paragraph/45", "ukpga/2022/37/schedule/6/paragraph/45/a", "ukpga/2022/37/schedule/6/paragraph/45/b", "ukpga/2022/37/schedule/6/paragraph/46", "ukpga/2022/37/schedule/6/paragraph/46/a", "ukpga/2022/37/schedule/6/paragraph/46/b", "ukpga/2022/37/schedule/6/paragraph/47", "ukpga/2022/37/schedule/6/paragraph/47/1", "ukpga/2022/37/schedule/6/paragraph/47/1/a", "ukpga/2022/37/schedule/6/paragraph/47/1/b", "ukpga/2022/37/schedule/6/paragraph/47/2", "ukpga/2022/37/schedule/6/paragraph/47/3", "ukpga/2022/37/schedule/6/paragraph/47/3/a", "ukpga/2022/37/schedule/6/paragraph/47/3/b", "ukpga/2022/37/schedule/6/paragraph/47/4", "ukpga/2022/37/schedule/6/paragraph/47/5", "ukpga/2022/37/schedule/6/paragraph/47/6", "ukpga/2022/37/schedule/6/paragraph/48", "ukpga/2022/37/schedule/6/paragraph/48/1", "ukpga/2022/37/schedule/6/paragraph/48/2", "ukpga/2022/37/schedule/6/paragraph/48/3", "ukpga/2022/37/schedule/6/paragraph/48/4", "ukpga/2022/37/schedule/6/paragraph/48/5", "ukpga/2022/37/schedule/6/paragraph/5", "ukpga/2022/37/schedule/6/paragraph/6", "ukpga/2022/37/schedule/6/paragraph/7", "ukpga/2022/37/schedule/6/paragraph/8", "ukpga/2022/37/schedule/6/paragraph/8/a", "ukpga/2022/37/schedule/6/paragraph/8/b", "ukpga/2022/37/schedule/6/paragraph/9"]
theorem checked : published = "paragraphs 32, 33, 47 and 48 of Schedule 6" ∧ inventory.contains "ukpga/2022/37/schedule/6/paragraph/33" = false ∧ original.contains "ukpga/2022/37/schedule/6/paragraph/33" = true := by decide +kernel
end ElectionsEditionControl

namespace WalesTribunalKnownCorrection
def published : String := "notice given under regulation 13(2)(c)"
def replacement : String := "acknowledgement given under regulation 13(1)(b)(i)"
theorem checked : published = "notice given under regulation 13(2)(c)" ∧ published ≠ replacement := by decide +kernel
end WalesTribunalKnownCorrection

namespace StampDutyFinanceLink
def published : String := "section 51 of the Finance Act 2025"
def taggedTarget : String := "ukpga/2020/15/section/51"
def printedTarget : String := "ukpga/2025/8/section/51"
theorem checked : published = "section 51 of the Finance Act 2025" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end StampDutyFinanceLink

namespace FreeportFinanceLink
def published : String := "section 332(4)(b) of the Finance (No.2) Act 2023"
def taggedTarget : String := "ukpga/2022/9/section/332/4/b"
def printedTarget : String := "ukpga/2023/30/section/332/4/b"
theorem checked : published = "section 332(4)(b) of the Finance (No.2) Act 2023" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end FreeportFinanceLink

namespace ScotlandTenancyRevocationControl
def published : String := "the Private Residential Tenancies (Prescribed Notices and Forms)(Scotland) Regulations 2017,"
theorem checked : published = "the Private Residential Tenancies (Prescribed Notices and Forms)(Scotland) Regulations 2017," ∧ removedBefore 20270401 20261206 = false := by decide +kernel
end ScotlandTenancyRevocationControl
