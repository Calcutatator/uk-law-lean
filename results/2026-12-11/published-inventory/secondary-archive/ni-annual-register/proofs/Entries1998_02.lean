import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Route A4…", false, []⟩,
  ⟨"172", "Back Str…", false, []⟩,
  ⟨"173", "Medicine…", false, []⟩,
  ⟨"174", "Medicine…", false, []⟩,
  ⟨"175", "Route U7…", false, []⟩,
  ⟨"176", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"177", "Departme…", false, []⟩,
  ⟨"178", "Curan St…", false, []⟩,
  ⟨"179", "Railway …", false, []⟩,
  ⟨"18", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"180", "Lands Tr…", false, []⟩,
  ⟨"181", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Social S…", false, ["Reg. 1 a…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"183", "Disabili…", false, []⟩,
  ⟨"184", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Fertilis…", true, ["- rev. 200…"]⟩,
  ⟨"188", "Fertilis…", true, ["- rev. 200…"]⟩,
  ⟨"189", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"19", "Control …", false, []⟩,
  ⟨"190", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"191", "Bee Dise…", false, []⟩,
  ⟨"192", "Health S…", false, []⟩,
  ⟨"193", "Health S…", false, ["Regs. 4,…"]⟩,
  ⟨"194", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Control …", false, []⟩,
  ⟨"196", "Street W…", false, []⟩,
  ⟨"197", "Control …", false, []⟩,
  ⟨"198", "Social S…", false, ["Reg. 9 r…"]⟩,
  ⟨"199", "County C…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"20", "Street W…", false, []⟩,
  ⟨"200", "Legal Ai…", false, []⟩,
  ⟨"201", "Proceeds…", false, []⟩,
  ⟨"202", "Welfare …", false, []⟩,
  ⟨"203", "Welfare …", false, []⟩,
  ⟨"204", "Social S…", false, ["Reg. 1 a…"]⟩,
  ⟨"205", "Educatio…", false, []⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

