import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Road Veh…", false, []⟩,
  ⟨"172", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"173", "Motor Ve…", false, []⟩,
  ⟨"174", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Social S…", false, ["Reg. 1 a…", "Reg. 6 a…", "Regs. 7 …", "Reg. 13 …", "Sch. 2 r…"]⟩,
  ⟨"176", "Social S…", false, ["Regulati…", "Reg. 1 a…", "Reg. 1 r…", "Regs. 2 …", "Reg. 5 r…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Sch. 1 r…", "Sch. 2 r…", "Sch. 4 r…"]⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "General …", true, ["- rev. 200…"]⟩,
  ⟨"179", "Housing …", false, []⟩,
  ⟨"18", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"180", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"181", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Prohibit…", false, []⟩,
  ⟨"183", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"184", "RUC (Com…", false, ["Regs. 2,…", "Reg. 2 r…", "Reg. 6 r…", "Reg. 9 r…"]⟩,
  ⟨"185", "Resident…", false, []⟩,
  ⟨"186", "Restrict…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Prohibit…", false, []⟩,
  ⟨"188", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"189", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"19", "Child Su…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5A …", "Reg. 7 r…", "Reg. 9 a…", "Reg. 9A …", "Reg. 9B …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 23A…", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Reg. 33 …"]⟩,
  ⟨"190", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"191", "Loading …", false, []⟩,
  ⟨"192", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"193", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"196", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Child Su…", false, []⟩,
  ⟨"198", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"199", "Slaughte…", false, ["- rev. wit…"]⟩,
  ⟨"2", "General …", false, []⟩,
  ⟨"20", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"200", "Route U3…", false, []⟩,
  ⟨"201", "Route A2…", false, []⟩,
  ⟨"202", "Non-auto…", false, []⟩,
  ⟨"203", "Road Rac…", true, []⟩,
  ⟨"204", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"205", "Health a…", false, []⟩,
  ⟨"206", "Traffic …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

