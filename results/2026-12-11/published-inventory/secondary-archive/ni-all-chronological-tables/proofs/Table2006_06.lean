import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"375", "Prohibit…", false, []⟩,
  ⟨"376", "Penalty …", false, ["Reg. 2 r…", "Reg. 2 a…"]⟩,
  ⟨"377", "Limited …", false, []⟩,
  ⟨"378", "Students…", false, ["Reg. 15 …", "Sch. rev…"]⟩,
  ⟨"379", "Social S…", false, []⟩,
  ⟨"38", "Prohibit…", false, []⟩,
  ⟨"380", "Proposed…", false, []⟩,
  ⟨"381", "Planning…", false, []⟩,
  ⟨"382", "Planning…", false, []⟩,
  ⟨"383", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"384", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"385", "Number N…", true, []⟩,
  ⟨"386", "Roads (S…", false, []⟩,
  ⟨"387", "Environm…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 45 …", "Reg. 49 …", "Reg. 53 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"388", "Social S…", false, []⟩,
  ⟨"389", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"39", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"390", "Medicine…", false, []⟩,
  ⟨"391", "Medicine…", false, []⟩,
  ⟨"392", "Medicine…", false, []⟩,
  ⟨"393", "Superann…", false, []⟩,
  ⟨"394", "Northern…", false, []⟩,
  ⟨"395", "Employme…", false, ["Reg. 37 …"]⟩,
  ⟨"396", "Northern…", false, []⟩,
  ⟨"397", "Allocati…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…"]⟩,
  ⟨"398", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Traffic …", false, []⟩,
  ⟨"4", "Occupati…", false, []⟩,
  ⟨"40", "Loading …", false, []⟩,
  ⟨"400", "Local Go…", false, []⟩,
  ⟨"401", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"402", "Social S…", false, ["Pt. 5 ap…"]⟩,
  ⟨"403", "Educatio…", false, []⟩,
  ⟨"404", "Gas (Des…", false, []⟩,
  ⟨"405", "Housing …", false, ["Pts. 2 -…", "Pts. 5 -…", "Pt. 7 ad…", "Pt. 8 ad…", "Pts. 6 -…", "Pts. 9, …", "Pts. 11 …", "Pt. 13 a…", "Pt. 14 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Regs, 3 …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Regs. 13…", "Reg. 13A…", "Reg. 13C…", "Reg. 13D…", "Regs. A1…", "Reg. A14…", "Reg. B14…", "Reg. 14 …", "Regs. 14…", "Reg. 14A…", "Reg. 14C…", "Reg. 14D…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 26A…", "Reg. 29 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 39 …", "Reg. 43 …", "Reg. 44 …", "Reg. 46 …", "Reg. 47 …", "Reg. 50 …", "Regs. 51…", "Reg. 53 …", "Reg. 56 …", "Reg. 60 …", "Reg. 61 …", "Reg. 63 …", "Reg. 65 …", "Reg. 66 …", "Reg. 67 …", "Regs. 70…", "Reg. 70D…", "Regs. 71…", "Reg. 71D…", "Reg. 72 …", "Reg. 73 …", "Reg. 73A…", "Reg. 73B…", "Reg. 73C…", "Reg. 73E…", "Reg. 73F…", "Reg. 73G…", "Reg. 73H…", "Reg. 74 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 78 …", "Reg. 80 …", "Reg. 81 …", "Reg. 81A…", "Reg. 82 …", "Reg. 83 …", "Reg. 84 …", "Reg. 84A…", "Reg. 85 …", "Reg. 86 …", "Reg. 90 …", "Reg. 92 …", "Reg. 93 …", "Reg. 95 …", "Reg. 98 …", "Reg. 99 …", "Reg. 101…", "Reg. 102…", "Reg. 103…", "Reg. 105…", "Reg. 108…", "Reg. 110…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Schs. 5 …", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 8 r…", "Sch. 9 r…", "Sch. 9 a…", "Sch. 10 …", "Sch. 11 …", "Sch. A1 …"]⟩,
  ⟨"406", "Housing …", false, ["Pts. 2 -…", "Reg. 2 a…", "Reg. 2 r…", "Regs. 3 …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Regs. 13…", "Reg. 13C…", "Reg. 13D…", "Reg. 14 …", "Regs. 14…", "Reg. 14C…", "Reg. 14D…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 43 …", "Reg. 46 …", "Reg. 50 …", "Reg. 52 …", "Reg. 53 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 59 …", "Reg. 62 …", "Reg. 62A…", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 65A…", "Reg. 66 …", "Reg. 71 …", "Reg. 73 …", "Reg. 76 …", "Reg. 79 …", "Reg. 80 …", "Reg. 82 …", "Reg. 82A…", "Reg. 83 …", "Reg. 83A…", "Reg. 89 …", "Reg. 91 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 4 r…", "Schs. 4 …", "Sch. 5 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 7 r…", "Schs. 7,…", "Sch. 8 r…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 10 …", "Sch. A1 …"]⟩,
  ⟨"407", "Housing …", false, ["Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 r…"]⟩,
  ⟨"408", "Motor Ve…", false, []⟩,
  ⟨"409", "Pension …", false, []⟩,
  ⟨"41", "Diseases…", false, []⟩,
  ⟨"410", "Health a…", false, []⟩,
  ⟨"411", "Hightown…", false, []⟩,
  ⟨"412", "Street W…", false, []⟩,
  ⟨"413", "Magistra…", false, []⟩,
  ⟨"414", "Magistra…", false, []⟩,
  ⟨"415", "Curd Che…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Dangerou…", true, ["- rev. 200…"]⟩,
  ⟨"417", "Dangerou…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Food Ben…", false, ["Art. 2 s…"]⟩,
  ⟨"419", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"42", "Foot-and…", false, ["Reg. 2 a…", "Reg. 15 …", "Reg. 25 …", "Reg. 26 …", "Reg. 30 …", "Reg. 57 …", "Sch. 5 a…", "Sch. 6 a…", "Sch. 8 a…"]⟩
]
private def catalogueNumbers : List String := ["376", "377", "378", "379", "381", "382", "383", "384", "387", "388", "389", "39", "393", "394", "395", "396", "397", "398", "399", "4", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "412", "413", "414", "415", "416", "417", "418", "42"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
