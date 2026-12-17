import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"38", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Conserva…", false, ["Pt. 4 ap…", "Pt. 4A i…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Regs. 3,…", "Reg. 3ZA…", "Reg. 4 a…", "Reg. 4 r…", "Regs. 6,…", "Regs. 8A…", "Reg. 8 r…", "Reg. 8A …", "Reg. 8C …", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 13 …", "Reg. 16 …", "Reg. 17 …", "Reg. 29 …", "Reg. 34 …", "Reg. 35 …", "Regs. 35…", "Reg. 36 …", "Reg. 36A…", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41A…", "Reg. 42 …", "Reg. 42A…", "Reg. 43 …", "Regs. 43…", "Reg. 44 …", "Reg. 45 …", "Regs. 45…", "Regs. 46…", "Reg. 48 …", "Regs. 49…", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 53 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 57A…", "Reg. 58 …", "Reg. 58A…", "Reg. 59 …", "Reg. 59A…", "Reg. 62 …", "Reg. 63 …", "Reg. 63A…", "Reg. 64 …", "Reg. 64A…", "Reg. 64B…", "Reg. 64C…", "Reg. 65 …", "Regs. 73…", "Reg. 74A…", "Regs. 75…", "Sch. 2 a…", "Sch. 3A …"]⟩,
  ⟨"381", "Arable A…", false, []⟩,
  ⟨"382", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"383", "Companie…", false, []⟩,
  ⟨"384", "Companie…", false, []⟩,
  ⟨"385", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"386", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Social F…", false, ["Reg. 2 r…"]⟩,
  ⟨"388", "Judicial…", false, ["Art. 7 a…"]⟩,
  ⟨"389", "Judicial…", false, ["Arts. 5,…"]⟩,
  ⟨"39", "Pensions…", false, []⟩,
  ⟨"390", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Fishing …", false, []⟩,
  ⟨"392", "Water (T…", true, []⟩,
  ⟨"393", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"394", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"395", "Experime…", false, []⟩,
  ⟨"396", "Poultry …", true, ["- rev. 200…"]⟩,
  ⟨"397", "Northern…", true, ["- rev. 202…"]⟩,
  ⟨"398", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"399", "Traffic …", false, []⟩,
  ⟨"4", "Petty Se…", false, []⟩,
  ⟨"40", "Roads (C…", false, []⟩,
  ⟨"400", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"401", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"403", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"404", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"405", "Social S…", false, ["Mod. - 1…", "Art. 2 a…", "Sch. 1 m…"]⟩,
  ⟨"406", "Route A2…", false, []⟩,
  ⟨"407", "One-Way …", false, []⟩,
  ⟨"408", "Control …", false, []⟩,
  ⟨"409", "Noise In…", false, []⟩,
  ⟨"41", "Social S…", false, ["Pt. II C…", "Pt. III …", "Reg. 2 a…", "Reg. 2 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 13A…", "Reg. 14 …", "Reg. 16 …", "Reg. 16A…", "Regs. 16…", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Sch. am.…"]⟩,
  ⟨"410", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"411", "Criminal…", false, ["- rev. wit…"]⟩,
  ⟨"412", "Compulso…", false, []⟩,
  ⟨"413", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"415", "Marketin…", false, ["Reg. 2 a…", "Regs. 3,…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"416", "Marketin…", false, ["Sch. 1 s…"]⟩,
  ⟨"417", "Collecti…", true, ["- rev. 199…"]⟩,
  ⟨"418", "One-Way …", false, []⟩
]
private def catalogueNumbers : List String := ["38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "393", "394", "396", "397", "398", "399", "4", "400", "401", "402", "403", "404", "405", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
