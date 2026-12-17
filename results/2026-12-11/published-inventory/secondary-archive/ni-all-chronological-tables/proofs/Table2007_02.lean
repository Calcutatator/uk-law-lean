import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"180", "Rating o…", false, []⟩,
  ⟨"181", "Pension …", false, []⟩,
  ⟨"182", "Valuatio…", false, ["Rule 2 a…", "Rule 4 a…", "Rule 5 a…", "Rule 5 r…", "Rules 5A…", "Rule 9 a…", "Rule 11 …", "Rule 11A…", "Rule 22 …", "Rule 24 …", "Sch. am.…"]⟩,
  ⟨"183", "Fairview…", false, []⟩,
  ⟨"184", "Rates (M…", false, ["Reg. 2 a…"]⟩,
  ⟨"185", "Occupati…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 8 r…", "Reg. 13 …"]⟩,
  ⟨"186", "Pension …", false, ["Reg. 3 a…", "Reg. 5 a…", "Sch. am.…"]⟩,
  ⟨"187", "Urban Wa…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 15 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"188", "Healthy …", false, []⟩,
  ⟨"189", "Rules of…", false, []⟩,
  ⟨"19", "Foyle Ar…", false, []⟩,
  ⟨"190", "Biocidal…", false, ["- rev. wit…"]⟩,
  ⟨"191", "Rates (T…", false, []⟩,
  ⟨"192", "Rates (C…", false, []⟩,
  ⟨"193", "Pension …", false, []⟩,
  ⟨"194", "Water an…", false, []⟩,
  ⟨"195", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"196", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"197", "Educatio…", false, []⟩,
  ⟨"198", "Producer…", false, ["Regs. am…", "Reg. 2 a…", "Regs. 2A…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 22A…", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 30 …", "Reg. 31 …", "Reg. 33 …", "Reg. 34 …", "Reg. 34A…", "Reg. 35 …", "Reg. 38 …", "Sch. 1A,…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 11 …"]⟩,
  ⟨"199", "Products…", true, ["- rev. 201…"]⟩,
  ⟨"2", "Rates (P…", true, ["- rev. 201…"]⟩,
  ⟨"20", "Non-Dome…", false, []⟩,
  ⟨"200", "Road Rac…", true, []⟩,
  ⟨"201", "Road Rac…", true, []⟩,
  ⟨"202", "Road Rac…", true, []⟩,
  ⟨"203", "Rate Rel…", false, ["Regs. ex…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 11 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 23 …", "Reg. 25 …", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 39 …", "Reg. 42 …", "Reg. 52 …"]⟩,
  ⟨"204", "Rate Rel…", false, ["Regs. ex…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 11 …", "Reg. 14 …", "Reg. 17 …", "Reg. 19 …", "Reg. 22 …", "Reg. 24 …", "Reg. 26 …", "Reg. 30 …", "Reg. 31 …", "Reg. 33 …", "Reg. 40 …", "Reg. 43 …", "Reg. 53 …"]⟩,
  ⟨"205", "Water In…", false, []⟩,
  ⟨"206", "Social S…", false, ["Reg. 2 r…", "Regs. 5,…", "Regs. 9 …"]⟩,
  ⟨"207", "Avian In…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 24 …", "Sch. am.…"]⟩,
  ⟨"208", "Avian In…", false, ["Reg. 2 a…", "Reg. 13 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"209", "Poultry …", false, ["Art. 23 …"]⟩,
  ⟨"21", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"210", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"212", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"213", "Seymour …", false, []⟩,
  ⟨"214", "Police (…", false, []⟩,
  ⟨"215", "New Fire…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4A …", "Arts. 4B…", "Art. 5A …", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 9 a…", "Art. 11 …", "Art. 11A…", "Art. 11B…", "Art. 12 …", "Art. 12A…", "Art. 13 …", "Art. 14 …", "Art. 15 …", "Art. 16 …", "Arts, 17…", "Art. 17 …", "Art. 17A…", "Art. 17B…", "Art. 17C…", "Art. 18 …", "Art. 19 …", "Art. 21 …", "Art. 23 …", "Art. 24 …", "Art. 25 …", "Art. 26 …", "Art. 27 …", "Art. 28 …", "Art. 35 …", "Art. 35A…", "Art. 35B…", "Art. 36 …", "Art. 37 …", "Art. 39 …", "Art. 41 …", "Art. 41A…", "Art. 43 …", "Art. 44 …", "Art. 46 …", "Art. 48 …", "Art. 53 …", "Art. 54 …", "Art. 55 …", "Art. 56 …", "Art. 56A…", "Art. 57 …", "Art. 57A…", "Art. 58 …", "Art. 59 …", "Art. 60 …", "Art. 61 …", "Art. 62 …", "Art. 63 …", "Art. 64 …", "Art. 65 …", "Art. 65A…", "Art. 65B…", "Art. 66 …", "Arts. 66…", "Art. 66A…", "Art. 66B…", "Art. 66C…", "Art. 66D…", "Art. 67 …", "Art. 68 …", "Art. 69 …", "Art. 70 …", "Art. 71 …", "Art. 72 …", "Art. 74 …", "Art. 76 …", "Art. 78 …", "Art. 79 …", "Art. 80 …", "Art. 81A…", "Art. 81 …", "Art. 84A…", "Art. 84B…", "Art. 84C…", "Art. 84D…", "Art. 86 …", "Art. 87 …", "Art. 97 …", "Art. 100…", "Art. 101…", "Art. 103…", "Sch. ZA …", "Sch. A1 …", "Sch. AB1…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …"]⟩,
  ⟨"216", "Prohibit…", false, ["Sch. Am.…"]⟩,
  ⟨"217", "Anne Str…", false, []⟩,
  ⟨"218", "Creagh R…", false, []⟩,
  ⟨"219", "Social S…", false, []⟩,
  ⟨"22", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"220", "Health a…", false, []⟩,
  ⟨"221", "Adult Pl…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 35 …"]⟩,
  ⟨"222", "Regulati…", false, []⟩
]
private def catalogueNumbers : List String := ["180", "181", "182", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "214", "215", "219", "22", "220", "221", "222"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
