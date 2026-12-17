import UKLaw.Interpretation.InstrumentDates

open UKLaw.Interpretation.InstrumentDates

example :
    let reading := readDates (.namedDay ⟨1942, 1, 1, by decide +kernel⟩) (some ⟨1941, 11, 21, by decide +kernel⟩) none ⟨2026, 12, 11, by decide +kernel⟩
    reading.precedesMakingDay = false := by decide +kernel

example :
    let reading := readDates (.namedDay ⟨1941, 7, 1, by decide +kernel⟩) (some ⟨1941, 11, 24, by decide +kernel⟩) none ⟨2026, 12, 11, by decide +kernel⟩
    reading.precedesMakingDay = true := by decide +kernel

example :
    let reading := readDates (.namedDay ⟨1941, 9, 8, by decide +kernel⟩) (some ⟨1941, 12, 19, by decide +kernel⟩) none ⟨2026, 12, 11, by decide +kernel⟩
    reading.precedesMakingDay = true := by decide +kernel

example : positionOf ⟨1947, 12, 31, by decide +kernel⟩ ⟨1948, 1, 1, by decide +kernel⟩ = .beforeAuditDay := by decide +kernel
