import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"140", "Road Rac…", true, []⟩,
  ⟨"141", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"142", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"143", "County C…", false, []⟩,
  ⟨"144", "Family P…", false, []⟩,
  ⟨"145", "Equal Pa…", false, []⟩,
  ⟨"146", "Rules of…", false, []⟩,
  ⟨"147", "Occupati…", false, ["Part 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 2C …", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 13 …", "Regs. 14…", "Reg. 16 …", "Reg. 18 …"]⟩,
  ⟨"148", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"149", "Pension …", false, ["Part 2A …", "Part 11 …", "Part. 12…", "Part. 13…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2C …", "Reg. 3 a…", "Reg. 3 m…", "Reg. 4 a…", "Reg. 4 m…", "Reg. 5 a…", "Reg. 5 m…", "Reg. 6 a…", "Reg. 6 m…", "Reg. 7 a…", "Regs. 9 …", "Reg. 12 …", "Reg. 13A…", "Reg. 13Z…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg 23A …"]⟩,
  ⟨"15", "Social S…", false, []⟩,
  ⟨"150", "Industri…", true, ["- rev. 202…"]⟩,
  ⟨"151", "Fair Emp…", true, ["- rev. 202…"]⟩,
  ⟨"152", "Code of …", false, []⟩,
  ⟨"153", "Prison a…", false, []⟩,
  ⟨"154", "Health a…", false, []⟩,
  ⟨"155", "Health a…", false, []⟩,
  ⟨"156", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Criminal…", false, []⟩,
  ⟨"158", "Criminal…", false, ["Rules 8A…", "Sch. am.…"]⟩,
  ⟨"159", "Criminal…", false, ["Rules 10…", "Sch. am.…"]⟩,
  ⟨"16", "Social S…", false, []⟩,
  ⟨"160", "Nursing …", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 13 …", "Reg. 21 …", "Reg. 32 …", "Sch. 2 a…"]⟩,
  ⟨"161", "Resident…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 21 …", "Reg. 32 …", "Sch. 2 a…"]⟩,
  ⟨"162", "Magistra…", false, []⟩,
  ⟨"163", "Rules of…", false, []⟩,
  ⟨"164", "Social S…", false, ["Reg. 2 a…", "Reg. 7 s…", "Regs. 10…"]⟩,
  ⟨"165", "Control …", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"166", "Pensions…", false, []⟩,
  ⟨"167", "Statutor…", false, []⟩,
  ⟨"168", "Occupati…", false, ["Cont.- 2…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 s…", "Regs. 6A…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 6E …", "Reg. 6F …", "Regs. 6Z…", "Reg. 6ZA…", "Reg. 6ZB…", "Reg. 7 s…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 s…", "Reg. 9 s…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 1A …", "Sch. 1B …", "Sch. 1C …", "Sch. 1D …", "Schs. 1B…", "Sch. 2 r…"]⟩,
  ⟨"169", "Occupati…", false, ["Reg. 13 …"]⟩,
  ⟨"17", "Temporar…", true, []⟩,
  ⟨"170", "Personal…", false, ["Reg. 15 …", "Regs. 17…"]⟩,
  ⟨"171", "Occupati…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Sch. rev…"]⟩,
  ⟨"172", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"173", "Pensions…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"174", "Independ…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6. …", "Reg. 9A …", "Reg. 10 …", "Reg. 30 …", "Regs. 39…", "Reg. 42 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"175", "Nursing …", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 12 …", "Reg. 16 …", "Reg. 24 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"176", "Children…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 20 …", "Reg. 25 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Sch. 2 a…"]⟩,
  ⟨"177", "Electric…", false, []⟩,
  ⟨"178", "Care Tri…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 i…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 13 …", "Reg. 18 …", "Reg. 20 …", "Reg. 23 …", "Reg. 26 …", "Reg. 29 …", "Reg. 33 …", "Reg. 34 …", "Schs. 1,…", "Sch. 4 r…", "Sch. 6 a…", "Sch. 7 i…", "Sch. 7 a…"]⟩
]
private def catalogueNumbers : List String := ["14", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
