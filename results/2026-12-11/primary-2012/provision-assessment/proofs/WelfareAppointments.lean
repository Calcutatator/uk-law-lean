import UKLaw.Legislation.WelfareAppointments2012

open UKLaw.Legislation.WelfareAppointments2012 UKLaw.Interpretation.EventCommencement

private def r : Record := ⟨⟨2012, 5, 31, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 10, 4, by decide +kernel⟩, ⟨2012, 10, 8, by decide +kernel⟩, ⟨2012, 10, 14, by decide +kernel⟩, ⟨2012, 10, 22, by decide +kernel⟩, ⟨2026, 12, 11, by decide +kernel⟩⟩

example : [122, 123, 124, 125].map (juneSubjects r) =
    [some true, some true, some false, some true] := by decide +kernel
example : activation r.superseded (some r.revocation) r.audit = .revokedBeforeStart := by decide +kernel
example : replacement r .interviews = some ⟨2012, 10, 8, by decide +kernel⟩ := by decide +kernel
example : replacement r .sanctionsSubsectionFour = some ⟨2012, 10, 22, by decide +kernel⟩ := by decide +kernel
example : [Limb.interviews, .sanctionsSubsectionFour].all
    (fun limb => replacement r limb != some r.superseded) = true := by decide +kernel
