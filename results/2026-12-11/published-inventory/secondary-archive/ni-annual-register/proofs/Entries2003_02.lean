import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Housing …", false, []⟩,
  ⟨"172", "Housing …", false, []⟩,
  ⟨"173", "Flexible…", false, ["Reg. 15 …", "Reg. 15A…"]⟩,
  ⟨"174", "Flexible…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Plant He…", false, []⟩,
  ⟨"176", "Optical …", false, ["Regs. 8,…", "Reg. 10 …"]⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Social S…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 10 …", "Reg. 11 …", "Regs. 19…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Road Rac…", true, []⟩,
  ⟨"182", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"183", "Motor Ve…", false, []⟩,
  ⟨"184", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"188", "Planning…", false, []⟩,
  ⟨"189", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"19", "Road Veh…", false, []⟩,
  ⟨"190", "Control …", false, []⟩,
  ⟨"191", "State Pe…", false, ["Reg. 13 …", "Reg. 14 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 33 …", "Reg. 34 …"]⟩,
  ⟨"192", "Slaughte…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Surface …", false, []⟩,
  ⟨"195", "Social S…", false, ["Reg. 1 a…", "Reg. 2 m…", "Reg. 3 m…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Sch. 1 a…", "Sch. 1 m…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 m…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…"]⟩,
  ⟨"196", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Housing …", false, ["Reg. 1 r…", "Regs. 2,…", "Reg. 3 a…", "Reg. 3A …", "Regs. 4 …", "Reg. 6 a…", "Regs. 7,…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 r…", "Regs. 9,…", "Reg. 10 …", "Reg. 11 …", "Regs. 11…", "Reg. 12 …", "Reg. 13 …", "Regs. 13…", "Reg. 14 …", "Reg. 15 …", "Regs. 15…", "Reg. 16 …", "Regs. 17…", "Reg. 18 …", "Reg. 19 …", "Regs. 20…", "Reg. 22 …", "Reg. 26 …", "Reg. 53 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 P…", "Sch. 2A …", "Sch. 3A …", "Sch. 4 a…", "Sch. 4A …", "Schs. 5,…"]⟩,
  ⟨"198", "Cregagh …", false, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"20", "Livestoc…", false, []⟩,
  ⟨"200", "Health a…", false, []⟩,
  ⟨"201", "Carers a…", false, []⟩,
  ⟨"202", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"203", "Energy (…", false, []⟩,
  ⟨"204", "Welfare …", false, []⟩,
  ⟨"205", "General …", true, ["- rev. 200…"]⟩,
  ⟨"206", "Genetica…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

