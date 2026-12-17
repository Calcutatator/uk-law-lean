import UKLaw.Legislation.ChurchAppointments2013
open UKLaw.Legislation.ChurchAppointments2013
theorem checkedChurchDays :
    matchesAuthority [⟨2, 1, ⟨2014, 1, 1, by decide +kernel⟩⟩, ⟨3, 2, ⟨2013, 7, 1, by decide +kernel⟩⟩] ⟨2, 2, ⟨2013, 7, 1, by decide +kernel⟩⟩ = false ∧
    matchesAuthority [⟨2, 1, ⟨2014, 1, 1, by decide +kernel⟩⟩, ⟨3, 2, ⟨2013, 7, 1, by decide +kernel⟩⟩] ⟨3, 2, ⟨2013, 7, 1, by decide +kernel⟩⟩ = true ∧
    matchesAuthority [⟨2, 1, ⟨2014, 1, 1, by decide +kernel⟩⟩, ⟨3, 2, ⟨2013, 7, 1, by decide +kernel⟩⟩] ⟨2, 1, ⟨2014, 1, 1, by decide +kernel⟩⟩ = true ∧
    clergyDay ⟨2013, 3, 26, by decide +kernel⟩ ⟨2013, 7, 1, by decide +kernel⟩ ⟨2014, 2, 1, by decide +kernel⟩ .sectionTen = ⟨2013, 3, 26, by decide +kernel⟩ ∧
    clergyDay ⟨2013, 3, 26, by decide +kernel⟩ ⟨2013, 7, 1, by decide +kernel⟩ ⟨2014, 2, 1, by decide +kernel⟩ .paragraphTen = ⟨2013, 7, 1, by decide +kernel⟩ ∧
    clergyDay ⟨2013, 3, 26, by decide +kernel⟩ ⟨2013, 7, 1, by decide +kernel⟩ ⟨2014, 2, 1, by decide +kernel⟩ .sectionNineOneForTen = ⟨2013, 7, 1, by decide +kernel⟩ ∧
    clergyDay ⟨2013, 3, 26, by decide +kernel⟩ ⟨2013, 7, 1, by decide +kernel⟩ ⟨2014, 2, 1, by decide +kernel⟩ .sectionNineOneRest = ⟨2014, 2, 1, by decide +kernel⟩ ∧
    clergyDay ⟨2013, 3, 26, by decide +kernel⟩ ⟨2013, 7, 1, by decide +kernel⟩ ⟨2014, 2, 1, by decide +kernel⟩ .otherRemainder = ⟨2014, 2, 1, by decide +kernel⟩ := by
  decide +kernel
