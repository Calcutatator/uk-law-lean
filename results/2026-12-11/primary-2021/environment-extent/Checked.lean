import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.EnvironmentExtent2021
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.PrimaryCommencement

-- Climate Change Act 2008 s.99(3), verified independently of the amending Act's metadata.
def scheduleSix : List Territory := [.england, .wales, .northernIreland]

-- Section 146(3)(a)-(d) override the inherited extent for enumerated sections.
-- 'target' is the extent of the particular provision being amended, not its parent Act.
def partThreeAmendment (sectionNumber : Nat) (target : List Territory) : List Territory :=
  if [50, 51, 52, 53, 63].contains sectionNumber then [.england, .wales, .scotland, .northernIreland]
  else if [54, 55].contains sectionNumber then [.england, .wales, .northernIreland]
  else if [60, 66, 68].contains sectionNumber then [.england, .wales]
  else if [71].contains sectionNumber then [.northernIreland]
  else target

theorem inherited (target : List Territory) : partThreeAmendment 56 target = target := by rfl
example : (partThreeAmendment 63 scheduleSix).contains .scotland = true := by decide +kernel

private def today : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def assent : PlainDate := ⟨2021, 11, 9, by decide +kernel⟩
private def ew : PlainDate := ⟨2022, 1, 9, by decide +kernel⟩
private def ni : PlainDate := ⟨2022, 2, 28, by decide +kernel⟩

example : readTiming .parliamentAct assent .commencement (.monthsFromAssent 2) =
    .dated .commencement ew := by decide +kernel

def territorialStart (t : Territory) (niOrder : Option PlainDate) : StartReading :=
  let extent : TerritorialEvidence := if (partThreeAmendment 56 scheduleSix).contains t then
    .insidePublishedExtent else .outsidePublishedExtent
  let stages := match t with
    | .england | .wales => [ew]
    | .northernIreland => niOrder.toList
    | .scotland => []
  readStart today extent stages []

theorem scotland (order : Option PlainDate) :
    territorialStart .scotland order = .outsidePublishedExtent := by rfl

example : readStart today .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readOrdinary today (territorialStart .scotland (some ni)) none true = .outsidePublishedExtent ∧
    territorialStart .england (some ni) = .wholeStarted ew ∧
    territorialStart .wales (some ni) = .wholeStarted ew ∧
    territorialStart .northernIreland none = .noWholeAuthorityLocated ∧
    territorialStart .northernIreland (some ni) = .wholeStarted ni := by decide +kernel

end UKLaw.EnvironmentExtent2021
