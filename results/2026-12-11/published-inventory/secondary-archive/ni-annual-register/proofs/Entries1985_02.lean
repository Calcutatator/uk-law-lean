import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Route A1…", false, []⟩,
  ⟨"172", "Road Rac…", true, []⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Guard Do…", false, []⟩,
  ⟨"175", "Control …", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 7A …"]⟩,
  ⟨"176", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"177", "Whitechu…", false, []⟩,
  ⟨"178", "Hope Str…", false, []⟩,
  ⟨"179", "Tandrage…", false, []⟩,
  ⟨"18", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"180", "Mount Ve…", false, []⟩,
  ⟨"181", "Route C2…", false, []⟩,
  ⟨"182", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Delacher…", false, []⟩,
  ⟨"188", "Water an…", false, []⟩,
  ⟨"189", "Malfin D…", false, []⟩,
  ⟨"19", "One-Way …", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"190", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"192", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"194", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"195", "Bankrupt…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"199", "Roads (T…", true, []⟩,
  ⟨"2", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"20", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"200", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"201", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"202", "Schools …", true, ["- rev. 199…"]⟩,
  ⟨"203", "Route UR…", false, []⟩,
  ⟨"204", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"205", "Social S…", false, ["Appl. wi…", "Am. - 19…", "Mod. - 1…"]⟩,
  ⟨"206", "Suppleme…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

