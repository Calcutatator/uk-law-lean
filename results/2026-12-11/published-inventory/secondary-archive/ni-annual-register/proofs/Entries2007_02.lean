import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Road Rac…", true, []⟩,
  ⟨"172", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"173", "Legal Ad…", false, ["Reg. 2 r…"]⟩,
  ⟨"174", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Legal Ai…", true, ["- rev. 200…"]⟩,
  ⟨"176", "Criminal…", false, []⟩,
  ⟨"177", "Police (…", false, []⟩,
  ⟨"178", "Loading …", false, []⟩,
  ⟨"179", "Landfill…", false, []⟩,
  ⟨"18", "Meat (Of…", true, ["- rev. 200…"]⟩,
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
  ⟨"206", "Social S…", false, ["Reg. 2 r…", "Regs. 5,…", "Regs. 9 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

