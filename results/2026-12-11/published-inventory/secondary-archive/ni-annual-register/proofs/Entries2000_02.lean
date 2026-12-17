import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"172", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"173", "Parking …", false, []⟩,
  ⟨"174", "Road Rac…", true, []⟩,
  ⟨"175", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"176", "One - Wa…", false, []⟩,
  ⟨"177", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"178", "Local Go…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Sch. Pt.…"]⟩,
  ⟨"179", "Inspecti…", false, []⟩,
  ⟨"18", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Welfare …", false, []⟩,
  ⟨"183", "Social S…", false, []⟩,
  ⟨"184", "Horse Ra…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Food (An…", false, []⟩,
  ⟨"186", "Tetrachl…", false, []⟩,
  ⟨"187", "Medical …", true, ["- rev. 202…"]⟩,
  ⟨"188", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"189", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Traffic …", false, []⟩,
  ⟨"190", "Food Pro…", false, []⟩,
  ⟨"191", "Meat (En…", true, ["- rev. 201…"]⟩,
  ⟨"192", "Employme…", false, []⟩,
  ⟨"193", "Employme…", false, []⟩,
  ⟨"194", "Ionising…", true, ["- rev. 201…"]⟩,
  ⟨"195", "Social S…", false, []⟩,
  ⟨"196", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"197", "Jobseeke…", false, []⟩,
  ⟨"198", "Census R…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"20", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Crabs an…", false, ["Art. 2 a…", "Art. 4 a…"]⟩,
  ⟨"201", "One - Wa…", true, ["- rev. 200…"]⟩,
  ⟨"202", "One - Wa…", false, ["Sch. 1 a…"]⟩,
  ⟨"203", "Motor Ha…", false, []⟩,
  ⟨"204", "Banbridg…", false, []⟩,
  ⟨"205", "Brentwoo…", false, []⟩,
  ⟨"206", "Braniel …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

