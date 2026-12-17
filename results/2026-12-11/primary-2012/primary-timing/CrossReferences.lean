import UKLaw.Legislation.TimingReferences2012
import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Legislation.TimingReferences2012 UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.ProvisionAssessment

private def clause := "ukci/2013/1/section/2"
private def authority : StartAuthority :=
  ⟨clause, ⟨2013, 6, 1, by decide +kernel⟩, ⟨["ukcm/2012/1/section/1"], []⟩, none, .whole⟩
private def record (path : String) : RecordedStart :=
  ⟨some path, some clause, some ⟨2013, 6, 1, by decide +kernel⟩, some [.england], .whole⟩

example : reconcileStart (record "ukcm/2012/1/section/1") [authority] = .wholeStartAgrees ∧
    reconcileStart (record "ukcm/2012/1/section/2") [authority] = .scopeUnresolved := by decide +kernel

example : generalRate.day = ⟨2011, 10, 6, by decide +kernel⟩ ∧ dutySpecific.day = ⟨2013, 2, 1, by decide +kernel⟩ ∧
    generalRate.sections = [103] ∧ dutySpecific.sections = [101, 102] := by decide +kernel

example : pensionsDay .established = some ⟨2008, 12, 15, by decide +kernel⟩ ∧
    pensionsDay .ruledOut = some ⟨2010, 7, 5, by decide +kernel⟩ ∧
    pensionsDay .unverified = none := by decide +kernel
