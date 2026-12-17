import UKLaw.Interpretation.Commencement
import UKLaw.Interpretation.ProvisionForce
import UKLaw.Legislation.ProvisionForceSources

namespace UKLaw.Legislation.CriminalLibel

open Std.Time
open Interpretation Interpretation.ProvisionForce Interpretation.AppointedCommencement
open ProvisionForceSources

/-- The two-month rule in Coroners and Justice Act 2009 s. 182(2). The
    repeal in Sch. 23 Pt. 2 Notes 1 and 2 excludes Scotland and Northern
    Ireland. The separately appointed Scottish repeal is in 2010 asp 13
    Sch. 7 para. 64 and S.S.I. 2011/178 art. 2 and Sch. -/
def coronersStart : CivilInstant := .beginningOfDay (coronersAssent.addMonthsClip 2)

def savingStatus (territory : Territory) (instant : CivilInstant) : Assessment ProvisionForce.Status :=
  let endings : List TerritorialEnding :=
    [⟨coronersStart, [.england, .wales]⟩, ⟨.beginningOfDay scottishRepealAppointment, [.scotland]⟩]
  (commencement1978 .parliamentAct (some defamationAssent) (.specifiedDay defamationAssent)).andThen
    fun commencement =>
      (Period.mk commencement ProvisionVersions.territories endings (.beginningOfDay reviewDay)).statusAt territory instant

/-- Section 73 abolishes the specified common-law offences in England and
    Wales and Northern Ireland. The rule concerns the abolition in this Act. -/
def abolitionBySection73 (territory : Territory) (instant : CivilInstant) : Assessment Unit :=
  if territory == .scotland || compare instant coronersStart == .lt then .outsideRule
  else .established ()

theorem savingRepealHasDifferentDatesAndExtents :
    coronersStart = .beginningOfDay ⟨2010, 1, 12, by decide +kernel⟩ ∧
    savingStatus .england coronersStart = .established .ended ∧
    savingStatus .wales coronersStart = .established .ended ∧
    savingStatus .scotland coronersStart = .established .operative ∧
    savingStatus .scotland (.beginningOfDay scottishRepealAppointment) = .established .ended := by
  decide +kernel

theorem theNorthernIrelandSavingAndAbolitionCoexist :
    savingStatus .northernIreland (.beginningOfDay reviewDay) = .established .operative ∧
    abolitionBySection73 .northernIreland coronersStart = .established () := by
  decide +kernel

end UKLaw.Legislation.CriminalLibel
