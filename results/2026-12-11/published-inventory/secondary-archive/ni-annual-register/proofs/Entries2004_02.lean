import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Equal Pa…", false, []⟩,
  ⟨"172", "Sex Disc…", false, []⟩,
  ⟨"173", "Sea Fish…", true, ["- rev. 200…"]⟩,
  ⟨"174", "Route U4…", false, []⟩,
  ⟨"175", "Craigadi…", false, []⟩,
  ⟨"176", "Crosshil…", false, []⟩,
  ⟨"177", "Dunnabra…", false, []⟩,
  ⟨"178", "Iveagh C…", false, []⟩,
  ⟨"179", "Motor Ca…", false, ["Regs. 1 …", "Regs. 3 …", "Regs. 16…", "Regs. 23…", "Sch. 1 r…", "Schs. 2 …"]⟩,
  ⟨"18", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"180", "Legal Ad…", false, []⟩,
  ⟨"181", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Food (Je…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Potatoes…", true, ["- rev. 202…"]⟩,
  ⟨"184", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Occupati…", false, []⟩,
  ⟨"188", "Optical …", false, []⟩,
  ⟨"189", "Weighing…", false, []⟩,
  ⟨"19", "Taxis (N…", false, ["Reg. 2 a…"]⟩,
  ⟨"190", "Companie…", false, []⟩,
  ⟨"191", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"192", "Rent Boo…", false, []⟩,
  ⟨"193", "Access r…", false, []⟩,
  ⟨"194", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Medicine…", false, []⟩,
  ⟨"196", "Reportin…", false, []⟩,
  ⟨"197", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"198", "Allocati…", true, ["- rev. 200…"]⟩,
  ⟨"199", "Homeless…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Police R…", false, ["Regs. 1A…", "Reg. 1B …", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 9 a…"]⟩,
  ⟨"20", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Main Str…", false, []⟩,
  ⟨"202", "Prescrip…", false, []⟩,
  ⟨"203", "Magistra…", false, ["Rule 7 a…", "Rule 8 a…", "Sch. am.…"]⟩,
  ⟨"204", "Magistra…", false, []⟩,
  ⟨"205", "Food (Em…", true, ["- rev. 201…"]⟩,
  ⟨"206", "Medicine…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

